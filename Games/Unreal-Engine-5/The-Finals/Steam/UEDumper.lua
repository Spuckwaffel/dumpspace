local Rol16 = Bits.Rol16
local Rol32 = Bits.Rol32
local Rol64 = Bits.Rol64
local Bswap32 = Bits.Bswap32
local Bswap64 = Bits.Bswap64
local ReadU16 = Process.ReadU16
local ReadU64 = Process.ReadU64

local Mask32 = 0xFFFFFFFF
local FnvPrime32 = 0x1000193
local FnvPrime64 = 0x100000001B3

local ImageBase = Process.Base()

local GObjectsBaseInput0Rva = 0xFAE4560
local GObjectsBaseInput1Rva = 0xC5CABA0
local GObjectsChunksKey = 0xE2C9E2EA00000000
local GObjectsCountKey = 0x933FF58F

local UObjectHeaderKey = 0xCAED6C04503C9655
local UObjectClassOffset = 0x40
local UObjectOuterOffset = 0x60
local UObjectNameOffset = 0x80

local GNamesPool = ImageBase + 0xF815240
local GNamesHashBase = GNamesPool + 0xB0
local GNamesSlotBase = GNamesPool + 0xC0
local GNamesKeyTableRva = 0xF6E029C
local GNamesKeyStart = 0x2A39
local NameLengthShift = 6

local FPropertyOffsetKey = 0xE077D311

local function DecodeGObjectsBase(input0, input1)
	local rotated = Rol64(input0, 48)

	local high17 = ((input1 >> 32) & 0x1FFFF) ~ ((rotated >> 32) & 0x1FFFF)
	local top15 = ((input1 >> 49) & 0x7FFF) ~ ((rotated >> 49) & 0x7FFF)
	local middle15 = ((input1 >> 17) & 0x7FFF) ~ ((rotated >> 17) & 0x7FFF)
	local low17 = (input1 & 0x1FFFF) ~ (rotated & 0x1FFFF)

	local combined = (high17 << 47) | (top15 << 32) | (low17 << 15) | middle15

	return combined ~ 0xA89479F37853BA7F
end

local function UObjectSlotHash(objectAddress)
	local slotAddress = objectAddress + 0x10

	local first = (Rol32(slotAddress & Mask32, 13) * FnvPrime32 + 0x22CB3926) & Mask32
	local second = (Rol32(first, 18) * FnvPrime32 + ((slotAddress >> 32) & Mask32) + 0x22CB3926) & Mask32
	local extracted = (((Rol32(second, 13) * FnvPrime32 + 0x22CB3926) & Mask32) >> 14) & 0x3FFFF

	local multiplied = (extracted * FnvPrime32) & 0x7FFFFFF
	local widened = (((extracted * FnvPrime32 + 0x22CB3926) & Mask32) >> 16) & 0xFFFF

	return (((multiplied + 0x2CB3926) & Mask32) & 0x7FFFFFF) ~ widened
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

local function DecodeUObjectSlot(objectAddress, slot)
	return ReadU64(UObjectSlotAddress(objectAddress, slot)) ~ UObjectHeaderKey
end

local function NamePoolHashInputs(index)
	local highByte = (index >> 24) & 0xFF
	local swapped = Rol16((index >> 8) & 0xFFFF, 8)
	local upperBits = (swapped >> 1) & 0x7F
	local bit16 = (index >> 16) & 1

	local combined = ((highByte << 16) | (upperBits << 9) | (bit16 << 8) | ((swapped >> 8) & 0xFF)) & 0xFFFFFF
	local masked = combined & 0xFFFF00

	local rotated = Rol64((((masked + GNamesHashBase) & Mask32) << 32) | 0x30, 27)
	local mixed = (Rol32(((rotated & Mask32) * FnvPrime32 + 0xCF0272D1) & Mask32, 25) * FnvPrime32) & Mask32
	local carried = (mixed + (((masked + GNamesHashBase) >> 32) & Mask32) + 0xCF0272D1) & Mask32

	return highByte, upperBits, bit16, masked, carried
end

local function NamePoolSlot0Address(index)
	local highByte, upperBits, bit16, _, carried = NamePoolHashInputs(index)

	local first = ((((carried >> 5) & 0x7FFFFFF) * FnvPrime32) + 0xCF0272D1) & Mask32
	local slotSeed = ((((first >> 7) & 7) * 3) & 7)
	local second = ((((first >> 7) & 0x1FFFFFF) * FnvPrime32) + 0xCF0272D1) & Mask32
	local slot = ((slotSeed + 1) & 7) ~ ((second >> 16) & 7)

	local combined = ((highByte << 16) | (upperBits << 9) | (bit16 << 8) | (slot << 5)) & 0xFFFFFF

	return combined + GNamesSlotBase
end

local function NamePoolSlot1Address(index)
	local _, _, _, masked, carried = NamePoolHashInputs(index)

	local first = (carried >> 5) & 0x7FFFFFF
	local second = ((((first * FnvPrime32) + 0xCF0272D1) & Mask32) >> 7) & 0x1FFFFFF
	local third = ((second * FnvPrime32) + 0xCF0272D1) & Mask32
	local slot = ((third ~ ((third >> 16) & 0xFFFF)) + 1) & Mask32

	return ((slot & 7) << 5) + masked + GNamesSlotBase
end

local function DecodeSlotPair(encrypted)
	local low = Rol32(encrypted & Mask32, 29)
	local high = Rol32((encrypted >> 32) & Mask32, 29)

	local combined = ((((high ~ 0x87618786) + 0xC4F3C3CC) & Mask32) << 32) | (((low ~ 0x7AF95E46) + 0x28350DCD) & Mask32)

	return combined ~ 0x81A20B4051614BCC, low
end

local function DecodeNameEntryAddress(index)
	local firstSlot, firstLow = DecodeSlotPair(ReadU64(NamePoolSlot0Address(index)))
	local secondSlot, secondLow = DecodeSlotPair(ReadU64(NamePoolSlot1Address(index)))

	local rotated = Rol64(Rol64(firstSlot, 29) * FnvPrime64 + 0x57088B616EE38431, 44)
	local mixed = (rotated * FnvPrime64 + 0x57088B616EE38431) ~ secondSlot

	local entry = ((index & 0xFFFF) << 1) + mixed + firstSlot

	local lowByteKey = (((rotated & 0xFF) * 0xB3) + 0x31) & 0xFF
	local secondKey = ((((secondLow & 0xFF) ~ 0x46) + 0xCD) & 0xFF) ~ 0xCC
	local firstKey = ((((firstLow & 0xFF) ~ 0x46) + 0xCD) & 0xFF) ~ 0xCC
	local lowByte = ((((index & 0x7F) << 1) & 0xFF) + (lowByteKey ~ secondKey) + firstKey) & 0xFF

	return (entry & ~0xFF) | lowByte
end

local nameKeys = {}

do
	local keyTable = ImageBase + GNamesKeyTableRva

	for position = 0, 63 do
		nameKeys[position] = ReadU16(keyTable + position * 2)
	end
end

local function DecodeNameHeader(header)
	local encodedLength = ((header >> 8) & 3) + ((header << 2) & 0x3FC)
	local isWide = (header & 0x400) ~= 0

	local characterCount = isWide and encodedLength // 2 or encodedLength
	local wideFlag = isWide and 1 or 0

	return (characterCount << NameLengthShift) | wideFlag
end

local function DecodeFFieldName(encrypted)
	local low = Rol32(encrypted & Mask32, 5)
	local high = Rol32((encrypted >> 32) & Mask32, 5)

	local combined = ((((high ~ 0xFD7D799B) + 0x20141434) & Mask32) << 32) | (((low ~ 0x9554396F) + 0x83555E35) & Mask32)

	return Rol64(combined ~ 0xE6BA9177B679D204, 32)
end

local function DecodeFFieldClassName(low, address)
	local high = ReadU64(address + 8)

	local added = Rol64(low + 0x6FA23D8D138AFAFF, 21) * 0x1F5EDC886EF10501 + 0x61C54142B4DF4FE8
	local multiplied = Rol64((added ~ high) + 0x905D01F86EF10500, 43) * 0x1F5EDC886EF10501

	return Rol64((multiplied + 0x61C54142B4DF4FE8) ~ low ~ 0x5933D28928F31315, 32) & Mask32
end

Decrypt["GObjects.Address"] = function()
	return DecodeGObjectsBase(ReadU64(ImageBase + GObjectsBaseInput0Rva), ReadU64(ImageBase + GObjectsBaseInput1Rva))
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
	return DecodeUObjectSlot(address - UObjectClassOffset, 0)
end

Decrypt["UObject.OuterPrivate"] = function(_, address)
	return DecodeUObjectSlot(address - UObjectOuterOffset, 1)
end

Decrypt["UObject.NamePrivate"] = function(_, address)
	return Rol64(DecodeUObjectSlot(address - UObjectNameOffset, 2), 32)
end

Decrypt["GNames.EntryAddress"] = function(_, index)
	return DecodeNameEntryAddress(index)
end

Decrypt["FName.Header"] = function(header)
	return DecodeNameHeader(header)
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	local key = nameKeys[(length + GNamesKeyStart + position) & 0x3F]

	if wide then
		return (character ~ key) & 0xFFFF
	end

	return (character ~ (key >> 3)) & 0xFF
end

Decrypt["FField.NamePrivate"] = function(value)
	return DecodeFFieldName(value)
end

Decrypt["FFieldClass.Name"] = function(value, address)
	return DecodeFFieldClassName(value, address)
end

Decrypt["FProperty.Offset_Internal"] = function(value)
	return Bswap32(value ~ FPropertyOffsetKey)
end
