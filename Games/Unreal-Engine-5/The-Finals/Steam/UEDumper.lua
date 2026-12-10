local cachedReadsU16 = {}

local function CachedReadU16(address)
	if cachedReadsU16[address] == nil then
		cachedReadsU16[address] = Process.ReadU16(address)
	end
	return cachedReadsU16[address]
end

Decrypt["GObjects.Address"] = function()
	local v1 = (Process.ReadU64(Process.Base() + 0xEF30210) ~ 0x1D91A1B4B006F193)
	local v3 = (((((v1 & 0xFFFFFFFF) << 25) & 0xFFFFFFFF) | ((((v1 >> 32) << 25) & 0xFFFFFFFF) << 32)) | (((v1 & 0xFFFFFFFF) >> 7) | (((v1 >> 32) >> 7) << 32)))
	local v5 = ((((v3 & 0xFFFFFFFF) + 0x4FF90E6D) & 0xFFFFFFFF) | ((((v3 >> 32) + 0xE26E5E4C) & 0xFFFFFFFF) << 32))
	local v7 = (((~v5) & 0x362A67A98511D79) | (0xFC9D598567AEE286 & v5))
	local v8 = (((Bits.Rol64(((Bits.Rol64(v7, 42) * 0x100000001B3) + 0xD47F543A11145A09), 50) * 0x100000001B3) + 0xD47F543A11145A09) ~ (0xBC3725CD51259CCC ~ (0x80336830791A9BAC ~ Process.ReadU64(Process.Base() + 0xEF30250))))
	return (v8 + v7)
end

Decrypt["GObjects.Objects"] = function(value)
	local v1 = (0xB4351AC000000000 ~ value)
	return Bits.Bswap64(v1)
end

local function GObjectsCount(value)
	local v1 = (0xE68641CF ~ value)
	return Bits.Bswap32(v1)
end

Decrypt["GObjects.NumElements"] = function(value)
	return GObjectsCount(value)
end

Decrypt["GObjects.MaxElements"] = function(value)
	return GObjectsCount(value)
end

Decrypt["GObjects.NumChunks"] = function(value)
	return (GObjectsCount(value) + 0xFFFF) >> 16
end

Decrypt["UObject.ClassPrivate"] = function(_, address)
	local object = address - 0x40
	local v1 = (0x10 + object)
	local v2 = ((((v1 >> 32) & 0xFFFFFFFF) + ((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x164C0A51) & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF)
	return ((0x3E3EDB5803A21B8C ~ Process.ReadU64(((v1 + (((((v3 >> 16) ~ v3) & 3) << 5) & 0xFFFFFFFF)) + 0x10))) ~ 0x67D00DADFCBE84AD)
end

Decrypt["UObject.OuterPrivate"] = function(_, address)
	local object = address - 0x60
	local v1 = (0x10 + object)
	local v2 = ((((v1 >> 32) & 0xFFFFFFFF) + ((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x164C0A51) & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF)
	return ((0x3E3EDB5803A21B8C ~ Process.ReadU64(((v1 + (((((((v3 >> 16) ~ v3) + 1) & 0xFFFFFFFF) & 3) << 5) & 0xFFFFFFFF)) + 0x10))) ~ 0x67D00DADFCBE84AD)
end

Decrypt["UObject.NamePrivate"] = function(_, address)
	local object = address - 0x80
	local v1 = (0x10 + object)
	local v2 = ((((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF) + ((v1 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x164C0A51) & 0xFFFFFFFF), 18) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF), 14) * 0x1000193) & 0xFFFFFFFF) + 0x164C0A51) & 0xFFFFFFFF)
	return Bits.Rol64((0x67D00DADFCBE84AD ~ (0x3E3EDB5803A21B8C ~ Process.ReadU64(((object + ((((((v3 >> 16) ~ v3) & 3) ~ 2) << 5) & 0xFFFFFFFF)) + 0x20)))), 32)
end

Decrypt["GNames.EntryAddress"] = function(_, index)
	local v1 = (0x29F92080BEE79780 ~ index)
	local v4 = (((v1 >> 32) + 0x1935A9EC) & 0xFFFFFFFF)
	local v5 = (((v1 & 0xFFFFFFFF) + 0xABAAF9CB) & 0xFFFFFFFF)
	local v6 = Bits.Rol32((0xABAAF9CB ~ ((((((v5 << 31) & 0xFFFFFFFF) | (((v4 << 31) & 0xFFFFFFFF) << 32)) | ((v5 >> 1) | ((v4 >> 1) << 32))) ~ 0x1935A9ECABAAF9CB) & 0xFFFFFFFF)), 1)
	local v7 = (((v6 + 0x54550635) & 0xFFFFFFFF) ~ 0x29F92080BEE79780)
	local v8 = (((v7 & 0xFFFF) | (((v7 >> 16) & 0xFFFF) << 16)) ~ 0x29F92080BEE79780)
	local v9 = (((v8 >> 32) + 0x1935A9EC) & 0xFFFFFFFF)
	local v10 = (((v8 & 0xFFFFFFFF) + 0xABAAF9CB) & 0xFFFFFFFF)
	local v11 = Bits.Rol32((((((((v10 << 31) & 0xFFFFFFFF) | (((v9 << 31) & 0xFFFFFFFF) << 32)) | ((v10 >> 1) | ((v9 >> 1) << 32))) ~ 0x1935A9ECABAAF9CB) & 0xFFFFFFFF) ~ 0xABAAF9CB), 1)
	local v12 = (0xBEE79780 ~ ((v11 + 0x54550635) & 0xFFFFFFFF))
	local v13 = ((v12 >> 8) & 0xFFFF00)
	local v14 = ((v13 + (Process.Base() + 0xEC60E40)) + 0x3010)
	local v15 = ((((Bits.Rol32(((((Bits.Rol32((v14 & 0xFFFFFFFF), 25) * 0x1000193) & 0xFFFFFFFF) + 0xBF3E036F) & 0xFFFFFFFF), 25) * 0x1000193) & 0xFFFFFFFF) + ((v14 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v16 = (((((((((Bits.Rol32(((v15 + 0xBF3E036F) & 0xFFFFFFFF), 25) * 0x1000193) & 0xFFFFFFFF) + 0xBF3E036F) & 0xFFFFFFFF) >> 7) * 0x1000193) & 0xFFFFFFFF) + 0xBF3E036F) & 0xFFFFFFFF)
	local v17 = ((v16 >> 16) ~ v16)
	local v18 = ((Process.Base() + 0xEC60E40) + v13)
	local v19 = (((((v17 & 7) << 5) & 0xFFFFFFFF) + v18) + 0x3020)
	local v20 = (Process.ReadU64(v19) ~ 0xF401C0BE961D3D9A)
	local v21 = (Process.ReadU64(v19 + 8) ~ 0xF401C0BE961D3D9A)
	local v22 = ((v20 << 19) | (v20 >> 45))
	local v23 = ((v21 << 19) | (v21 >> 45))
	local v24 = ((((v22 >> 48) | (v23 << 16)) & 0xFF) | ((((v22 >> 40) | (v23 << 24)) & 0xFF) << 8) | ((((v22 >> 8) | (v23 << 56)) & 0xFF) << 16) | ((((v22 >> 16) | (v23 << 48)) & 0xFF) << 24) | ((((v22 >> 56) | (v23 << 8)) & 0xFF) << 32) | ((((v22 >> 24) | (v23 << 40)) & 0xFF) << 40) | ((((v22 >> 32) | (v23 << 32)) & 0xFF) << 48) | ((v22 & 0xFF) << 56))
	local v26 = (v24 ~ 0xD2DA408467C8B783)
	local v27 = (((((((v17 + 1) & 0xFFFFFFFF) & 7) << 5) & 0xFFFFFFFF) + v18) + 0x3020)
	local v28 = (0xF401C0BE961D3D9A ~ Process.ReadU64(v27))
	local v29 = (0xF401C0BE961D3D9A ~ Process.ReadU64(v27 + 8))
	local v30 = ((v28 << 19) | (v28 >> 45))
	local v31 = ((v29 << 19) | (v29 >> 45))
	local v32 = ((((v30 >> 48) | (v31 << 16)) & 0xFF) | ((((v30 >> 40) | (v31 << 24)) & 0xFF) << 8) | ((((v30 >> 8) | (v31 << 56)) & 0xFF) << 16) | ((((v30 >> 16) | (v31 << 48)) & 0xFF) << 24) | ((((v30 >> 56) | (v31 << 8)) & 0xFF) << 32) | ((((v30 >> 24) | (v31 << 40)) & 0xFF) << 40) | ((((v30 >> 32) | (v31 << 32)) & 0xFF) << 48) | ((v30 & 0xFF) << 56))
	local v34 = (((((Bits.Rol64(((Bits.Rol64(v26, 43) * 0x100000001B3) + 0x199035924D700A0F), 28) * 0x100000001B3) + 0x199035924D700A0F) ~ (v32 ~ 0xD2DA408467C8B783)) + v26) + ((v12 & 0xFFFF) * 2))
	local v35 = (0x8F226EAA ~ v34)
	local v36 = (0x82EAADA700000000 ~ (0x28848F2800000000 ~ Bits.Bswap64(v35)))
	return Bits.Bswap64(v36)
end

local function FNameEncodedLength(header)
	local v1 = (((Bits.Rol16(header, 4) | ((header >> 16) << 16)) & 0xFFFFFFFF) & 0x3FF)
	return v1
end

Decrypt["FName.Header"] = function(header)
	local wide = (header & 0x40) == 0x40
	local length = FNameEncodedLength(header)
	if wide then
		length = length // 2
	end
	return (length << 6) | (wide and 1 or 0)
end

local function FNameEncodeHeader(encodedLength, stateBits)
	local header = stateBits
	header = header | (((encodedLength >> 0) & 0xF) << 12)
	header = header | (((encodedLength >> 4) & 0x3F) << 0)
	return header
end
local function FNameDecodeNarrow(character, state)
	return (((CachedReadU16((((Process.Base() + 0xEB4725C) + ((state & 0x3F) * 2)) + 0x68)) >> 3) & 0xFF) ~ character)
end
local function FNameDecodeNarrowStart(header)
	return ((0x1F14 + (((Bits.Rol16(header, 4) | ((header >> 16) << 16)) & 0xFFFFFFFF) & 0x3FF)) & 0xFFFFFFFF)
end
local function FNameDecodeWide(character, state)
	return (CachedReadU16((((Process.Base() + 0xEB4725C) + ((state & 0x3F) * 2)) + 0x68)) ~ character)
end
local function FNameDecodeWideStart(header)
	return ((0x1F14 + ((((Bits.Rol16(header, 4) | ((header >> 16) << 16)) & 0xFFFFFFFF) & 0x3FF) >> 1)) & 0xFFFFFFFF)
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	if wide then
		local state = FNameDecodeWideStart(FNameEncodeHeader(length * 2, 0x40))
		for step = 1, position do
			state = (state * 0xFFFFE0EC + 0xC487) & 0xFFFFFFFF
		end
		return FNameDecodeWide(character, state) & 0xFFFF
	end
	local state = FNameDecodeNarrowStart(FNameEncodeHeader(length, 0x0))
	for step = 1, position do
		state = (state * 0xFFFFE0EC + 0xC487) & 0xFFFFFFFF
	end
	return FNameDecodeNarrow(character, state) & 0xFF
end

Decrypt["FField.NamePrivate"] = function(value, address)
	local v1 = Process.ReadU64(address + 8)
	local v2 = (Bits.Clmul(0x84BE1C4E46B115D1, value) ~ v1)
	return Bits.Rol64(((Bits.Clmul(0x712741E91F14C487, v2) ~ value) ~ 0xC49EA983598D2082), 32)
end

Decrypt["FFieldClass.Name"] = function(value, address)
	return Bits.Rol64((0x28F91061884A423F ~ value), 32)
end

Decrypt["FProperty.Offset_Internal"] = function(value, address)
	local v1 = (0xF84403D9 ~ value)
	return Bits.Bswap32(v1)
end

