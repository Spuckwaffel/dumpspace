local ReadU64 = Process.ReadU64
local ReadI32 = Process.ReadI32

local NameBlocksOffset = 0x8
local NameLengthShift = 6

local ObjectsOffset = 0x18
local NumElementsOffset = 0x0C
local ItemStride = 0x18
local InternalIndexOffset = 0x24
local DefaultObjectsPerChunk = 0x10000

local GObjectsAddress = 0
local ChunkTable = 0
local ObjectsPerChunk = 0
local ObjectsPerChunkSearched = false

local function AnsiKey(length)
	local value = length & 0xFF
	local selector = length % 9
	local key = 0

	if selector == 0 then
		key = ((value & 0x1F) + 0x80 + value) | 0x7F
	elseif selector == 1 then
		key = ((value ~ 0xDF) + 0x80 + value) | 0x7F
	elseif selector == 2 then
		key = ((value | 0xCF) + 0x80 + value) | 0x7F
	elseif selector == 3 then
		key = (value * 0x21 + 0x80) | 0x7F
	elseif selector == 4 then
		key = (((((length >> 2) & 0xFF) - 0x80) & 0xFF) + value) | 0x7F
	elseif selector == 5 then
		key = ((value - 0x29) * 3) | 0x7F
	elseif selector == 6 then
		key = (((value << 2) | 5) + 0x80 + value) | 0x7F
	elseif selector == 7 then
		key = ((((length >> 4) & 0xFF) | 7) + 0x80 + value) | 0x7F
	else
		key = ((value ~ 0x0C) + 0x80 + value) | 0x7F
	end

	return key & 0xFF
end

local function WideKey(length)
	local value = length & 0xFFFF
	local selector = length % 9
	local key = 0

	if selector == 0 then
		key = ((value & 0x1F) + value + 0x80) | 0x7F
	elseif selector == 1 then
		key = ((value ~ 0xDF) + value + 0x80) | 0x7F
	elseif selector == 2 then
		key = ((value | 0xCF) + value + 0x80) | 0x7F
	elseif selector == 3 then
		key = (value * 0x21 + 0x80) | 0x7F
	elseif selector == 4 then
		key = (((length >> 2) & 0xFFFF) + value + 0x80) | 0x7F
	elseif selector == 5 then
		key = (value * 3 + 0x85) | 0x7F
	elseif selector == 6 then
		key = (((value << 2) | 5) + value + 0x80) | 0x7F
	elseif selector == 7 then
		key = ((((length >> 4) & 0xFFFF) | 7) + value + 0x80) | 0x7F
	else
		key = ((value ~ 0x0C) + value + 0x80) | 0x7F
	end

	return key & 0xFFFF
end

local function ProbeObject(chunks, count, index, objectsPerChunk)
	if index < 0 or index >= count then
		return 0
	end

	local chunk = ReadU64(chunks + (index // objectsPerChunk) * 8)
	if chunk == 0 then
		return -1
	end

	local object = ReadU64(chunk + (index % objectsPerChunk) * ItemStride)
	if object == 0 then
		return 0
	end

	if ReadI32(object + InternalIndexOffset) ~= index then
		return -1
	end

	return 1
end

local function MatchesObjectsPerChunk(chunks, count, objectsPerChunk)
	local probes = { 0, 1, objectsPerChunk - 1, objectsPerChunk, objectsPerChunk + 1, count - 1 }
	local matched = 0

	for position = 1, 6 do
		local result = ProbeObject(chunks, count, probes[position], objectsPerChunk)

		if result < 0 then
			return false
		end

		matched = matched + result
	end

	return matched >= 3
end

local function FindObjectsPerChunk(arrayAddress)
	local count = ReadI32(arrayAddress + NumElementsOffset)
	local chunks = ReadU64(arrayAddress + ObjectsOffset)

	if count <= 0 or chunks == 0 then
		return 0
	end

	if ProbeObject(chunks, count, 0, DefaultObjectsPerChunk) <= 0 or ProbeObject(chunks, count, 1, DefaultObjectsPerChunk) <= 0 then
		return 0
	end

	for attempt = 0, 128 do
		local candidate = attempt == 0 and DefaultObjectsPerChunk or attempt << 10

		if MatchesObjectsPerChunk(chunks, count, candidate) then
			return candidate
		end
	end

	return 0
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	if not wide then
		return character ~ AnsiKey(length)
	end

	if position % 2 == 0 then
		return character ~ WideKey(length)
	end

	return character
end

Decrypt["GObjects.Address"] = function(value)
	GObjectsAddress = value
	ChunkTable = 0
	ObjectsPerChunk = 0
	ObjectsPerChunkSearched = false

	return value
end

Decrypt["GObjects.ItemAddress"] = function(itemAddress, index)
	if not ObjectsPerChunkSearched then
		ObjectsPerChunkSearched = true
		ChunkTable = ReadU64(GObjectsAddress + ObjectsOffset)
		ObjectsPerChunk = FindObjectsPerChunk(GObjectsAddress)
	end

	if ObjectsPerChunk == 0 then
		return itemAddress
	end

	local chunk = ReadU64(ChunkTable + (index // ObjectsPerChunk) * 8)
	if chunk == 0 then
		return 0
	end

	return chunk + (index % ObjectsPerChunk) * ItemStride
end

Find["GNames"] = function()
	local module = Process.MainModule()
	local moduleEnd = module.Base + module.Size

	local expected = ""

	for position = 1, 4 do
		expected = expected .. string.char(string.byte("None", position) ~ AnsiKey(4))
	end

	for _, region in ipairs(Process.Regions()) do
		local inModule = region.Base >= module.Base and region.Base < moduleEnd

		if inModule and region.Protection:find("w", 1, true) then
			local data = Process.ReadBytes(region.Base, region.Size)

			for offset = 1, #data - 7, 8 do
				local block = string.unpack("<i8", data, offset)

				if block > 0x10000 and block < 0x7FFFFFFFFFFF then
					local head = Process.ReadBytes(block, 6)

					if #head == 6 then
						local header = string.unpack("<I2", head)

						if header >> NameLengthShift == 4 and header & 1 == 0 and head:sub(3, 6) == expected then
							return region.Base + offset - 1 - NameBlocksOffset
						end
					end
				end
			end
		end
	end
end

Find["GObjects"] = function()
	local module = Process.MainModule()
	local moduleEnd = module.Base + module.Size

	for _, region in ipairs(Process.Regions()) do
		local inModule = region.Base >= module.Base and region.Base < moduleEnd

		if inModule and region.Protection:find("w", 1, true) then
			local data = Process.ReadBytes(region.Base, region.Size)

			for offset = 1, #data - 0x1F, 8 do
				local count = string.unpack("<i4", data, offset + NumElementsOffset)
				local chunks = string.unpack("<i8", data, offset + ObjectsOffset)

				if count > 1000 and count <= 5000000 and chunks > 0x10000 and chunks < 0x7FFFFFFFFFFF then
					local arrayAddress = region.Base + offset - 1

					if FindObjectsPerChunk(arrayAddress) ~= 0 then
						return arrayAddress
					end
				end
			end
		end
	end
end
