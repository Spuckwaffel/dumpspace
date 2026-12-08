local Rol32 = Bits.Rol32
local Rol64 = Bits.Rol64
local Bswap32 = Bits.Bswap32
local Bswap64 = Bits.Bswap64
local Clmul = Bits.Clmul
local ReadU16 = Process.ReadU16
local ReadU32 = Process.ReadU32
local ReadU64 = Process.ReadU64

local Mask32 = 0xFFFFFFFF
local FnvPrime32 = 0x1000193
local FnvPrime64 = 0x100000001B3

local ImageBase = Process.Base()

local GObjectsInput0Rva = 0xF9C80E0
local GObjectsInput1Address = 0x7FFE0330
local GObjectsInput2Rva = 0xF9C8120
local GObjectsMixKey = 0xAABB36314B1C1B0F
local GObjectsChunksKey = 0xC78CB47100000000
local GObjectsCountKey = 0x337BE3D8

local HeaderMultiplier = 0x88002D15974E4E79
local HeaderAddend = 0x14FEFA5ABF5E517C
local UObjectClassOffset = 0x60
local UObjectOuterOffset = 0x80
local UObjectNameOffset = 0x20

local GNamesPool = ImageBase + 0xF6F8D40
local GNamesHashBase = GNamesPool + 0x10
local GNamesSlotBase = GNamesPool + 0x20
local GNamesEntryKey = 0x47E129D90D2453EE
local GNamesEntryAddend = 0x8DFAD2069F413123
local NameLengthShift = 6

local NameKeyTableRva = 0xF5C525C + 0x8
local NameKeyMask = 0x3F
local NameSeedAdd = -0x57D9
local NameOddMultiplier = 0xFFFF57D9
local NameOddAddend = 0xC78A
local NameStateMultiplier = 0x6E7335F1
local NameStateAddend = 0x7CEFD184
local NameNarrowShift = 3

local FPropertyOffsetKey = 0x3C329AB7

local function DecodeGObjectsBase(low0, high0, input1, low2, high2)
	local partB = Clmul(low0, 0xCEF0F7770D64079A) ~ Clmul(high0, 0xA03BCBC0A827C78B) ~ input1 ~ (input1 << 32) ~ 0x50D2D1CBAF2D2E34

	local rotated = Rol64(Rol64(partB, 30) * FnvPrime64 + GObjectsMixKey, 45)
	local partA = (rotated * FnvPrime64 + GObjectsMixKey) ~ Clmul(low2, 0x113EDE7807F39F5A) ~ Clmul(high2, 0x469BE2F8A827C78B) ~ 0xAC75B2004442F425

	return partA + partB
end

local function UObjectSlotHash(objectAddress)
	local slotAddress = objectAddress + 0x10

	local first = (Rol32(slotAddress & Mask32, 17) * FnvPrime32 + 0x67641BAE) & Mask32
	local second = (Rol32(first, 19) * FnvPrime32 + ((slotAddress >> 32) & Mask32) + 0x67641BAE) & Mask32
	local extracted = (((Rol32(second, 17) * FnvPrime32 + 0x67641BAE) & Mask32) >> 13) & 0x7FFFF

	local multiplied = (extracted * FnvPrime32) & 0x7FFFFFF
	local widened = (((extracted * FnvPrime32 + 0x67641BAE) & Mask32) >> 16) & 0xFFFF

	return ((multiplied + 0x7641BAE) & 0x7FFFFFF) ~ widened
end

local function UObjectSlotAddress(objectAddress, slot)
	local hash = UObjectSlotHash(objectAddress)

	if slot == 0 then
		return objectAddress + ((hash & 3) << 5) + 0x20
	end

	if slot == 1 then
		return objectAddress + ((((hash + 1) & 0x7FFFFFF) & 3) << 5) + 0x20
	end

	return objectAddress + (((hash & 3) ~ 2) << 5) + 0x20
end

local function DecodeHeaderValue(low, high)
	local first = Rol64(low + 0xBC1BAC109C05B187, 47) * HeaderMultiplier + HeaderAddend
	local second = Rol64((high ~ first) + 0x43E47A12974E4E78, 17) * HeaderMultiplier + HeaderAddend

	return low ~ second ~ 0x154ED2AEAD1C14D3
end

local NullHeaderValue = DecodeHeaderValue(0, 0)

local function DecodeUObjectPointer(objectAddress, slot)
	local slotAddress = UObjectSlotAddress(objectAddress, slot)
	local decoded = DecodeHeaderValue(ReadU64(slotAddress), ReadU64(slotAddress + 8))

	if decoded == NullHeaderValue then
		return 0
	end

	return decoded
end

local function EncryptedInputSlot(index)
	local masked = ((index >> 8) & 0xFFFFFF) & 0xFFFF00
	local hashed = masked + GNamesHashBase

	local rotated = Rol64(((hashed & Mask32) << 32) | 0x10, 28)
	local first = ((((rotated & Mask32) * FnvPrime32 + 0x1E81D703) & Mask32) >> 4) & 0xFFFFFFF
	local second = (first * FnvPrime32 + ((hashed >> 32) & Mask32) + 0x1E81D703) & Mask32
	local third = ((((second >> 4) & 0xFFFFFFF) * FnvPrime32) + 0x1E81D703) & Mask32
	local fourth = ((((third >> 4) & 0xFFFFFFF) * FnvPrime32) + 0x1E81D703) & Mask32

	local seed = ((((third >> 4) & 7) * 3) & 7)

	return ((seed + 3) & 7) ~ ((fourth >> 16) & 7)
end

local function EncryptedInputAddress(index, slot)
	return ((((index >> 16) & 0xFFFF) << 8) | (slot << 5)) + GNamesSlotBase
end

local function ScrambleEntryInput(input)
	return (((input >> 48) & 0xFF) << 56) | ((input & 0xFF) << 48) | (((input >> 24) & 0xFF) << 40) | (((input >> 8) & 0xFF) << 32) |
	       (((input >> 40) & 0xFF) << 24) | (((input >> 56) & 0xFF) << 16) | (((input >> 16) & 0xFF) << 8) | ((input >> 32) & 0xFF)
end

local function DecodeNameEntryAddress(index)
	local slot = EncryptedInputSlot(index)

	local firstInput = ReadU64(EncryptedInputAddress(index, slot))
	local secondInput = ReadU64(EncryptedInputAddress(index, (slot + 1) & 7))

	local firstKey = ScrambleEntryInput(firstInput) ~ GNamesEntryKey
	local rotated = Rol64(Rol64(firstKey, 49) * FnvPrime64 + GNamesEntryAddend, 51)
	local mixed = (rotated * FnvPrime64 + GNamesEntryAddend) ~ ScrambleEntryInput(secondInput) ~ GNamesEntryKey

	local entry = ((index & 0xFFFF) << 1) + mixed + firstKey

	local rotatedByte = (((rotated & 0xFF) * 0xB3) + 0x23) & 0xFF
	local lowByte = ((((index & 0x7F) << 1) & 0xFF) + (rotatedByte ~ ((secondInput >> 32) & 0xFF) ~ 0xEE) + (((firstInput >> 32) & 0xFF) ~ 0xEE)) & 0xFF

	return (entry & ~0xFF) | lowByte
end

local nameKeys = {}

do
	local keyTable = ImageBase + NameKeyTableRva

	for position = 0, NameKeyMask do
		nameKeys[position] = ReadU16(keyTable + position * 2)
	end
end

local characterKeys = {}

local function NameCharacterKey(position, length)
	local cacheIndex = length * 0x4000 + position

	if characterKeys[cacheIndex] ~= nil then
		return characterKeys[cacheIndex]
	end

	local state = (length + NameSeedAdd) & 0xFFFF

	for _ = 1, position >> 1 do
		state = (state * NameStateMultiplier + NameStateAddend) & Mask32
	end

	if (position & 1) ~= 0 then
		state = (state * NameOddMultiplier + NameOddAddend) & Mask32
	end

	local key = nameKeys[state & NameKeyMask]
	characterKeys[cacheIndex] = key

	return key
end

local function DecodeNameHeader(header)
	local encodedLength = (header & 0x1F) | ((header >> 5) & 0x3E0)
	local isWide = (header & 0x8000) ~= 0

	local characterCount = isWide and encodedLength >> 1 or encodedLength
	local wideFlag = isWide and 1 or 0

	return (characterCount << NameLengthShift) | wideFlag
end

local function DecodeFFieldName(low, high)
	return Rol64(low ~ Clmul(low, 0x7A7CF640DD8ACDDB) ~ Clmul(high, 0xE2011048A827C78B) ~ 0xF05501B9882243DE, 32)
end

local function DecodeFFieldClassName(value)
	local high = ((Rol32((value >> 32) & Mask32, 17) ~ 0xB3812B10) + 0x6A77A640) & Mask32
	local low = ((Rol32(value & Mask32, 17) ~ 0x411EDA5A) + 0x92D2DF71) & Mask32

	return Rol64(((high << 32) | low) ~ 0x42DE40E4DAAB8308, 32) & Mask32
end

Decrypt["GObjects.Address"] = function()
	local input0 = ImageBase + GObjectsInput0Rva
	local input2 = ImageBase + GObjectsInput2Rva

	return DecodeGObjectsBase(ReadU64(input0), ReadU64(input0 + 8), ReadU32(GObjectsInput1Address), ReadU64(input2), ReadU64(input2 + 8))
end

Decrypt["GObjects.Objects"] = function(value)
	return Bswap64(value ~ GObjectsChunksKey)
end

Decrypt["GObjects.NumElements"] = function(value)
	return Bswap32(value ~ GObjectsCountKey)
end

Decrypt["GObjects.MaxElements"] = function(value)
	return Bswap32(value ~ GObjectsCountKey)
end

Decrypt["GObjects.NumChunks"] = function(value)
	return (Bswap32(value ~ GObjectsCountKey) + 0xFFFF) >> 16
end

Decrypt["UObject.ClassPrivate"] = function(_, address)
	return DecodeUObjectPointer(address - UObjectClassOffset, 0)
end

Decrypt["UObject.OuterPrivate"] = function(_, address)
	return DecodeUObjectPointer(address - UObjectOuterOffset, 1)
end

Decrypt["UObject.NamePrivate"] = function(_, address)
	local slotAddress = UObjectSlotAddress(address - UObjectNameOffset, 2)

	return Rol64(DecodeHeaderValue(ReadU64(slotAddress), ReadU64(slotAddress + 8)), 32)
end

Decrypt["GNames.EntryAddress"] = function(_, index)
	return DecodeNameEntryAddress(index)
end

Decrypt["FName.Header"] = function(header)
	return DecodeNameHeader(header)
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	local key = NameCharacterKey(position, length)

	if wide then
		return character ~ key
	end

	return (character ~ (key >> NameNarrowShift)) & 0xFF
end

Decrypt["FField.NamePrivate"] = function(value, address)
	return DecodeFFieldName(value, ReadU64(address + 8))
end

Decrypt["FFieldClass.Name"] = function(value)
	return DecodeFFieldClassName(value)
end

Decrypt["FProperty.Offset_Internal"] = function(value)
	return Bswap32(value ~ FPropertyOffsetKey)
end
