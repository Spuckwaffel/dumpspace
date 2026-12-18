local cachedReadsU16 = {}

local function CachedReadU16(address)
	if cachedReadsU16[address] == nil then
		cachedReadsU16[address] = Process.ReadU16(address)
	end
	return cachedReadsU16[address]
end

local function VirtualCallBBB3568_20ClassBBC3450(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((v3 >> 16) | (v4 << 48)) & 0xFFFF) | ((((v3 >> 32) | (v4 << 32)) & 0xFFFF) << 16) | ((((v3 >> 48) | (v4 << 16)) & 0xFFFF) << 32) | ((v3 & 0xFFFF) << 48))
	local v6 = ((v5 << 51) | (v5 >> 13))
	local v7 = ((v4 << 51) | (v4 >> 13))
	local v8 = ((((v6 >> 8) | (v7 << 56)) & 0xFF) | ((((v6 >> 32) | (v7 << 32)) & 0xFF) << 8) | ((((v6 >> 48) | (v7 << 16)) & 0xFF) << 16) | ((((v6 >> 56) | (v7 << 8)) & 0xFF) << 24) | ((((v6 >> 40) | (v7 << 24)) & 0xFF) << 32) | ((((v6 >> 16) | (v7 << 48)) & 0xFF) << 40) | ((((v6 >> 24) | (v7 << 40)) & 0xFF) << 48) | ((v6 & 0xFF) << 56))
	local v9 = (v8 ~ 0x4F9AAE21EBA95BA4)
	local v10 = Process.ReadU32(0x7FFE0330)
	local v11 = ((v10 ~ 0x3248F2E0) | ((v10 ~ 0xCDB70D1F) << 32))
	local v12 = ((v11 & 0xFFFFFFFF) | (((v11 >> 32) & 0xFFFFFFFF) << 32))
	return (((0x5A2B1F94D422F9 & v9) | ((~v9) & 0xFFA5D4E06B2BDD06)) ~ (((~v12) & 0xFFA5D4E06B2BDD06) | (0x5A2B1F94D422F9 & v12))), (((0x5A2B1F94D422F9 & v9) | ((~v9) & 0xFFA5D4E06B2BDD06)) ~ (((~v12) & 0xFFA5D4E06B2BDD06) | (0x5A2B1F94D422F9 & v12)))
end

local function VirtualCallBBB3568_20ClassBBC3490(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = (0xE5C864C1A6B54C7F ~ ((v1 ~ 0xD7AFA426) | ((v1 ~ 0x28505BD9) << 32)))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = ((v5 << 39) | (v5 >> 25))
	local v8 = ((v6 << 39) | (v6 >> 25))
	local v9 = ((((v7 >> 16) | (v8 << 48)) & 0xFF) | ((((v7 >> 48) | (v8 << 16)) & 0xFF) << 8) | ((((v7 >> 24) | (v8 << 40)) & 0xFF) << 16) | ((((v7 >> 8) | (v8 << 56)) & 0xFF) << 24) | ((v7 & 0xFF) << 32) | ((((v7 >> 32) | (v8 << 32)) & 0xFF) << 40) | ((((v7 >> 56) | (v8 << 8)) & 0xFF) << 48) | ((((v7 >> 40) | (v8 << 24)) & 0xFF) << 56))
	return (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (v9 ~ 0x688856CEFBD310FC)), (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (v9 ~ 0x688856CEFBD310FC))
end

local function VirtualCallBBB3568_20ClassBBC34C0(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((v1 ~ 0x7D16556C) | ((v1 ~ 0x82E9AA93) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = (v5 ~ 0x32876D00DEF3FF3F)
	local v8 = (v6 ~ 0xD9AE4882861ADAC1)
	local v9 = (((((v7 & 0xFFFFFFFF) << 17) & 0xFFFFFFFF) | ((((v7 >> 32) << 17) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 15) | (((v7 >> 32) >> 15) << 32)))
	local v10 = (((((v8 & 0xFFFFFFFF) << 17) & 0xFFFFFFFF) | ((((v8 >> 32) << 17) & 0xFFFFFFFF) << 32)) | (((v8 & 0xFFFFFFFF) >> 15) | (((v8 >> 32) >> 15) << 32)))
	local v11 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v9 & 0xFFFFFFFF) + 0x210C00C1) & 0xFFFFFFFF) | ((((v9 >> 32) + 0xCD789300) & 0xFFFFFFFF) << 32)))
	local v12 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v10 & 0xFFFFFFFF) + 0x79E5253F) & 0xFFFFFFFF) | ((((v10 >> 32) + 0x2651B77E) & 0xFFFFFFFF) << 32)))
	return v11, v12
end

local function VirtualCallBBB3568_20ClassBBC34F0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((v3 >> 48) | (v4 << 16)) & 0xFFFF) | ((v3 & 0xFFFF) << 16) | ((((v3 >> 16) | (v4 << 48)) & 0xFFFF) << 32) | ((((v3 >> 32) | (v4 << 32)) & 0xFFFF) << 48))
	local v6 = (0xAF1D89A68FC9E7C8 ~ (((((v5 & 0xFFFFFFFF) << 25) & 0xFFFFFFFF) | ((((v5 >> 32) << 25) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 7) | (((v5 >> 32) >> 7) << 32))))
	local v7 = (0xAF1D89A68FC9E7C8 ~ (((((v4 & 0xFFFFFFFF) << 25) & 0xFFFFFFFF) | ((((v4 >> 32) << 25) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 7) | (((v4 >> 32) >> 7) << 32))))
	return v6, v7
end

local function VirtualCallBBB3568_20ClassBBC3520(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((v3 >> 48) | (v4 << 16)) & 0xFFFF) | ((((v3 >> 32) | (v4 << 32)) & 0xFFFF) << 16) | ((v3 & 0xFFFF) << 32) | ((((v3 >> 16) | (v4 << 48)) & 0xFFFF) << 48))
	local v6 = (((((v5 & 0xFFFFFFFF) + (v5 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v5 >> 32) + (v5 >> 32)) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 31) | (((v5 >> 32) >> 31) << 32)))
	local v7 = (((((v4 & 0xFFFFFFFF) + (v4 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v4 >> 32) + (v4 >> 32)) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 31) | (((v4 >> 32) >> 31) << 32)))
	local v8 = ((((v6 >> 32) | (v7 << 32)) & 0xFF) | ((((v6 >> 48) | (v7 << 16)) & 0xFF) << 8) | ((((v6 >> 56) | (v7 << 8)) & 0xFF) << 16) | ((((v6 >> 40) | (v7 << 24)) & 0xFF) << 24) | ((((v6 >> 16) | (v7 << 48)) & 0xFF) << 32) | ((((v6 >> 8) | (v7 << 56)) & 0xFF) << 40) | ((v6 & 0xFF) << 48) | ((((v6 >> 24) | (v7 << 40)) & 0xFF) << 56))
	return (0x7FAB16DC0AEC35DC ~ v8), (0x7FAB16DC0AEC35DC ~ v8)
end

local function VirtualCallBBB3568_20ClassBBC3550(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = (v2 & 0xFF)
	local v4 = (v3 | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v5 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v6 = ((((v4 >> 32) | (v5 << 32)) & 0xFF) | ((((v4 >> 24) | (v5 << 40)) & 0xFF) << 8) | ((((v4 >> 40) | (v5 << 24)) & 0xFF) << 16) | ((((v4 >> 48) | (v5 << 16)) & 0xFF) << 24) | ((((v4 >> 16) | (v5 << 48)) & 0xFF) << 32) | ((((v4 >> 56) | (v5 << 8)) & 0xFF) << 40) | (v3 << 48) | ((((v4 >> 8) | (v5 << 56)) & 0xFF) << 56))
	local v7 = ((v6 & 0xCF5362554DC81FE7) | ((~v6) & 0x30AC9DAAB237E018))
	local v8 = (0xE7B63145779E4728 ~ (((((v7 & 0xFFFFFFFF) << 29) & 0xFFFFFFFF) | ((((v7 >> 32) << 29) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 3) | (((v7 >> 32) >> 3) << 32))))
	return v8, v8
end

local function VirtualCallBBB3568_20ClassBBC3580(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xD8CBC2D885385517)
	local v6 = (v4 ~ 0x7FF29E5A2C5F3099)
	local v7 = (((((v5 & 0xFFFFFFFF) << 25) & 0xFFFFFFFF) | ((((v5 >> 32) << 25) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 7) | (((v5 >> 32) >> 7) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 25) & 0xFFFFFFFF) | ((((v6 >> 32) << 25) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 7) | (((v6 >> 32) >> 7) << 32)))
	local v9 = ((((v7 & 0xFFFFFFFF) + 0x7AC7AAE9) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x27343D28) & 0xFFFFFFFF) << 32))
	local v10 = ((((v8 & 0xFFFFFFFF) + 0xD3A0CF67) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x800D61A6) & 0xFFFFFFFF) << 32))
	return (((0xE0187DFFA4EDF570 & v9) | ((~v9) & 0x1FE782005B120A8F)) ~ 0xC71ADE9284018230), (((0xE0187DFFA4EDF570 & v10) | ((~v10) & 0x1FE782005B120A8F)) ~ 0xC71ADE9284018230)
end

local function VirtualCallBBB3568_20ClassBBC35B0(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((0xB817CBCA ~ v1) | ((v1 ~ 0x47E83435) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = (v4 & 0xFF)
	local v6 = (v5 | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v7 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v8 = ((((v6 >> 48) | (v7 << 16)) & 0xFF) | ((((v6 >> 40) | (v7 << 24)) & 0xFF) << 8) | ((((v6 >> 16) | (v7 << 48)) & 0xFF) << 16) | ((((v6 >> 24) | (v7 << 40)) & 0xFF) << 24) | ((((v6 >> 32) | (v7 << 32)) & 0xFF) << 32) | ((((v6 >> 8) | (v7 << 56)) & 0xFF) << 40) | (v5 << 48) | ((((v6 >> 56) | (v7 << 8)) & 0xFF) << 56))
	return (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (v8 ~ 0x5EA772D07F910744)), (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (v8 ~ 0x5EA772D07F910744))
end

local function VirtualCallBBB3568_20ClassBBC35E0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x5AF7F46CA1B7BA21, v3) ~ v4)
	local v7 = (Bits.Clmul(0xB7AE03300789897D, v5) ~ v3)
	return ((((~v7) & 0xCF6E294E4FDB90B) | (0xF3091D6B1B0246F4 & v7)) ~ 0x82D9189270BB9F38), ((((~v5) & 0xCF6E294E4FDB90B) | (0xF3091D6B1B0246F4 & v5)) ~ 0x82D9189270BB9F38)
end

local function VirtualCallBBB3568_20ClassBBC3610(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x64A224D6110EB715)
	local v6 = (v4 ~ 0xBC90058B8359297)
	local v7 = (((((v5 & 0xFFFFFFFF) << 11) & 0xFFFFFFFF) | ((((v5 >> 32) << 11) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 21) | (((v5 >> 32) >> 21) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 11) & 0xFFFFFFFF) | ((((v6 >> 32) << 11) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 21) | (((v6 >> 32) >> 21) << 32)))
	return (0xE8C948C0EEDF74ED ~ ((((v7 & 0xFFFFFFFF) + 0xEEF148EB) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x9B5DDB2A) & 0xFFFFFFFF) << 32))), (0xE8C948C0EEDF74ED ~ ((((v8 & 0xFFFFFFFF) + 0x47CA6D69) & 0xFFFFFFFF) | ((((v8 >> 32) + 0xF436FFA8) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3640(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xB54A4C9061B6DECF)
	local v6 = (v4 ~ 0x5C71281208DDBA51)
	local v7 = (((((v5 & 0xFFFFFFFF) + (v5 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v5 >> 32) + (v5 >> 32)) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 31) | (((v5 >> 32) >> 31) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) + (v6 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v6 >> 32) + (v6 >> 32)) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 31) | (((v6 >> 32) >> 31) << 32)))
	return (0x4362977A4978C3A7 ~ ((((v7 & 0xFFFFFFFF) + 0x9E492131) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x4AB5B370) & 0xFFFFFFFF) << 32))), (0x4362977A4978C3A7 ~ ((((v8 & 0xFFFFFFFF) + 0xF72245AF) & 0xFFFFFFFF) | ((((v8 >> 32) + 0xA38ED7EE) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3670(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x4858E36AF4C575A9)
	local v6 = (v4 ~ 0xEF7FBEEC9BEC512B)
	local v7 = (((((v5 & 0xFFFFFFFF) << 31) & 0xFFFFFFFF) | ((((v5 >> 32) << 31) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 1) | (((v5 >> 32) >> 1) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 31) & 0xFFFFFFFF) | ((((v6 >> 32) << 31) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 1) | (((v6 >> 32) >> 1) << 32)))
	local v9 = ((((v7 & 0xFFFFFFFF) + 0xB3A8A57) & 0xFFFFFFFF) | ((((v7 >> 32) + 0xB7A71C96) & 0xFFFFFFFF) << 32))
	local v10 = ((((v8 & 0xFFFFFFFF) + 0x6413AED5) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x10804114) & 0xFFFFFFFF) << 32))
	local v11 = Process.ReadU32(0x7FFE0330)
	local v12 = ((v11 ~ 0x4DB290E2) | ((v11 ~ 0xB24D6F1D) << 32))
	local v13 = ((v12 & 0xFFFFFFFF) | (((v12 >> 32) & 0xFFFFFFFF) << 32))
	return (((0x660885D59BFD1B09 & v9) | ((~v9) & 0x99F77A2A6402E4F6)) ~ (((~v13) & 0x99F77A2A6402E4F6) | (0x660885D59BFD1B09 & v13))), (((0x660885D59BFD1B09 & v10) | ((~v10) & 0x99F77A2A6402E4F6)) ~ (((~v13) & 0x99F77A2A6402E4F6) | (0x660885D59BFD1B09 & v13)))
end

local function VirtualCallBBB3568_20ClassBBC36A0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((v3 >> 32) | (v4 << 32)) & 0xFFFF)
	local v6 = (((v3 >> 48) | (v4 << 16)) & 0xFFFF)
	local v7 = (v3 & 0xFFFF)
	local v8 = (((v3 >> 16) | (v4 << 48)) & 0xFFFF)
	local v9 = (((v8 << 5) & 0xFFFF) | (((v7 << 5) & 0xFFFF) << 16) | (((v6 << 5) & 0xFFFF) << 32) | (((v5 << 5) & 0xFFFF) << 48))
	local v10 = ((((v4 & 0xFFFF) << 5) & 0xFFFF) | (((((v4 >> 16) & 0xFFFF) << 5) & 0xFFFF) << 16) | (((((v4 >> 32) & 0xFFFF) << 5) & 0xFFFF) << 32) | ((((v4 >> 48) << 5) & 0xFFFF) << 48))
	local v11 = (0x52DBEB89FCE2DFB0 ~ (v9 | ((v8 >> 11) | ((v7 >> 11) << 16) | ((v6 >> 11) << 32) | ((v5 >> 11) << 48))))
	local v12 = (0x52DBEB89FCE2DFB0 ~ (v10 | (((v4 & 0xFFFF) >> 11) | ((((v4 >> 16) & 0xFFFF) >> 11) << 16) | ((((v4 >> 32) & 0xFFFF) >> 11) << 32) | (((v4 >> 48) >> 11) << 48))))
	return v11, v12
end

local function VirtualCallBBB3568_20ClassBBC36D0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x9FF67A1273E255E1, v3) ~ v4)
	local v7 = Process.ReadU32(0x7FFE0330)
	local v8 = ((0x987FF36E ~ v7) | ((v7 ~ 0x67800C91) << 32))
	return ((Bits.Clmul(0xE711F2C80789897D, v5) ~ v3) ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32))), (v5 ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3700(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((v1 ~ 0x3DE6A4B4) | ((v1 ~ 0xC2195B4B) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = ((((v5 >> 48) | (v6 << 16)) & 0xFFFF) | ((((v5 >> 32) | (v6 << 32)) & 0xFFFF) << 16) | ((v5 & 0xFFFF) << 32) | ((((v5 >> 16) | (v6 << 48)) & 0xFFFF) << 48))
	local v8 = (((((v7 & 0xFFFFFFFF) << 3) & 0xFFFFFFFF) | ((((v7 >> 32) << 3) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 29) | (((v7 >> 32) >> 29) << 32)))
	local v9 = (((((v6 & 0xFFFFFFFF) << 3) & 0xFFFFFFFF) | ((((v6 >> 32) << 3) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 29) | (((v6 >> 32) >> 29) << 32)))
	local v10 = (((((v8 >> 32) | (v9 << 32)) & 0xFFFF) | ((v8 & 0xFFFF) << 16) | ((((v8 >> 48) | (v9 << 16)) & 0xFFFF) << 32) | ((((v8 >> 16) | (v9 << 48)) & 0xFFFF) << 48)) ~ 0x6DFCA6283612AF9D)
	local v11 = (v9 ~ 0xA628AF9D6DFC3612)
	return (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ v10), (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ v11)
end

local function VirtualCallBBB3568_20ClassBBC3730(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x178A5D22C3F6EF61)
	local v6 = (v4 ~ 0xBEB138A46B1DCAE3)
	local v7 = (((((v5 & 0xFFFFFFFF) << 7) & 0xFFFFFFFF) | ((((v5 >> 32) << 7) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 25) | (((v5 >> 32) >> 25) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 7) & 0xFFFFFFFF) | ((((v6 >> 32) << 7) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 25) | (((v6 >> 32) >> 25) << 32)))
	return (0x861211C0E774D49 ~ ((((v7 & 0xFFFFFFFF) + 0x3C09109F) & 0xFFFFFFFF) | ((((v7 >> 32) + 0xE875A2DE) & 0xFFFFFFFF) << 32))), (0x861211C0E774D49 ~ ((((v8 & 0xFFFFFFFF) + 0x94E2351D) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x414EC75C) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3760(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x4C2504FCF891973B)
	local v6 = (v4 ~ 0xF34BE07E9FB872BD)
	local v7 = (((((v5 & 0xFFFFFFFF) << 29) & 0xFFFFFFFF) | ((((v5 >> 32) << 29) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 3) | (((v5 >> 32) >> 3) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 29) & 0xFFFFFFFF) | ((((v6 >> 32) << 29) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 3) | (((v6 >> 32) >> 3) << 32)))
	return (0x62FA6FD669109C03 ~ ((((v7 & 0xFFFFFFFF) + 0x76E68C5) & 0xFFFFFFFF) | ((((v7 >> 32) + 0xB3DAFB04) & 0xFFFFFFFF) << 32))), (0x62FA6FD669109C03 ~ ((((v8 & 0xFFFFFFFF) + 0x60478D43) & 0xFFFFFFFF) | ((((v8 >> 32) + 0xCB41F82) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3790(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x923098A63E9D2AE5)
	local v6 = (v4 ~ 0x39577428E5C40667)
	local v7 = (((((v5 & 0xFFFFFFFF) << 27) & 0xFFFFFFFF) | ((((v5 >> 32) << 27) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 5) | (((v5 >> 32) >> 5) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 27) & 0xFFFFFFFF) | ((((v6 >> 32) << 27) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 5) | (((v6 >> 32) >> 5) << 32)))
	return (0xBD93BE90C3A9EABD ~ ((((v7 & 0xFFFFFFFF) + 0xC162D51B) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x6DCF675A) & 0xFFFFFFFF) << 32))), (0xBD93BE90C3A9EABD ~ ((((v8 & 0xFFFFFFFF) + 0x1A3BF999) & 0xFFFFFFFF) | ((((v8 >> 32) + 0xC6A88BD8) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC37C0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0xD408E0B0460CF1A1, v3) ~ v4)
	local v7 = Process.ReadU32(0x7FFE0330)
	local v8 = ((v7 ~ 0xD38169CC) | ((v7 ~ 0x2C7E9633) << 32))
	return ((Bits.Clmul(0x1680E4600789897D, v5) ~ v3) ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32))), (v5 ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC37F0(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((v1 ~ 0x78E81B12) | ((v1 ~ 0x8717E4ED) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = (v5 & 0xFFFF)
	local v8 = (((v5 >> 16) | (v6 << 48)) & 0xFFFF)
	local v9 = (((v5 >> 32) | (v6 << 32)) & 0xFFFF)
	local v10 = (((v5 >> 48) | (v6 << 16)) & 0xFFFF)
	local v11 = (((v10 << 13) & 0xFFFF) | (((v9 << 13) & 0xFFFF) << 16) | (((v8 << 13) & 0xFFFF) << 32) | (((v7 << 13) & 0xFFFF) << 48))
	local v12 = ((((v6 & 0xFFFF) << 13) & 0xFFFF) | (((((v6 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v6 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v6 >> 48) << 13) & 0xFFFF) << 48))
	local v13 = (v11 | ((v10 >> 3) | ((v9 >> 3) << 16) | ((v8 >> 3) << 32) | ((v7 >> 3) << 48)))
	local v14 = (v12 | (((v6 & 0xFFFF) >> 3) | ((((v6 >> 16) & 0xFFFF) >> 3) << 16) | ((((v6 >> 32) & 0xFFFF) >> 3) << 32) | (((v6 >> 48) >> 3) << 48)))
	local v15 = ((((v13 >> 24) | (v14 << 40)) & 0xFF) | ((v13 & 0xFF) << 8) | ((((v13 >> 48) | (v14 << 16)) & 0xFF) << 16) | ((((v13 >> 32) | (v14 << 32)) & 0xFF) << 24) | ((((v13 >> 16) | (v14 << 48)) & 0xFF) << 32) | ((((v13 >> 56) | (v14 << 8)) & 0xFF) << 40) | ((((v13 >> 40) | (v14 << 24)) & 0xFF) << 48) | ((((v13 >> 8) | (v14 << 56)) & 0xFF) << 56))
	return (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ v15), (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ v15)
end

local function VirtualCallBBB3568_20ClassBBC3820(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x19C7452400846321, v3) ~ v4)
	local v7 = (Bits.Clmul(0x23E044D00789897D, v5) ~ v3)
	return ((((~v7) & 0xA6F13A1FAD344517) | (0x590EC5E052CBBAE8 & v7)) ~ 0x6BAE90A17E4193FC), ((((~v5) & 0xA6F13A1FAD344517) | (0x590EC5E052CBBAE8 & v5)) ~ 0x6BAE90A17E4193FC)
end

local function VirtualCallBBB3568_20ClassBBC3850(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((((v3 & 0xFFFFFFFF) << 23) & 0xFFFFFFFF) | ((((v3 >> 32) << 23) & 0xFFFFFFFF) << 32)) | (((v3 & 0xFFFFFFFF) >> 9) | (((v3 >> 32) >> 9) << 32)))
	local v6 = (((((v4 & 0xFFFFFFFF) << 23) & 0xFFFFFFFF) | ((((v4 >> 32) << 23) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 9) | (((v4 >> 32) >> 9) << 32)))
	local v7 = ((((v5 >> 32) | (v6 << 32)) & 0xFF) | ((((v5 >> 48) | (v6 << 16)) & 0xFF) << 8) | ((v5 & 0xFF) << 16) | ((((v5 >> 8) | (v6 << 56)) & 0xFF) << 24) | ((((v5 >> 56) | (v6 << 8)) & 0xFF) << 32) | ((((v5 >> 16) | (v6 << 48)) & 0xFF) << 40) | ((((v5 >> 24) | (v6 << 40)) & 0xFF) << 48) | ((((v5 >> 40) | (v6 << 24)) & 0xFF) << 56))
	local v8 = (((((v7 & 0xFFFFFFFF) << 13) & 0xFFFFFFFF) | ((((v7 >> 32) << 13) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 19) | (((v7 >> 32) >> 19) << 32)))
	return (((0x612DE39DFBCEAEC8 & v8) | ((~v8) & 0x9ED21C6204315137)) ~ 0xB92AE51A2A3E7492), (((0x612DE39DFBCEAEC8 & v8) | ((~v8) & 0x9ED21C6204315137)) ~ 0xB92AE51A2A3E7492)
end

local function VirtualCallBBB3568_20ClassBBC3880(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x6E95A798BAFBD4A1, v3) ~ v4)
	return ((Bits.Clmul(0x3043A7400789897D, v5) ~ v3) ~ 0x8292483288A8745F), (v5 ~ 0x8292483288A8745F)
end

local function VirtualCallBBB3568_20ClassBBC38B0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xDD3FCCF289AC5F31)
	local v6 = (v4 ~ 0x8466A87430D33AB3)
	local v7 = (((((v5 & 0xFFFFFFFF) << 23) & 0xFFFFFFFF) | ((((v5 >> 32) << 23) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 9) | (((v5 >> 32) >> 9) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 23) & 0xFFFFFFFF) | ((((v6 >> 32) << 23) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 9) | (((v6 >> 32) >> 9) << 32)))
	return (0xDD2B96ECE341C319 ~ ((((v7 & 0xFFFFFFFF) + 0x7653A0CF) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x22C0330E) & 0xFFFFFFFF) << 32))), (0xDD2B96ECE341C319 ~ ((((v8 & 0xFFFFFFFF) + 0xCF2CC54D) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x7B99578C) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC38E0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((((v3 & 0xFFFFFFFF) << 15) & 0xFFFFFFFF) | ((((v3 >> 32) << 15) & 0xFFFFFFFF) << 32)) | (((v3 & 0xFFFFFFFF) >> 17) | (((v3 >> 32) >> 17) << 32)))
	local v6 = (((((v4 & 0xFFFFFFFF) << 15) & 0xFFFFFFFF) | ((((v4 >> 32) << 15) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 17) | (((v4 >> 32) >> 17) << 32)))
	local v7 = ((((v5 >> 40) | (v6 << 24)) & 0xFF) | ((((v5 >> 16) | (v6 << 48)) & 0xFF) << 8) | ((((v5 >> 56) | (v6 << 8)) & 0xFF) << 16) | ((((v5 >> 48) | (v6 << 16)) & 0xFF) << 24) | ((((v5 >> 8) | (v6 << 56)) & 0xFF) << 32) | ((v5 & 0xFF) << 40) | ((((v5 >> 32) | (v6 << 32)) & 0xFF) << 48) | ((((v5 >> 24) | (v6 << 40)) & 0xFF) << 56))
	local v8 = ((((v7 & 0xFFFF) << 4) & 0xFFFF) | (((((v7 >> 16) & 0xFFFF) << 4) & 0xFFFF) << 16) | (((((v7 >> 32) & 0xFFFF) << 4) & 0xFFFF) << 32) | ((((v7 >> 48) << 4) & 0xFFFF) << 48))
	local v9 = (v8 | (((v7 & 0xFFFF) >> 12) | ((((v7 >> 16) & 0xFFFF) >> 12) << 16) | ((((v7 >> 32) & 0xFFFF) >> 12) << 32) | (((v7 >> 48) >> 12) << 48)))
	return (((0xA7182EEA2CB214AB & v9) | ((~v9) & 0x58E7D115D34DEB54)) ~ 0x6F2334B3EE96FA87), (((0xA7182EEA2CB214AB & v9) | ((~v9) & 0x58E7D115D34DEB54)) ~ 0x6F2334B3EE96FA87)
end

local function VirtualCallBBB3568_20ClassBBC3910(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x5ED9CBCAD2AEFEE1, v3) ~ v4)
	return ((Bits.Clmul(0x535336680789897D, v5) ~ v3) ~ 0x925E34609874608D), (v5 ~ 0x925E34609874608D)
end

local function VirtualCallBBB3568_20ClassBBC3940(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xEBB513F09821A62F)
	local v6 = (v4 ~ 0x92DBEF723F4881B1)
	local v7 = (((((v5 & 0xFFFFFFFF) + (v5 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v5 >> 32) + (v5 >> 32)) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 31) | (((v5 >> 32) >> 31) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) + (v6 & 0xFFFFFFFF)) & 0xFFFFFFFF) | ((((v6 >> 32) + (v6 >> 32)) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 31) | (((v6 >> 32) >> 31) << 32)))
	return (0xECF78319F30DAF47 ~ ((((v7 & 0xFFFFFFFF) + 0x67DE59D1) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x144AEC10) & 0xFFFFFFFF) << 32))), (0xECF78319F30DAF47 ~ ((((v8 & 0xFFFFFFFF) + 0xC0B77E4F) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x6D24108E) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3970(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((0xA41DA542 ~ v1) | ((v1 ~ 0x5BE25ABD) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = (v4 & 0xFF)
	local v6 = (v5 | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v7 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v8 = ((((v6 >> 40) | (v7 << 24)) & 0xFF) | ((((v6 >> 24) | (v7 << 40)) & 0xFF) << 8) | ((((v6 >> 32) | (v7 << 32)) & 0xFF) << 16) | ((((v6 >> 56) | (v7 << 8)) & 0xFF) << 24) | ((((v6 >> 8) | (v7 << 56)) & 0xFF) << 32) | ((((v6 >> 48) | (v7 << 16)) & 0xFF) << 40) | (v5 << 48) | ((((v6 >> 16) | (v7 << 48)) & 0xFF) << 56))
	local v9 = ((v8 << 38) | (v8 >> 26))
	local v10 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v9 >> 48) | (v9 << 16)) & 0xFFFF) | ((((v9 >> 32) | (v9 << 32)) & 0xFFFF) << 16) | ((v9 & 0xFFFF) << 32) | ((((v9 >> 16) | (v9 << 48)) & 0xFFFF) << 48)))
	local v11 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ v9)
	return v10, v11
end

local function VirtualCallBBB3568_20ClassBBC39A0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((((v3 & 0xFFFFFFFF) << 18) & 0xFFFFFFFF) | ((((v3 >> 32) << 18) & 0xFFFFFFFF) << 32)) | (((v3 & 0xFFFFFFFF) >> 14) | (((v3 >> 32) >> 14) << 32))) ~ 0xD1D6291A3DDD45A6)
	local v6 = ((((((v4 & 0xFFFFFFFF) << 18) & 0xFFFFFFFF) | ((((v4 >> 32) << 18) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 14) | (((v4 >> 32) >> 14) << 32))) ~ 0xD1D6291A3DDD45A6)
	return (0xA22A208EA8404CBB ~ ((v5 << 14) | (v5 >> 50))), (0xA22A208EA8404CBB ~ ((v6 << 14) | (v6 >> 50)))
end

local function VirtualCallBBB3568_20ClassBBC39D0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xD40AEF868D5D661B)
	local v6 = (v4 ~ 0xD40AEF868D5D661B)
	local v7 = ((v5 << 34) | (v5 >> 30))
	local v8 = ((v6 << 34) | (v6 >> 30))
	local v9 = ((((v7 >> 8) | (v8 << 56)) & 0xFF) | ((((v7 >> 40) | (v8 << 24)) & 0xFF) << 8) | ((v7 & 0xFF) << 16) | ((((v7 >> 32) | (v8 << 32)) & 0xFF) << 24) | ((((v7 >> 56) | (v8 << 8)) & 0xFF) << 32) | ((((v7 >> 16) | (v8 << 48)) & 0xFF) << 40) | ((((v7 >> 24) | (v8 << 40)) & 0xFF) << 48) | ((((v7 >> 48) | (v8 << 16)) & 0xFF) << 56))
	return (0x574CF331955F82B7 ~ v9), (0x574CF331955F82B7 ~ v9)
end

local function VirtualCallBBB3568_20ClassBBC3A00(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x93D83068A4D99AA1, v3) ~ v4)
	return ((Bits.Clmul(0x82C239000789897D, v5) ~ v3) ~ 0x575CBE025D72EA2F), (v5 ~ 0x575CBE025D72EA2F)
end

local function VirtualCallBBB3568_20ClassBBC3A30(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((v3 & 0xC4ADCE7D18413C3E) | ((~v3) & 0x3B523182E7BEC3C1))
	local v6 = ((v4 & 0x1D86F2FB711A60BC) | ((~v4) & 0xE2790D048EE59F43))
	local v7 = (((((v5 & 0xFFFFFFFF) << 7) & 0xFFFFFFFF) | ((((v5 >> 32) << 7) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 25) | (((v5 >> 32) >> 25) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 7) & 0xFFFFFFFF) | ((((v6 >> 32) << 7) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 25) | (((v6 >> 32) >> 25) << 32)))
	return (0xB1F60CBCB80C38E9 ~ ((((v7 & 0xFFFFFFFF) + 0x18413C3F) & 0xFFFFFFFF) | ((((v7 >> 32) + 0xC4ADCE7E) & 0xFFFFFFFF) << 32))), (0xB1F60CBCB80C38E9 ~ ((((v8 & 0xFFFFFFFF) + 0x711A60BD) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x1D86F2FC) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20ClassBBC3A60(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((v3 & 0xFFFF) << 13) & 0xFFFF) | (((((v3 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v3 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v3 >> 48) << 13) & 0xFFFF) << 48))
	local v6 = ((((v4 & 0xFFFF) << 13) & 0xFFFF) | (((((v4 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v4 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v4 >> 48) << 13) & 0xFFFF) << 48))
	local v7 = (v5 | (((v3 & 0xFFFF) >> 3) | ((((v3 >> 16) & 0xFFFF) >> 3) << 16) | ((((v3 >> 32) & 0xFFFF) >> 3) << 32) | (((v3 >> 48) >> 3) << 48)))
	local v8 = (v6 | (((v4 & 0xFFFF) >> 3) | ((((v4 >> 16) & 0xFFFF) >> 3) << 16) | ((((v4 >> 32) & 0xFFFF) >> 3) << 32) | (((v4 >> 48) >> 3) << 48)))
	local v9 = (0x7ED4A18FBCECCD50 ~ ((((v7 >> 16) | (v8 << 48)) & 0xFFFF) | ((((v7 >> 48) | (v8 << 16)) & 0xFFFF) << 16) | ((v7 & 0xFFFF) << 32) | ((((v7 >> 32) | (v8 << 32)) & 0xFFFF) << 48)))
	local v10 = (0x7ED4A18FBCECCD50 ~ v8)
	return v9, v10
end

local function VirtualCallBBB3568_20ClassBBC3A90(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = (v2 & 0xFF)
	local v4 = (v3 | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v5 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v6 = ((((v4 >> 40) | (v5 << 24)) & 0xFF) | ((((v4 >> 48) | (v5 << 16)) & 0xFF) << 8) | ((((v4 >> 8) | (v5 << 56)) & 0xFF) << 16) | ((((v4 >> 32) | (v5 << 32)) & 0xFF) << 24) | ((((v4 >> 24) | (v5 << 40)) & 0xFF) << 32) | ((((v4 >> 56) | (v5 << 8)) & 0xFF) << 40) | ((((v4 >> 16) | (v5 << 48)) & 0xFF) << 48) | (v3 << 56))
	local v7 = ((((v4 >> 16) | (v5 << 48)) & 0xFF) | (v3 << 8) | ((((v4 >> 24) | (v5 << 40)) & 0xFF) << 16) | ((((v4 >> 56) | (v5 << 8)) & 0xFF) << 24) | ((((v4 >> 8) | (v5 << 56)) & 0xFF) << 32) | ((((v4 >> 32) | (v5 << 32)) & 0xFF) << 40) | ((((v4 >> 40) | (v5 << 24)) & 0xFF) << 48) | ((((v4 >> 48) | (v5 << 16)) & 0xFF) << 56))
	local v8 = (v6 ~ 0xD58B9970DD2BBAF)
	local v9 = (v7 ~ 0xBBAF0DD2B9970D58)
	local v10 = ((((v8 & 0xFFFF) << 13) & 0xFFFF) | (((((v8 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v8 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v8 >> 48) << 13) & 0xFFFF) << 48))
	local v11 = ((((v9 & 0xFFFF) << 13) & 0xFFFF) | (((((v9 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v9 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v9 >> 48) << 13) & 0xFFFF) << 48))
	return (0x6728AA306D3ED65D ~ (v10 | (((v8 & 0xFFFF) >> 3) | ((((v8 >> 16) & 0xFFFF) >> 3) << 16) | ((((v8 >> 32) & 0xFFFF) >> 3) << 32) | (((v8 >> 48) >> 3) << 48)))), (0x6728AA306D3ED65D ~ (v11 | (((v9 & 0xFFFF) >> 3) | ((((v9 >> 16) & 0xFFFF) >> 3) << 16) | ((((v9 >> 32) & 0xFFFF) >> 3) << 32) | (((v9 >> 48) >> 3) << 48))))
end

local function VirtualCallBBB3568_20ClassBBC3AC0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = ((((v3 >> 16) | (v4 << 48)) & 0xFFFF) | ((v3 & 0xFFFF) << 16) | ((((v3 >> 48) | (v4 << 16)) & 0xFFFF) << 32) | ((((v3 >> 32) | (v4 << 32)) & 0xFFFF) << 48))
	local v6 = (((((v5 & 0xFFFFFFFF) << 27) & 0xFFFFFFFF) | ((((v5 >> 32) << 27) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 5) | (((v5 >> 32) >> 5) << 32)))
	local v7 = (((((v4 & 0xFFFFFFFF) << 27) & 0xFFFFFFFF) | ((((v4 >> 32) << 27) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 5) | (((v4 >> 32) >> 5) << 32)))
	local v8 = ((((v6 >> 16) | (v7 << 48)) & 0xFFFF) | ((((v6 >> 32) | (v7 << 32)) & 0xFFFF) << 16) | ((((v6 >> 48) | (v7 << 16)) & 0xFFFF) << 32) | ((v6 & 0xFFFF) << 48))
	return (((0xAE754836FEF527BD & v8) | ((~v8) & 0x518AB7C9010AD842)) ~ 0x67F352300DF38A28), (((0xAE754836FEF527BD & v7) | ((~v7) & 0x518AB7C9010AD842)) ~ 0x67F352300DF38A28)
end

local function VirtualCallBBB3568_20ClassBBC3AF0(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((0xCF532F72 ~ v1) | ((v1 ~ 0x30ACD08D) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = (v5 ~ 0x7ED48C5A2B411E99)
	local v8 = (v6 ~ 0x25FB67DCD267FA1B)
	local v9 = (((((v7 & 0xFFFFFFFF) << 15) & 0xFFFFFFFF) | ((((v7 >> 32) << 15) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 17) | (((v7 >> 32) >> 17) << 32)))
	local v10 = (((((v8 & 0xFFFFFFFF) << 15) & 0xFFFFFFFF) | ((((v8 >> 32) << 15) & 0xFFFFFFFF) << 32)) | (((v8 & 0xFFFFFFFF) >> 17) | (((v8 >> 32) >> 17) << 32)))
	local v11 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v9 & 0xFFFFFFFF) + 0xD4BEE167) & 0xFFFFFFFF) | ((((v9 >> 32) + 0x812B73A6) & 0xFFFFFFFF) << 32)))
	local v12 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v10 & 0xFFFFFFFF) + 0x2D9805E5) & 0xFFFFFFFF) | ((((v10 >> 32) + 0xDA049824) & 0xFFFFFFFF) << 32)))
	return v11, v12
end

local function VirtualCallBBB3568_20ClassBBC3B20(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x733069C4D43FEF21, v3) ~ v4)
	local v7 = Process.ReadU32(0x7FFE0330)
	local v8 = ((v7 ~ 0x74B9E0B8) | ((v7 ~ 0x8B461F47) << 32))
	return ((Bits.Clmul(0xB8E55B500789897D, v5) ~ v3) ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32))), (v5 ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallBBB3568_20(object, data)
	local classAddress = Process.ReadU64(object) - Process.Base()
	if classAddress == 0xBBC3450 then
		return VirtualCallBBB3568_20ClassBBC3450(object, data)
	end
	if classAddress == 0xBBC3490 then
		return VirtualCallBBB3568_20ClassBBC3490(object, data)
	end
	if classAddress == 0xBBC34C0 then
		return VirtualCallBBB3568_20ClassBBC34C0(object, data)
	end
	if classAddress == 0xBBC34F0 then
		return VirtualCallBBB3568_20ClassBBC34F0(object, data)
	end
	if classAddress == 0xBBC3520 then
		return VirtualCallBBB3568_20ClassBBC3520(object, data)
	end
	if classAddress == 0xBBC3550 then
		return VirtualCallBBB3568_20ClassBBC3550(object, data)
	end
	if classAddress == 0xBBC3580 then
		return VirtualCallBBB3568_20ClassBBC3580(object, data)
	end
	if classAddress == 0xBBC35B0 then
		return VirtualCallBBB3568_20ClassBBC35B0(object, data)
	end
	if classAddress == 0xBBC35E0 then
		return VirtualCallBBB3568_20ClassBBC35E0(object, data)
	end
	if classAddress == 0xBBC3610 then
		return VirtualCallBBB3568_20ClassBBC3610(object, data)
	end
	if classAddress == 0xBBC3640 then
		return VirtualCallBBB3568_20ClassBBC3640(object, data)
	end
	if classAddress == 0xBBC3670 then
		return VirtualCallBBB3568_20ClassBBC3670(object, data)
	end
	if classAddress == 0xBBC36A0 then
		return VirtualCallBBB3568_20ClassBBC36A0(object, data)
	end
	if classAddress == 0xBBC36D0 then
		return VirtualCallBBB3568_20ClassBBC36D0(object, data)
	end
	if classAddress == 0xBBC3700 then
		return VirtualCallBBB3568_20ClassBBC3700(object, data)
	end
	if classAddress == 0xBBC3730 then
		return VirtualCallBBB3568_20ClassBBC3730(object, data)
	end
	if classAddress == 0xBBC3760 then
		return VirtualCallBBB3568_20ClassBBC3760(object, data)
	end
	if classAddress == 0xBBC3790 then
		return VirtualCallBBB3568_20ClassBBC3790(object, data)
	end
	if classAddress == 0xBBC37C0 then
		return VirtualCallBBB3568_20ClassBBC37C0(object, data)
	end
	if classAddress == 0xBBC37F0 then
		return VirtualCallBBB3568_20ClassBBC37F0(object, data)
	end
	if classAddress == 0xBBC3820 then
		return VirtualCallBBB3568_20ClassBBC3820(object, data)
	end
	if classAddress == 0xBBC3850 then
		return VirtualCallBBB3568_20ClassBBC3850(object, data)
	end
	if classAddress == 0xBBC3880 then
		return VirtualCallBBB3568_20ClassBBC3880(object, data)
	end
	if classAddress == 0xBBC38B0 then
		return VirtualCallBBB3568_20ClassBBC38B0(object, data)
	end
	if classAddress == 0xBBC38E0 then
		return VirtualCallBBB3568_20ClassBBC38E0(object, data)
	end
	if classAddress == 0xBBC3910 then
		return VirtualCallBBB3568_20ClassBBC3910(object, data)
	end
	if classAddress == 0xBBC3940 then
		return VirtualCallBBB3568_20ClassBBC3940(object, data)
	end
	if classAddress == 0xBBC3970 then
		return VirtualCallBBB3568_20ClassBBC3970(object, data)
	end
	if classAddress == 0xBBC39A0 then
		return VirtualCallBBB3568_20ClassBBC39A0(object, data)
	end
	if classAddress == 0xBBC39D0 then
		return VirtualCallBBB3568_20ClassBBC39D0(object, data)
	end
	if classAddress == 0xBBC3A00 then
		return VirtualCallBBB3568_20ClassBBC3A00(object, data)
	end
	if classAddress == 0xBBC3A30 then
		return VirtualCallBBB3568_20ClassBBC3A30(object, data)
	end
	if classAddress == 0xBBC3A60 then
		return VirtualCallBBB3568_20ClassBBC3A60(object, data)
	end
	if classAddress == 0xBBC3A90 then
		return VirtualCallBBB3568_20ClassBBC3A90(object, data)
	end
	if classAddress == 0xBBC3AC0 then
		return VirtualCallBBB3568_20ClassBBC3AC0(object, data)
	end
	if classAddress == 0xBBC3AF0 then
		return VirtualCallBBB3568_20ClassBBC3AF0(object, data)
	end
	if classAddress == 0xBBC3B20 then
		return VirtualCallBBB3568_20ClassBBC3B20(object, data)
	end
	error(string.format("the object at 0x%X has a class that wasn't found when this script was generated", object))
end


Decrypt["GObjects.Address"] = function()
	local v1 = VirtualCallBBB3568_20(Process.Base() + 0xEF262A0, Process.Base() + 0xEF262D0)
	local v2 = (((Bits.Rol64(((Bits.Rol64(v1, 44) * 0x100000001B3) + 0x66B147190D7F39F2), 39) * 0x100000001B3) + 0x66B147190D7F39F2) ~ VirtualCallBBB3568_20(Process.Base() + 0xEF262E0, Process.Base() + 0xEF26310))
	return (v2 + v1)
end

Decrypt["GObjects.Objects"] = function(value)
	local v1 = (0x7C36826C00000000 ~ value)
	return Bits.Bswap64(v1)
end

local function GObjectsCount(value)
	local v1 = (0xA433F62E ~ value)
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
	local v2 = ((((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF), 22) * 0x1000193) & 0xFFFFFFFF) + ((v1 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = (((((((Bits.Rol32(((v2 + 0xD9F99D8C) & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF) >> 10) * 0x1000193) & 0xFFFFFFFF)
	local v4 = (((((((((0x19D8C + v3) & 0xFFFFFFFF) >> 16) ~ v3) & 3) << 5) & 0xFFFFFFFF) + object) + 0x20)
	local v5 = Process.ReadU64(v4)
	local v6 = (Bits.Rol64(((((Bits.Rol64((0x59CD93B4245A331F + v5), 7) * 0x4ECAA5FFC2DCCE1) + 0x454B93C4CC177A68) ~ Process.ReadU64((v4 + 8))) + 0xA632E6DCFC2DCCE0), 57) * 0x4ECAA5FFC2DCCE1)
	return ((0xA662E352AC790F7F ~ v5) ~ (v6 + 0x454B93C4CC177A68))
end

Decrypt["UObject.OuterPrivate"] = function(_, address)
	local object = address - 0x60
	local v1 = (0x10 + object)
	local v2 = ((((v1 >> 32) & 0xFFFFFFFF) + ((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF), 22) * 0x1000193) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = (((((((Bits.Rol32(((v2 + 0xD9F99D8C) & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF) >> 10) * 0x1000193) & 0xFFFFFFFF)
	local v4 = (((((((((0x19D8C + v3) & 0xFFFFFFFF) >> 16) ~ v3) + 1) & 0xFFFFFFFF) & 3) << 5) & 0xFFFFFFFF)
	local v5 = Process.ReadU64(((v1 + v4) + 0x10))
	local v6 = Bits.Rol64(((((Bits.Rol64((v5 + 0x59CD93B4245A331F), 7) * 0x4ECAA5FFC2DCCE1) + 0x454B93C4CC177A68) ~ Process.ReadU64(((v1 + v4) + 0x18))) + 0xA632E6DCFC2DCCE0), 57)
	return ((((v6 * 0x4ECAA5FFC2DCCE1) + 0x454B93C4CC177A68) ~ v5) ~ 0xA662E352AC790F7F)
end

Decrypt["UObject.NamePrivate"] = function(_, address)
	local object = address - 0x80
	local v1 = (0x10 + object)
	local v2 = ((((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF), 22) * 0x1000193) & 0xFFFFFFFF) + ((v1 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = (((((((Bits.Rol32(((v2 + 0xD9F99D8C) & 0xFFFFFFFF), 23) * 0x1000193) & 0xFFFFFFFF) + 0xD9F99D8C) & 0xFFFFFFFF) >> 10) * 0x1000193) & 0xFFFFFFFF)
	local v4 = ((((((0xFFFFFFFF & (((0x19D8C + v3) & 0xFFFFFFFF) >> 16)) ~ v3) & 3) ~ 2) << 5) & 0xFFFFFFFF)
	local v5 = Process.ReadU64(((object + v4) + 0x20))
	local v6 = Bits.Rol64((0xA632E6DCFC2DCCE0 + (((Bits.Rol64((0x59CD93B4245A331F + v5), 7) * 0x4ECAA5FFC2DCCE1) + 0x454B93C4CC177A68) ~ Process.ReadU64(((object + v4) + 0x28)))), 57)
	return Bits.Rol64(((0xA662E352AC790F7F ~ v5) ~ ((v6 * 0x4ECAA5FFC2DCCE1) + 0x454B93C4CC177A68)), 32)
end

Decrypt["GNames.EntryAddress"] = function(_, index)
	local v1 = (0xBB340E09C14A3A36 ~ index)
	local v4 = (((v1 >> 32) + 0x77E036DA) & 0xFFFFFFFF)
	local v5 = (((v1 & 0xFFFFFFFF) + 0x244CC919) & 0xFFFFFFFF)
	local v6 = ((((v5 << 17) & 0xFFFFFFFF) | (((v4 << 17) & 0xFFFFFFFF) << 32)) | ((v5 >> 15) | ((v4 >> 15) << 32)))
	local v8 = (((Bits.Rol32((0x244CC919 ~ (((0x881FC925DBB336E6 & v6) | ((~v6) & 0x77E036DA244CC919)) & 0xFFFFFFFF)), 15) + 0xDBB336E7) & 0xFFFFFFFF) ~ 0xBB340E09C14A3A36)
	local v9 = (((v8 & 0xFFFF) | (((v8 >> 16) & 0xFFFF) << 16)) ~ 0xBB340E09C14A3A36)
	local v10 = (((v9 >> 32) + 0x77E036DA) & 0xFFFFFFFF)
	local v11 = (((v9 & 0xFFFFFFFF) + 0x244CC919) & 0xFFFFFFFF)
	local v12 = Bits.Rol32((((((((v11 << 17) & 0xFFFFFFFF) | (((v10 << 17) & 0xFFFFFFFF) << 32)) | ((v11 >> 15) | ((v10 >> 15) << 32))) ~ 0x77E036DA244CC919) & 0xFFFFFFFF) ~ 0x244CC919), 15)
	local v13 = (0xC14A3A36 ~ ((v12 + 0xDBB336E7) & 0xFFFFFFFF))
	local v14 = ((v13 >> 8) & 0xFFFF00)
	local v15 = ((v14 + (Process.Base() + 0xEC56EC0)) + 0x6590)
	local v16 = ((((Bits.Rol32(((((Bits.Rol32((v15 & 0xFFFFFFFF), 17) * 0x1000193) & 0xFFFFFFFF) + 0xAFBE9413) & 0xFFFFFFFF), 28) * 0x1000193) & 0xFFFFFFFF) + ((v15 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v17 = (((((((((Bits.Rol32(((v16 + 0xAFBE9413) & 0xFFFFFFFF), 17) * 0x1000193) & 0xFFFFFFFF) + 0xAFBE9413) & 0xFFFFFFFF) >> 4) * 0x1000193) & 0xFFFFFFFF) + 0xAFBE9413) & 0xFFFFFFFF)
	local v18 = ((v17 >> 16) ~ v17)
	local v19 = (v14 + (Process.Base() + 0xEC56EC0))
	local v20 = (((((((v18 + 1) & 0xFFFFFFFF) & 7) << 5) & 0xFFFFFFFF) + v19) + 0x65A0)
	local v21 = Process.ReadU64(v20)
	local v22 = Process.ReadU64(v20 + 8)
	local v23 = ((((v21 >> 48) | (v22 << 16)) & 0xFF) | ((((v21 >> 8) | (v22 << 56)) & 0xFF) << 8) | ((((v21 >> 24) | (v22 << 40)) & 0xFF) << 16) | ((((v21 >> 56) | (v22 << 8)) & 0xFF) << 24) | ((((v21 >> 40) | (v22 << 24)) & 0xFF) << 32) | ((v21 & 0xFF) << 40) | ((((v21 >> 32) | (v22 << 32)) & 0xFF) << 48) | ((((v21 >> 16) | (v22 << 48)) & 0xFF) << 56))
	local v25 = (((((v18 & 7) << 5) & 0xFFFFFFFF) + v19) + 0x65A0)
	local v26 = Process.ReadU64(v25)
	local v27 = Process.ReadU64(v25 + 8)
	local v28 = ((((v26 >> 48) | (v27 << 16)) & 0xFF) | ((((v26 >> 8) | (v27 << 56)) & 0xFF) << 8) | ((((v26 >> 24) | (v27 << 40)) & 0xFF) << 16) | ((((v26 >> 56) | (v27 << 8)) & 0xFF) << 24) | ((((v26 >> 40) | (v27 << 24)) & 0xFF) << 32) | ((v26 & 0xFF) << 40) | ((((v26 >> 32) | (v27 << 32)) & 0xFF) << 48) | ((((v26 >> 16) | (v27 << 48)) & 0xFF) << 56))
	local v30 = ((v28 ~ 0xB961C395BF77EFC2) ~ 0x291AED004FAE1FAC)
	local v31 = (((v23 ~ 0xB961C395BF77EFC2) ~ 0x291AED004FAE1FAC) ~ ((Bits.Rol64(((Bits.Rol64(v30, 30) * 0x100000001B3) + 0x4CB3815578550433), 37) * 0x100000001B3) + 0x4CB3815578550433))
	local v32 = (((v31 + v30) + ((v13 & 0xFFFF) * 2)) ~ 0x484646CC)
	local v33 = (0xCC46E5C500000000 ~ (0xA38D00000000 ~ Bits.Bswap64(v32)))
	return Bits.Bswap64(v33)
end

local function FNameEncodedLength(header)
	local v1 = ((((header >> 8) & 3) + (((header * 4) & 0xFFFFFFFF) & 0x3FC)) & 0xFFFFFFFF)
	return v1
end

Decrypt["FName.Header"] = function(header)
	local wide = (header & 0x400) == 0x400
	local length = FNameEncodedLength(header)
	if wide then
		length = length // 2
	end
	return (length << 6) | (wide and 1 or 0)
end

local function FNameDecodeNarrow(character, encodedLength)
	return (((CachedReadU16((((Process.Base() + 0xEB3D25C) + ((((0x789 + encodedLength) & 0xFFFFFFFF) & 0x3F) * 2)) + 0x88)) >> 3) & 0xFF) ~ character)
end
local function FNameDecodeWide(character, encodedLength)
	return (CachedReadU16((((Process.Base() + 0xEB3D25C) + ((((0x789 + (encodedLength >> 1)) & 0xFFFFFFFF) & 0x3F) * 2)) + 0x88)) ~ character)
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	if wide then
		return FNameDecodeWide(character, length * 2 + position * 2) & 0xFFFF
	end
	return FNameDecodeNarrow(character, length + position) & 0xFF
end

Decrypt["FField.NamePrivate"] = function(value, address)
	local v1 = Process.ReadU64(address + 8)
	local v2 = ((((value >> 32) | (v1 << 32)) & 0xFF) | ((((value >> 16) | (v1 << 48)) & 0xFF) << 8) | ((((value >> 56) | (v1 << 8)) & 0xFF) << 16) | ((((value >> 40) | (v1 << 24)) & 0xFF) << 24) | ((((value >> 8) | (v1 << 56)) & 0xFF) << 32) | ((((value >> 24) | (v1 << 40)) & 0xFF) << 40) | ((value & 0xFF) << 48) | ((((value >> 48) | (v1 << 16)) & 0xFF) << 56))
	return Bits.Rol64((0xE0BB22215A56C658 ~ (v2 ~ 0xD33C0D1D710F80E3)), 32)
end

Decrypt["FFieldClass.Name"] = function(value, address)
	local v1 = (value ~ 0xED21A4B6998E36F5)
	local v2 = (((((v1 & 0xFFFFFFFF) << 11) & 0xFFFFFFFF) | ((((v1 >> 32) << 11) & 0xFFFFFFFF) << 32)) | (((v1 & 0xFFFFFFFF) >> 21) | (((v1 >> 32) >> 21) << 32)))
	return Bits.Rol64((0x3F736E4D45899A7A ~ ((((v2 & 0xFFFFFFFF) + 0x6671C90B) & 0xFFFFFFFF) | ((((v2 >> 32) + 0x12DE5B4A) & 0xFFFFFFFF) << 32))), 32)
end

Decrypt["FProperty.Offset_Internal"] = function(value, address)
	return Bits.Bswap32(value ~ 0xC6389C1E)
end

