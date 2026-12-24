local ReadU16 = Process.ReadU16
local ReadU32 = Process.ReadU32
local ReadU64 = Process.ReadU64

local Mask32 = 0xFFFFFFFF
local ImageBase = Process.Base()

local IndexMultiplier = 0x7D0CEC71
local NameIndexAddend = 0xFCA93BA6
local NameNumberAddend = 0x9095B7A6
local InternalIndexAddend = 0x82E9EA2C
local PropertiesSizeAddend = 0xCA266FF5

local ObjectsMultiplier = 0x00CF9D5A46BC38A3
local ObjectsAddend = 0x7C8DD59B54E6ECB7
local NumElementsAddend = 0x7484F22D
local ObjectPointerAddend = 0x454F323E
local ElementsPerChunk = 0x10000

local FlagsMultiplier = 0x00CF9D5A46BC38A3
local ClassCastFlagsAddend = 0x40853F502C95805B
local PropertyFlagsAddend = 0xDF7F3E2800D450BC

local FieldPointerAddend = 0x7E8FBAFADD0C67E4
local FieldPointerKey = 0xCF37455B2C93E334
local FieldPointerOffset = 0x1260A1970792BF08

local ParmsSizeAddend = 0xF6E2
local ParmsSizeMultiplier = 0xC267

local NameBlocks = ImageBase + 0x19DC1CC0 + 0xC780
local NamePages = ImageBase + 0x19DDE4F8 + 0x8

local NameLengthMask = 0x3FF
local NameLengthKey = 0x5F
local NameWideFlag = 0x8000
local NamePagePointerMask = 0xFF00FFFFFFFFFFFF
local NamePageCompressedBit = 55
local NameLengthShift = 6

local nameHeaders = {}

local function DecodeIndex(value, addend)
	if value == 0 then
		return 0
	end

	local decoded = (value * IndexMultiplier + addend) & Mask32
	if decoded == 0 then
		return addend
	end

	return decoded
end

local function NameEntry(index)
	local block = ReadU64(NameBlocks + ((index >> 16) & 0xFFFF) * 8)
	if block == 0 then
		return 0
	end

	return block + (index & 0xFFFF) * 2
end

local function IsNumberedEntry(entry)
	return entry ~= 0 and (ReadU16(entry) & NameLengthMask) == NameLengthKey
end

local function DecodeFieldPointer(value)
	if (value & 1) == 0 then
		return value
	end

	return (((value & ~1) - FieldPointerAddend) ~ FieldPointerKey) - FieldPointerOffset
end

Decrypt["GObjects.Objects"] = function(value, address)
	return value * ObjectsMultiplier + ObjectsAddend
end

Decrypt["GObjects.NumElements"] = function(value, address)
	return (value * IndexMultiplier + NumElementsAddend) & Mask32
end

Decrypt["GObjects.MaxElements"] = function(value, address)
	return (value * IndexMultiplier + NumElementsAddend) & Mask32
end

Decrypt["GObjects.NumChunks"] = function(value, address)
	local count = (value * IndexMultiplier + NumElementsAddend) & Mask32

	return (count + ElementsPerChunk - 1) // ElementsPerChunk
end

Decrypt["GObjects.Item"] = function(value, address)
	if value == 0 then
		return 0
	end

	local high = value & ~(Mask32 << 3)
	local low = ((value >> 3) & Mask32) * IndexMultiplier + ObjectPointerAddend

	return high | ((low & Mask32) << 3)
end

Decrypt["FName.ComparisonIndex"] = function(value, address)
	local index = DecodeIndex(value, NameIndexAddend)
	local entry = NameEntry(index)

	if IsNumberedEntry(entry) then
		return DecodeIndex(ReadU32(entry + 2), NameIndexAddend)
	end

	return index
end

Decrypt["FName.Number"] = function(value, address)
	local entry = NameEntry(DecodeIndex(value, NameIndexAddend))

	if IsNumberedEntry(entry) then
		return DecodeIndex(ReadU32(entry + 6), NameNumberAddend)
	end

	return 0
end

Decrypt["GNames.EntryAddress"] = function(entryAddress, index)
	if entryAddress == 0 then
		return 0
	end

	local header = ReadU16(entryAddress)
	local length = (header & NameLengthMask) ~ NameLengthKey

	if (header & NameWideFlag) ~= 0 then
		nameHeaders[entryAddress] = (length << NameLengthShift) | 1
		return entryAddress
	end

	local page = ReadU64(NamePages + ReadU16(entryAddress + 2) * 8)
	if page == 0 then
		return 0
	end

	local state = ReadU64(page)
	local text = state & NamePagePointerMask

	if text == 0 or ((state >> NamePageCompressedBit) & 1) ~= 0 then
		return 0
	end

	local textAddress = text + ReadU16(entryAddress + 4) - 2
	nameHeaders[textAddress] = length << NameLengthShift

	return textAddress
end

Decrypt["FName.Header"] = function(value, address)
	if nameHeaders[address] == nil then
		return 0
	end

	return nameHeaders[address]
end

Decrypt["UObject.InternalIndex"] = function(value, address)
	return (value * IndexMultiplier + InternalIndexAddend) & Mask32
end

Decrypt["UStruct.ChildProperties"] = function(value, address)
	return DecodeFieldPointer(value)
end

Decrypt["UStruct.PropertiesSize"] = function(value, address)
	return (value * IndexMultiplier + PropertiesSizeAddend) & Mask32
end

Decrypt["UStruct.MinAlignment"] = function(value, address)
	return value & 0xFFFF
end

Decrypt["UClass.ClassCastFlags"] = function(value, address)
	return value * FlagsMultiplier + ClassCastFlagsAddend
end

Decrypt["UFunction.ParmsSize"] = function(value, address)
	return ((value - ParmsSizeAddend) * ParmsSizeMultiplier) & 0xFFFF
end

Decrypt["FField.Next"] = function(value, address)
	return DecodeFieldPointer(value)
end

Decrypt["FProperty.PropertyFlags"] = function(value, address)
	return value * FlagsMultiplier + PropertyFlagsAddend
end

local WorldAddend = 0x7F26138A
local WorldMultiplier = 0xCF9D5A46BC38A3

Decrypt["GWorld"] = function(value, address)
	return (value - WorldAddend) * WorldMultiplier
end
