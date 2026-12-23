Find["GNames"] = function()
	local module = Process.MainModule()
	local moduleEnd = module.Base + module.Size
	
	local candidates = {}
	
	for _, match in ipairs(Process.FindPattern("8B 41 ?? 0F B7 C8 C1 E8 ?? 48 8D 15 ?? ?? ?? ?? C1 E1 ?? 48 03 8C C2 ?? ?? ?? ??")) do
		local pool = match + 16 + Process.ReadI32(match + 12)
		local blockOffset = Process.ReadI32(match + 23)
	
		local plausible = pool >= module.Base and pool < moduleEnd and blockOffset > 0 and blockOffset & 7 == 0 and blockOffset <= 0x100000
	
		if plausible and Process.ReadU64(pool + blockOffset) ~= 0 then
			local blockTable = pool + blockOffset
			candidates[blockTable] = (candidates[blockTable] or 0) + 1
		end
	end
	
	local bestScore = 0
	local bestCount = 0
	local best = nil
	
	for blockTable, score in pairs(candidates) do
		if score > bestScore then
			bestScore = score
			bestCount = 1
			best = blockTable
		elseif score == bestScore then
			bestCount = bestCount + 1
		end
	end
	
	if bestCount ~= 1 then
		Log("FragPunk: FName::ToString matched " .. bestCount .. " equally plausible name pools")
		return nil
	end
	
	return best
end

Find["GObjects"] = function()
	local module = Process.MainModule()
	local moduleEnd = module.Base + module.Size
	
	local candidates = {}
	
	local function CountReferenceNear(match)
		local before = Process.ReadBytes(match - 0x80, 0x80)
		local found = 0
	
		for position = 1, #before - 5 do
			if before:byte(position) == 0x3B and before:byte(position + 1) == 0x05 then
				local compareAddress = match - 0x80 + position - 1
				local countAddress = compareAddress + 6 + string.unpack("<i4", before, position + 2)
				local count = Process.ReadI32(countAddress)
	
				if countAddress >= module.Base and countAddress < moduleEnd and count > 0 and count <= 5000000 then
					found = countAddress
				end
			end
		end
	
		return found
	end
	
	local function Consider(match, isCurrent)
		local globalSlot = match + 7 + Process.ReadI32(match + 3)
		if globalSlot < module.Base or globalSlot >= moduleEnd then
			return
		end
	
		local countAddress = CountReferenceNear(match)
	
		if countAddress == 0 then
			if isCurrent then
				return
			end
	
			countAddress = globalSlot + 0x1C
		end
	
		local count = Process.ReadI32(countAddress)
		if count <= 0 or count > 5000000 then
			return
		end
	
		if isCurrent and math.abs(countAddress - globalSlot) > 0x1000 then
			return
		end
	
		local chunks = Process.ReadU64(globalSlot)
		if chunks == 0 then
			return
		end
	
		local validChunks = 0
	
		for index = 0, 3 do
			if Process.ReadU64(chunks + index * 8) ~= 0 then
				validChunks = validChunks + 1
			end
		end
	
		if isCurrent and validChunks < math.min(4, (count + 0xFFFF) >> 16) then
			return
		end
	
		if validChunks > 0 then
			candidates[globalSlot] = math.max(candidates[globalSlot] or 0, validChunks + 1)
		end
	end
	
	for _, match in ipairs(Process.FindPattern("48 8B 15 ?? ?? ?? ?? 4C 63 C1 48 98 48 8D 0C 40 48 C1 E1 03 4A 03 0C C2 EB 02 31 C9 8B 41 04 A9 00 00 00 40")) do
		Consider(match, false)
	end
	
	for _, match in ipairs(Process.FindPattern("48 8B 15 ?? ?? ?? ?? 48 63 C9 48 98")) do
		if Process.ReadBytes(match + 12, 0x18 - 5):find("\x48\xC1\xE3\x03", 1, true) then
			Consider(match, true)
		end
	end
	
	local bestScore = 0
	local bestCount = 0
	local best = nil
	
	for globalSlot, score in pairs(candidates) do
		if score > bestScore then
			bestScore = score
			bestCount = 1
			best = globalSlot
		elseif score == bestScore then
			bestCount = bestCount + 1
		end
	end
	
	if bestCount ~= 1 then
		Log("FragPunk: the object array lookup matched " .. bestCount .. " equally plausible chunk tables")
		return nil
	end
	
	return best
end

local ObjectsPerChunk = 0x10000
local ItemStride = 0x18
local ObjectPointerOffset = 0x8
local MaximumChunks = 0x400

local GObjectsAddress = 0
local CountedArray = 0
local CountedObjects = 0

local function CountObjects(arrayAddress)
	local chunks = Process.ReadU64(arrayAddress)
	if chunks == 0 then
		return 0
	end

	local chunkCount = 0

	while chunkCount < MaximumChunks and Process.ReadU64(chunks + chunkCount * 8) ~= 0 do
		chunkCount = chunkCount + 1
	end

	if chunkCount == 0 then
		return 0
	end

	local lastChunk = Process.ReadU64(chunks + (chunkCount - 1) * 8)
	local lastIndex = -1

	for index = 0, ObjectsPerChunk - 1 do
		if Process.ReadU64(lastChunk + index * ItemStride + ObjectPointerOffset) ~= 0 then
			lastIndex = index
		end
	end

	return (chunkCount - 1) * ObjectsPerChunk + lastIndex + 1
end

local function ObjectCount(arrayAddress)
	if CountedArray ~= arrayAddress then
		CountedArray = arrayAddress
		CountedObjects = CountObjects(arrayAddress)
	end

	return CountedObjects
end

Decrypt["GObjects.Address"] = function(value)
	GObjectsAddress = value
	CountedArray = 0
	
	return value
end

Decrypt["GObjects.NumElements"] = function()
	return ObjectCount(GObjectsAddress)
end

Decrypt["GObjects.MaxElements"] = function()
	return ((ObjectCount(GObjectsAddress) + ObjectsPerChunk - 1) // ObjectsPerChunk) * ObjectsPerChunk
end

Decrypt["GObjects.NumChunks"] = function()
	return (ObjectCount(GObjectsAddress) + ObjectsPerChunk - 1) // ObjectsPerChunk
end

Decrypt["UFunction.Func"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 59) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFEE78D ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 45)
end

Decrypt["UStruct.SuperStruct"] = function(value, address)
	if (((value ~ 0x8000000000000000) >= 0x7FFFFFFFFFF00000 or value == 0x0)) then
		return 0
	end
	
	return (value ~ 0xEF7D0)
end

Decrypt["UStruct.Children"] = function(value, address)
	if (((value ~ 0x8000000000000000) >= 0x7FFFFFFFFFF00000 or value == 0x0)) then
		return 0
	end
	
	return (value ~ 0xFD7C0)
end

Decrypt["FStructProperty.Struct"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 51) ~ 0xFDDAC789)
	return Bits.Ror64((0xFFFADFFB ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 37)
end

Decrypt["FFieldClass.Name"] = function(value, address)
	local v1 = Bits.Ror32((0xA3BD7DED ~ (value >> 32)), 18)
	local v2 = Bits.Ror32(((value & 0xFFFFFFFF) ~ 0xA3BD7DED), 18)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | ((v2 >> 24) << 24) | ((v1 & 0xFF) << 32) | (((v1 >> 8) & 0xFF) << 40) | (((v1 >> 16) & 0xFF) << 48) | ((v1 >> 24) << 56))
	return v3
end

Decrypt["USceneComponent.RelativeLocation_Address"] = function(component)
	return component + 0x100
end

local function BoneArrayKey(component)
	local v1 = (0x89C7DAFD00000000 ~ Bits.Ror64((0xFDDADF9B ~ Bits.Ror64(component, 21)), 14))
	local v2 = Bits.Ror64(Bits.Bswap64(v1), 7)
	return Bits.Bswap64(v2)
end

local function BoneArrays(value)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 38) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDECFC9 ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 24)
end

Decrypt["USkinnedMeshComponent.ComponentSpaceTransformsArray_Address"] = function(component)
	local key = BoneArrayKey(component)
	local hash = 0xCBF29CE484222325
	
	for shift = 0, 56, 8 do
		hash = (hash ~ ((key >> shift) & 0xFF)) * 0x100000001B3
	end
	
	local map = Process.Base() + 0x13A4CE40
	local bucketIndex = hash & Process.ReadU64(map + 0x8)
	local entry = 3
	
	while entry == 3 do
		local segment = 0
	
		while (bucketIndex >> (segment + 1)) ~= 0 do
			segment = segment + 1
		end
	
		local segmentStart = (1 << segment) & 0xFFFFFFFFFFFFFFFE
		local buckets = Process.ReadU64(map + 0x38 + segment * 8)
	
		if buckets == 0 then
			return 0
		end
	
		entry = Process.ReadU64(buckets + (bucketIndex - segmentStart) * 0x10 + 0x8)
	
		if segment == 0 and entry == 3 then
			return 0
		end
	
		bucketIndex = bucketIndex & ((1 << segment) - 1)
	end
	
	for _ = 1, 4096 do
		if entry < 0x40 then
			return 0
		end
	
		if Process.ReadU64(entry + 0x10) == key then
			local arrays = BoneArrays(Process.ReadU64(entry + 0x18))
			local current = Process.ReadI32(component + 0x6A8)
	
			if arrays == 0 or current < 0 or current > 1 then
				return 0
			end
	
			return arrays + current * 0x10
		end
	
		entry = Process.ReadU64(entry)
	end
	
	return 0
end

Decrypt["USkinnedMeshComponent.SkeletalMesh"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 33) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFAEFEB ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 19)
end

Decrypt["AActor.Owner"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 48) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDAFFBB ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 34)
end

Decrypt["AActor.RootComponent"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 51) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDEDF99 ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 37)
end

Decrypt["AController.Pawn"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 52) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDBEFB9 ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 38)
end

Decrypt["APlayerController.Player"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 44) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFAEFFF ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 30)
end

Decrypt["APlayerController.AcknowledgedPawn"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 49) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFBEF9B ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 35)
end

Decrypt["APlayerController.PlayerCameraManager"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 44) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFBCF89 ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 30)
end

Decrypt["APlayerController.PlayerInput"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 33) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDFFFF9F ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 19)
end

Decrypt["APlayerState.PawnPrivate"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 36) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDEFFBF ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 22)
end

Decrypt["UPlayer.PlayerController"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 35) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDAE7AF ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 21)
end

Decrypt["UGameEngine.GameInstance"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 42) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDEE7BF ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 28)
end

Decrypt["UCanvas.DefaultTexture"] = function(value, address)
	if value == 0xFFFFFFFFFFFFFFFF then
		return 0
	end
	
	local v1 = (Bits.Ror64(Bits.Bswap64(value), 48) ~ 0xFDDAC789)
	return Bits.Ror64((0xFDDAFFBB ~ Bits.Ror64(Bits.Bswap64(v1), 50)), 34)
end

