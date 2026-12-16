local cachedReadsU16 = {}

local function CachedReadU16(address)
	if cachedReadsU16[address] == nil then
		cachedReadsU16[address] = Process.ReadU16(address)
	end
	return cachedReadsU16[address]
end

local function VirtualCallC334510_48ClassC334510(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x38EE4DDE0EB12D41, v3) ~ v4)
	local v7 = Process.ReadU32(0x7FFE0330)
	local v8 = ((v7 ~ 0x35EA4497) | ((v7 ~ 0xCA15BB68) << 32))
	return ((Bits.Clmul(0x60EB74B10D040949, v5) ~ v3) ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32))), (v5 ~ ((v8 & 0xFFFFFFFF) | (((v8 >> 32) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallC334510_48ClassC334560(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((v1 ~ 0x133F55D8) | ((v1 ~ 0xECC0AA27) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	return (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (0xEC96A3EC710B7B04 ~ v5)), (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (0x46BDE64EB7B088E7 ~ v6))
end

local function VirtualCallC334510_48ClassC3345B0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0xFD906E50445B22B1, v3) ~ v4)
	local v7 = (Bits.Clmul(0x6F82E88B0D040949, v5) ~ v3)
	return ((0x9A8D9FA3E297660A & v7) | ((~v7) & 0x6572605C1D6899F5)), ((0x9A8D9FA3E297660A & v5) | ((~v5) & 0x6572605C1D6899F5))
end

local function VirtualCallC334510_48ClassC334600(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((((v3 & 0xFFFFFFFF) << 2) & 0xFFFFFFFF) | ((((v3 >> 32) << 2) & 0xFFFFFFFF) << 32)) | (((v3 & 0xFFFFFFFF) >> 30) | (((v3 >> 32) >> 30) << 32)))
	local v6 = (((((v4 & 0xFFFFFFFF) << 2) & 0xFFFFFFFF) | ((((v4 >> 32) << 2) & 0xFFFFFFFF) << 32)) | (((v4 & 0xFFFFFFFF) >> 30) | (((v4 >> 32) >> 30) << 32)))
	local v7 = (((((v5 >> 32) | (v6 << 32)) & 0xFFFF) | ((((v5 >> 48) | (v6 << 16)) & 0xFFFF) << 16) | ((((v5 >> 16) | (v6 << 48)) & 0xFFFF) << 32) | ((v5 & 0xFFFF) << 48)) ~ 0xF0DB261E2100BEFA)
	local v8 = (v6 ~ 0x2100BEFA261EF0DB)
	return (((~v7) & 0x881D4F1B401388B4) | (0x77E2B0E4BFEC774B & v7)), (((~v8) & 0x881D4F1B401388B4) | (0x77E2B0E4BFEC774B & v8))
end

local function VirtualCallC334510_48ClassC334650(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = ((0xAB3E899B ~ v1) | ((v1 ~ 0x54C17664) << 32))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = ((v4 & 0xFF) | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v6 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v7 = (v5 ~ 0x9665A9F22AC14751)
	local v8 = (v6 ~ 0x6DAE6F34020A0C93)
	local v9 = (((((v7 & 0xFFFFFFFF) << 19) & 0xFFFFFFFF) | ((((v7 >> 32) << 19) & 0xFFFFFFFF) << 32)) | (((v7 & 0xFFFFFFFF) >> 13) | (((v7 >> 32) >> 13) << 32)))
	local v10 = (((((v8 & 0xFFFFFFFF) << 19) & 0xFFFFFFFF) | ((((v8 >> 32) << 19) & 0xFFFFFFFF) << 32)) | (((v8 & 0xFFFFFFFF) >> 13) | (((v8 >> 32) >> 13) << 32)))
	local v11 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v9 & 0xFFFFFFFF) + 0xD53EB8AF) & 0xFFFFFFFF) | ((((v9 >> 32) + 0x699A560E) & 0xFFFFFFFF) << 32)))
	local v12 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ ((((v10 & 0xFFFFFFFF) + 0xFDF5F36D) & 0xFFFFFFFF) | ((((v10 >> 32) + 0x925190CC) & 0xFFFFFFFF) << 32)))
	return v11, v12
end

local function VirtualCallC334510_48ClassC3346A0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((0xFFFFFFFFFFFFFFFF & ((Bits.Rol64((0xEB3869AC0A988551 + v2), 21) * 0x44628583F217AAF) + 0x776C65239D042856)) ~ v1)
	local v4 = (0xCD732C9985696632 ~ (((v2 ~ 0xEF13DC7AA25A4C29) ~ 0xEF13DC7AA25A4C29) ~ ((Bits.Rol64((0x14C7788B3F217AAE + v3), 43) * 0x44628583F217AAF) + 0x776C65239D042856)))
	local v5 = (0xCD732C9985696632 ~ v3)
	return v4, v5
end

local function VirtualCallC334510_48ClassC3346F0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0xEF8E1EE083E9BC3F)
	local v6 = (v4 ~ 0xC6D6E4225B328181)
	local v7 = (((((v5 & 0xFFFFFFFF) << 21) & 0xFFFFFFFF) | ((((v5 >> 32) << 21) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 11) | (((v5 >> 32) >> 11) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 21) & 0xFFFFFFFF) | ((((v6 >> 32) << 21) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 11) | (((v6 >> 32) >> 11) << 32)))
	return (0xF01E1B58A81454F1 ~ ((((v7 & 0xFFFFFFFF) + 0x7C1643C1) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x1071E120) & 0xFFFFFFFF) << 32))), (0xF01E1B58A81454F1 ~ ((((v8 & 0xFFFFFFFF) + 0xA4CD7E7F) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x39291BDE) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallC334510_48ClassC334740(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	return (0x12C90A17CABF43B0 ~ (0x9C36E29F86818A3C ~ v3)), (0x12C90A17CABF43B0 ~ (0xB5644F4B2011C495 ~ v4))
end

local function VirtualCallC334510_48ClassC334790(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x2D96C7D6E5590301, v3) ~ v4)
	local v7 = (Bits.Clmul(0x4D4904690D040949, v5) ~ v3)
	return ((((~v7) & 0x5890D04816EB5D64) | (0xA76F2FB7E914A29B & v7)) ~ 0x6DE3289EFB816F0B), ((((~v5) & 0x5890D04816EB5D64) | (0xA76F2FB7E914A29B & v5)) ~ 0x6DE3289EFB816F0B)
end

local function VirtualCallC334510_48ClassC3347E0(object, data)
	local v1 = Process.ReadU64(data)
	local v2 = (((Bits.Rol64((0xE6050EC80E08551 + v1), 41) * 0x44628583F217AAF) + 0x218201F9D042856) ~ Process.ReadU64(data + 8))
	return (0x581EE7951015212E ~ (((Bits.Rol64((0xF19FAB233F217AAE + v2), 23) * 0x44628583F217AAF) + 0x218201F9D042856) ~ v1)), (0x581EE7951015212E ~ v2)
end

local function VirtualCallC334510_48ClassC334830(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((v3 & 0x5994211259942112) | ((~v3) & 0xA66BDEEDA66BDEED)) ~ 0x6D393D11F9C55FB6)
	local v6 = (((v4 & 0x5994211259942112) | ((~v4) & 0xA66BDEEDA66BDEED)) ~ 0x4F077D3909C9870)
	local v7 = (((((v5 & 0xFFFFFFFF) << 9) & 0xFFFFFFFF) | ((((v5 >> 32) << 9) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 23) | (((v5 >> 32) >> 23) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 9) & 0xFFFFFFFF) | ((((v6 >> 32) << 9) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 23) | (((v6 >> 32) >> 23) << 32)))
	return (0x7AC9D65432C00FED ~ ((((v7 & 0xFFFFFFFF) + 0xA0517EA5) & 0xFFFFFFFF) | ((((v7 >> 32) + 0x34AD1C04) & 0xFFFFFFFF) << 32))), (0x7AC9D65432C00FED ~ ((((v8 & 0xFFFFFFFF) + 0xC908B963) & 0xFFFFFFFF) | ((((v8 >> 32) + 0x5D6456C2) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallC334510_48ClassC334880(object, data)
	local v1 = Process.ReadU64(data)
	local v2 = (((Bits.Rol64((0x9CFCC2D33BE48551 + v1), 43) * 0x44628583F217AAF) + 0x476DFD9D9D042856) ~ Process.ReadU64(data + 8))
	local v3 = (((Bits.Rol64((0x6303B3F73F217AAE + v2), 21) * 0x44628583F217AAF) + 0x476DFD9D9D042856) ~ v1)
	return (0xE13D424B357B1DEF ~ (((~v3) & 0x7C4987586011E343) | (0x83B678A79FEE1CBC & v3))), (0xE13D424B357B1DEF ~ (((~v2) & 0x7C4987586011E343) | (0x83B678A79FEE1CBC & v2)))
end

local function VirtualCallC334510_48ClassC3348D0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((v3 & 0x94F8997992371859) | ((~v3) & 0x6B0766866DC8E7A6)) ~ 0xABA3E25AC5D2A733)
	local v6 = (((v4 & 0x94F8997992371859) | ((~v4) & 0x6B0766866DC8E7A6)) ~ 0xABA3E25AC5D2A733)
	local v7 = ((v5 << 55) | (v5 >> 9))
	local v8 = ((v6 << 55) | (v6 >> 9))
	local v9 = ((((v7 >> 40) | (v8 << 24)) & 0xFF) | ((((v7 >> 24) | (v8 << 40)) & 0xFF) << 8) | ((((v7 >> 48) | (v8 << 16)) & 0xFF) << 16) | ((((v7 >> 32) | (v8 << 32)) & 0xFF) << 24) | ((v7 & 0xFF) << 32) | ((((v7 >> 56) | (v8 << 8)) & 0xFF) << 40) | ((((v7 >> 16) | (v8 << 48)) & 0xFF) << 48) | ((((v7 >> 8) | (v8 << 56)) & 0xFF) << 56))
	return (0x7DE26433B10ED087 ~ v9), (0x7DE26433B10ED087 ~ v9)
end

local function VirtualCallC334510_48ClassC334920(object, data)
	local v1 = Process.ReadU64(data)
	local v2 = (((Bits.Rol64((0x2D893C2376E88551 + v1), 45) * 0x44628583F217AAF) + 0x8CC3DB1B9D042856) ~ Process.ReadU64(data + 8))
	return (0xE2CAA2919AC0DC2A ~ (((Bits.Rol64((0xD277DA5B3F217AAE + v2), 19) * 0x44628583F217AAF) + 0x8CC3DB1B9D042856) ~ v1)), (0xE2CAA2919AC0DC2A ~ v2)
end

local function VirtualCallC334510_48ClassC334EC0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (((v3 & 0x68BF4B6EC1D269BC) | ((~v3) & 0x9740B4913E2D9643)) ~ 0x7FF02195D894FCC1)
	local v6 = (((v4 & 0x68BF4B6EC1D269BC) | ((~v4) & 0x9740B4913E2D9643)) ~ 0x7FF02195D894FCC1)
	local v7 = ((v5 << 27) | (v5 >> 37))
	local v8 = ((v6 << 27) | (v6 >> 37))
	local v9 = (0xA5F5953C13C27361 ~ ((((v7 >> 48) | (v8 << 16)) & 0xFFFF) | ((((v7 >> 32) | (v8 << 32)) & 0xFFFF) << 16) | ((v7 & 0xFFFF) << 32) | ((((v7 >> 16) | (v8 << 48)) & 0xFFFF) << 48)))
	local v10 = (0xA5F5953C13C27361 ~ v8)
	return v9, v10
end

local function VirtualCallC334510_48ClassC334F10(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0xED8865FE69508441, v3) ~ v4)
	return ((Bits.Clmul(0xBA61B3D10D040949, v5) ~ v3) ~ 0x757A5ABE2D709457), (v5 ~ 0x757A5ABE2D709457)
end

local function VirtualCallC334510_48ClassC334F60(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	return (0x9825497D501B8316 ~ (0xC4A5212B08CF9784 ~ v3)), (0x9825497D501B8316 ~ (0xA1E72FF0B3554887 ~ v4))
end

local function VirtualCallC334510_48ClassC334FB0(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (Bits.Clmul(0x963286709EFA79B1, v3) ~ v4)
	return ((Bits.Clmul(0xA6F9172B0D040949, v5) ~ v3) ~ 0xBAD0383C72C671D5), (v5 ~ 0xBAD0383C72C671D5)
end

local function VirtualCallC334510_48ClassC335000(object, data)
	local v1 = Process.ReadU32(0x7FFE0330)
	local v2 = (0x4834C6DEA02581C7 ~ ((v1 ~ 0x788BA07A) | ((v1 ~ 0x87745F85) << 32)))
	local v3 = Process.ReadU64(data + 8)
	local v4 = Process.ReadU64(data)
	local v5 = (v4 & 0xFF)
	local v6 = (v5 | (((v4 >> 8) & 0xFF) << 8) | (((v4 >> 16) & 0xFF) << 16) | (((v4 >> 24) & 0xFF) << 24) | (((v4 >> 32) & 0xFF) << 32) | (((v4 >> 40) & 0xFF) << 40) | (((v4 >> 48) & 0xFF) << 48) | ((v4 >> 56) << 56))
	local v7 = ((v3 & 0xFF) | (((v3 >> 8) & 0xFF) << 8) | (((v3 >> 16) & 0xFF) << 16) | (((v3 >> 24) & 0xFF) << 24) | (((v3 >> 32) & 0xFF) << 32) | (((v3 >> 40) & 0xFF) << 40) | (((v3 >> 48) & 0xFF) << 48) | ((v3 >> 56) << 56))
	local v8 = ((((v6 >> 8) | (v7 << 56)) & 0xFF) | ((((v6 >> 48) | (v7 << 16)) & 0xFF) << 8) | (v5 << 16) | ((((v6 >> 32) | (v7 << 32)) & 0xFF) << 24) | ((((v6 >> 56) | (v7 << 8)) & 0xFF) << 32) | ((((v6 >> 24) | (v7 << 40)) & 0xFF) << 40) | ((((v6 >> 16) | (v7 << 48)) & 0xFF) << 48) | ((((v6 >> 40) | (v7 << 24)) & 0xFF) << 56))
	local v9 = (((v2 & 0xFFFFFFFF) | (((v2 >> 32) & 0xFFFFFFFF) << 32)) ~ (((((v8 & 0xFFFFFFFF) << 17) & 0xFFFFFFFF) | ((((v8 >> 32) << 17) & 0xFFFFFFFF) << 32)) | (((v8 & 0xFFFFFFFF) >> 15) | (((v8 >> 32) >> 15) << 32))))
	return v9, v9
end

local function VirtualCallC334510_48ClassC335050(object, data)
	local v1 = Process.ReadU64(data + 8)
	local v2 = Process.ReadU64(data)
	local v3 = ((v2 & 0xFF) | (((v2 >> 8) & 0xFF) << 8) | (((v2 >> 16) & 0xFF) << 16) | (((v2 >> 24) & 0xFF) << 24) | (((v2 >> 32) & 0xFF) << 32) | (((v2 >> 40) & 0xFF) << 40) | (((v2 >> 48) & 0xFF) << 48) | ((v2 >> 56) << 56))
	local v4 = ((v1 & 0xFF) | (((v1 >> 8) & 0xFF) << 8) | (((v1 >> 16) & 0xFF) << 16) | (((v1 >> 24) & 0xFF) << 24) | (((v1 >> 32) & 0xFF) << 32) | (((v1 >> 40) & 0xFF) << 40) | (((v1 >> 48) & 0xFF) << 48) | ((v1 >> 56) << 56))
	local v5 = (v3 ~ 0x322DDB12C6897871)
	local v6 = (v4 ~ 0x976A0549DD23DB3)
	local v7 = (((((v5 & 0xFFFFFFFF) << 19) & 0xFFFFFFFF) | ((((v5 >> 32) << 19) & 0xFFFFFFFF) << 32)) | (((v5 & 0xFFFFFFFF) >> 13) | (((v5 >> 32) >> 13) << 32)))
	local v8 = (((((v6 & 0xFFFFFFFF) << 19) & 0xFFFFFFFF) | ((((v6 >> 32) << 19) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 13) | (((v6 >> 32) >> 13) << 32)))
	return (0x2615BAB81C4F53 ~ ((((v7 & 0xFFFFFFFF) + 0x3976878F) & 0xFFFFFFFF) | ((((v7 >> 32) + 0xCDD224EE) & 0xFFFFFFFF) << 32))), (0x2615BAB81C4F53 ~ ((((v8 & 0xFFFFFFFF) + 0x622DC24D) & 0xFFFFFFFF) | ((((v8 >> 32) + 0xF6895FAC) & 0xFFFFFFFF) << 32)))
end

local function VirtualCallC334510_48(object, data)
	local classAddress = Process.ReadU64(object) - Process.Base()
	if classAddress == 0xC334510 then
		return VirtualCallC334510_48ClassC334510(object, data)
	end
	if classAddress == 0xC334560 then
		return VirtualCallC334510_48ClassC334560(object, data)
	end
	if classAddress == 0xC3345B0 then
		return VirtualCallC334510_48ClassC3345B0(object, data)
	end
	if classAddress == 0xC334600 then
		return VirtualCallC334510_48ClassC334600(object, data)
	end
	if classAddress == 0xC334650 then
		return VirtualCallC334510_48ClassC334650(object, data)
	end
	if classAddress == 0xC3346A0 then
		return VirtualCallC334510_48ClassC3346A0(object, data)
	end
	if classAddress == 0xC3346F0 then
		return VirtualCallC334510_48ClassC3346F0(object, data)
	end
	if classAddress == 0xC334740 then
		return VirtualCallC334510_48ClassC334740(object, data)
	end
	if classAddress == 0xC334790 then
		return VirtualCallC334510_48ClassC334790(object, data)
	end
	if classAddress == 0xC3347E0 then
		return VirtualCallC334510_48ClassC3347E0(object, data)
	end
	if classAddress == 0xC334830 then
		return VirtualCallC334510_48ClassC334830(object, data)
	end
	if classAddress == 0xC334880 then
		return VirtualCallC334510_48ClassC334880(object, data)
	end
	if classAddress == 0xC3348D0 then
		return VirtualCallC334510_48ClassC3348D0(object, data)
	end
	if classAddress == 0xC334920 then
		return VirtualCallC334510_48ClassC334920(object, data)
	end
	if classAddress == 0xC334EC0 then
		return VirtualCallC334510_48ClassC334EC0(object, data)
	end
	if classAddress == 0xC334F10 then
		return VirtualCallC334510_48ClassC334F10(object, data)
	end
	if classAddress == 0xC334F60 then
		return VirtualCallC334510_48ClassC334F60(object, data)
	end
	if classAddress == 0xC334FB0 then
		return VirtualCallC334510_48ClassC334FB0(object, data)
	end
	if classAddress == 0xC335000 then
		return VirtualCallC334510_48ClassC335000(object, data)
	end
	if classAddress == 0xC335050 then
		return VirtualCallC334510_48ClassC335050(object, data)
	end
	error(string.format("the object at 0x%X has a class that wasn't found when this script was generated", object))
end


Decrypt["GObjects.Address"] = function()
	local v1 = VirtualCallC334510_48(Process.Base() + 0xF80A410, Process.Base() + 0xF80A440)
	local v2 = ((Bits.Rol64(((Bits.Rol64(v1, 35) * 0x100000001B3) + 0x55114278178C5173), 39) * 0x100000001B3) + 0x55114278178C5173)
	return (((0xFFFFFFFFFFFFFFFF & VirtualCallC334510_48(Process.Base() + 0xF80A450, Process.Base() + 0xF80A480)) ~ v2) + v1)
end

Decrypt["GObjects.Objects"] = function(value)
	local v1 = (0x6A70B3A200000000 ~ value)
	return Bits.Bswap64(v1)
end

local function GObjectsCount(value)
	local v1 = (0x4A959488 ~ value)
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
	local object = address - 0x60
	local v1 = (0x10 + object)
	local v2 = ((((v1 >> 32) & 0xFFFFFFFF) + ((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x3F7CF719) & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF)
	return (0xDD5591F5F36C6A1F ~ Process.ReadU64(((object + (((((v3 >> 16) ~ v3) & 3) << 5) & 0xFFFFFFFF)) + 0x20)))
end

Decrypt["UObject.OuterPrivate"] = function(_, address)
	local object = address - 0x80
	local v1 = (0x10 + object)
	local v2 = ((((v1 >> 32) & 0xFFFFFFFF) + ((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x3F7CF719) & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF)
	return ((0x2E2B16A75818AAF4 ~ Process.ReadU64(((v1 + (((((((v3 >> 16) ~ v3) + 1) & 0xFFFFFFFF) & 3) << 5) & 0xFFFFFFFF)) + 0x10))) ~ 0xF37E8752AB74C0EB)
end

Decrypt["UObject.NamePrivate"] = function(_, address)
	local object = address - 0x20
	local v1 = (0x10 + object)
	local v2 = ((((Bits.Rol32(((((Bits.Rol32((v1 & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF) + ((v1 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v3 = ((((Bits.Rol32(((((Bits.Rol32(((v2 + 0x3F7CF719) & 0xFFFFFFFF), 24) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF), 16) * 0x1000193) & 0xFFFFFFFF) + 0x3F7CF719) & 0xFFFFFFFF)
	return Bits.Rol64((0xF37E8752AB74C0EB ~ (0x2E2B16A75818AAF4 ~ Process.ReadU64(((object + ((((((v3 >> 16) ~ v3) & 3) ~ 2) << 5) & 0xFFFFFFFF)) + 0x20)))), 32)
end

Decrypt["GNames.EntryAddress"] = function(_, index)
	local v1 = (0x8E586CA9464EA642 ~ index)
	local v2 = ((((v1 & 0xFFFF) << 3) & 0xFFFF) | (((((v1 >> 16) & 0xFFFF) << 3) & 0xFFFF) << 16) | (((((v1 >> 32) & 0xFFFF) << 3) & 0xFFFF) << 32) | ((((v1 >> 48) << 3) & 0xFFFF) << 48))
	local v3 = (((0xA642 << 3) & 0xFFFF) | (((0x464E << 3) & 0xFFFF) << 16) | (((0x6CA9 << 3) & 0xFFFF) << 32) | (((0x8E58 << 3) & 0xFFFF) << 48))
	local v4 = (v2 | (((v1 & 0xFFFF) >> 13) | ((((v1 >> 16) & 0xFFFF) >> 13) << 16) | ((((v1 >> 32) & 0xFFFF) >> 13) << 32) | (((v1 >> 48) >> 13) << 48)))
	local v5 = (v3 | ((0xA642 >> 13) | ((0x464E >> 13) << 16) | ((0x6CA9 >> 13) << 32) | ((0x8E58 >> 13) << 48)))
	local v6 = (((v4 >> 32) | (v5 << 32)) & 0xFFFF)
	local v7 = (v4 & 0xFFFF)
	local v8 = (((v4 >> 48) | (v5 << 16)) & 0xFFFF)
	local v9 = (((v4 >> 16) | (v5 << 48)) & 0xFFFF)
	local v10 = (((v9 << 14) & 0xFFFF) | (((v8 << 14) & 0xFFFF) << 16) | (((v7 << 14) & 0xFFFF) << 32) | (((v6 << 14) & 0xFFFF) << 48))
	local v11 = ((((v5 & 0xFFFF) << 14) & 0xFFFF) | (((((v5 >> 16) & 0xFFFF) << 14) & 0xFFFF) << 16) | (((((v5 >> 32) & 0xFFFF) << 14) & 0xFFFF) << 32) | ((((v5 >> 48) << 14) & 0xFFFF) << 48))
	local v12 = (v10 | ((v9 >> 2) | ((v8 >> 2) << 16) | ((v7 >> 2) << 32) | ((v6 >> 2) << 48)))
	local v13 = (v11 | (((v5 & 0xFFFF) >> 2) | ((((v5 >> 16) & 0xFFFF) >> 2) << 16) | ((((v5 >> 32) & 0xFFFF) >> 2) << 32) | (((v5 >> 48) >> 2) << 48)))
	local v14 = ((((v12 & 0xFFFF) << 2) & 0xFFFF) | (((((v12 >> 16) & 0xFFFF) << 2) & 0xFFFF) << 16) | (((((v12 >> 32) & 0xFFFF) << 2) & 0xFFFF) << 32) | ((((v12 >> 48) << 2) & 0xFFFF) << 48))
	local v15 = ((((v13 & 0xFFFF) << 2) & 0xFFFF) | (((((v13 >> 16) & 0xFFFF) << 2) & 0xFFFF) << 16) | (((((v13 >> 32) & 0xFFFF) << 2) & 0xFFFF) << 32) | ((((v13 >> 48) << 2) & 0xFFFF) << 48))
	local v16 = (v14 | (((v12 & 0xFFFF) >> 14) | ((((v12 >> 16) & 0xFFFF) >> 14) << 16) | ((((v12 >> 32) & 0xFFFF) >> 14) << 32) | (((v12 >> 48) >> 14) << 48)))
	local v17 = (v15 | (((v13 & 0xFFFF) >> 14) | ((((v13 >> 16) & 0xFFFF) >> 14) << 16) | ((((v13 >> 32) & 0xFFFF) >> 14) << 32) | (((v13 >> 48) >> 14) << 48)))
	local v18 = (((v16 >> 48) | (v17 << 16)) & 0xFFFF)
	local v19 = (((v16 >> 32) | (v17 << 32)) & 0xFFFF)
	local v20 = (v16 & 0xFFFF)
	local v21 = (((v19 << 13) & 0xFFFF) | (((v20 << 13) & 0xFFFF) << 16) | (((v19 << 13) & 0xFFFF) << 32) | (((v18 << 13) & 0xFFFF) << 48))
	local v23 = ((v21 | ((v19 >> 3) | ((v20 >> 3) << 16) | ((v19 >> 3) << 32) | ((v18 >> 3) << 48))) ~ 0x8E586CA9464EA642)
	local v25 = (((v23 & 0xFFFF) | (((v23 >> 16) & 0xFFFF) << 16)) ~ 0x8E586CA9464EA642)
	local v26 = ((((v25 & 0xFFFF) << 3) & 0xFFFF) | (((((v25 >> 16) & 0xFFFF) << 3) & 0xFFFF) << 16) | (((((v25 >> 32) & 0xFFFF) << 3) & 0xFFFF) << 32) | ((((v25 >> 48) << 3) & 0xFFFF) << 48))
	local v27 = (v26 | (((v25 & 0xFFFF) >> 13) | ((((v25 >> 16) & 0xFFFF) >> 13) << 16) | ((((v25 >> 32) & 0xFFFF) >> 13) << 32) | (((v25 >> 48) >> 13) << 48)))
	local v28 = (((v27 >> 32) | (v5 << 32)) & 0xFFFF)
	local v29 = (v27 & 0xFFFF)
	local v30 = (((v27 >> 48) | (v5 << 16)) & 0xFFFF)
	local v31 = (((v27 >> 16) | (v5 << 48)) & 0xFFFF)
	local v32 = (((v31 << 14) & 0xFFFF) | (((v30 << 14) & 0xFFFF) << 16) | (((v29 << 14) & 0xFFFF) << 32) | (((v28 << 14) & 0xFFFF) << 48))
	local v33 = (v32 | ((v31 >> 2) | ((v30 >> 2) << 16) | ((v29 >> 2) << 32) | ((v28 >> 2) << 48)))
	local v34 = ((((v33 & 0xFFFF) << 2) & 0xFFFF) | (((((v33 >> 16) & 0xFFFF) << 2) & 0xFFFF) << 16) | (((((v33 >> 32) & 0xFFFF) << 2) & 0xFFFF) << 32) | ((((v33 >> 48) << 2) & 0xFFFF) << 48))
	local v35 = (v34 | (((v33 & 0xFFFF) >> 14) | ((((v33 >> 16) & 0xFFFF) >> 14) << 16) | ((((v33 >> 32) & 0xFFFF) >> 14) << 32) | (((v33 >> 48) >> 14) << 48)))
	local v36 = (((v35 >> 48) | (v17 << 16)) & 0xFFFF)
	local v37 = (((v35 >> 32) | (v17 << 32)) & 0xFFFF)
	local v38 = (v35 & 0xFFFF)
	local v39 = (((v37 << 13) & 0xFFFF) | (((v38 << 13) & 0xFFFF) << 16) | (((v37 << 13) & 0xFFFF) << 32) | (((v36 << 13) & 0xFFFF) << 48))
	local v40 = (Process.ReadU8(Process.Base() + 0xF53AD98) == 0)
	local v41 = ((v40 and 1 or 0) == 0)
	local v42 = (0xF1DC2E7 + ((v41 and (Process.Base() + 0x2E0CAA) or (Process.Base() + 0x2E0C97)) + 7))
	local v43 = (((0xDAD6048B49E36D0 ~ v42) | 1) * v42)
	local v44 = ((v39 | ((v37 >> 3) | ((v38 >> 3) << 16) | ((v37 >> 3) << 32) | ((v36 >> 3) << 48))) ~ ((0x2B4D9BEA + v43) & 0xFFFFFFFF))
	local v45 = (((v44 & 0xFFFFFFFF) >> 8) & 0xFFFF00)
	local v46 = ((v45 + (Process.Base() + 0xF53ADC0)) + 0x3050)
	local v47 = ((((Bits.Rol32(((((Bits.Rol32((v46 & 0xFFFFFFFF), 22) * 0x1000193) & 0xFFFFFFFF) + 0xD6708D46) & 0xFFFFFFFF), 19) * 0x1000193) & 0xFFFFFFFF) + ((v46 >> 32) & 0xFFFFFFFF)) & 0xFFFFFFFF)
	local v48 = (((((((((Bits.Rol32(((v47 + 0xD6708D46) & 0xFFFFFFFF), 22) * 0x1000193) & 0xFFFFFFFF) + 0xD6708D46) & 0xFFFFFFFF) >> 13) * 0x1000193) & 0xFFFFFFFF) + 0xD6708D46) & 0xFFFFFFFF)
	local v49 = ((v48 >> 16) ~ v48)
	local v50 = ((Process.Base() + 0xF53ADC0) + v45)
	local v51 = (((((((v49 + 1) & 0xFFFFFFFF) & 7) << 5) & 0xFFFFFFFF) + v50) + 0x3060)
	local v52 = Process.ReadU64(v51)
	local v53 = Process.ReadU64(v51 + 8)
	local v54 = (Bits.Clmul(0xA2AFD7D446AD5991, v52) ~ v53)
	local v56 = (0xAFABDE9DA2A7D554 + v43)
	local v57 = (((((v49 & 7) << 5) & 0xFFFFFFFF) + v50) + 0x3060)
	local v58 = Process.ReadU64(v57)
	local v59 = Process.ReadU64(v57 + 8)
	local v60 = (Bits.Clmul(0xA2AFD7D446AD5991, v58) ~ v59)
	local v62 = ((Bits.Clmul(0xCBA0BC9F0D040949, v60) ~ v58) ~ v56)
	local v63 = (((((Bits.Clmul(0xCBA0BC9F0D040949, v54) ~ v52) ~ v56) ~ 0xA35C49957EB76D21) ~ 0xA35C49957EB76D21) ~ ((Bits.Rol64(((Bits.Rol64(v62, 36) * 0x100000001B3) + 0x542162887EF4B986), 29) * 0x100000001B3) + 0x542162887EF4B986))
	local v64 = (((v63 + v62) + ((v44 & 0xFFFF) * 2)) ~ 0x2BBBDBD7)
	local v65 = (0x2437685B352E6FA9 ~ (0xF326AEF7352E6FA9 ~ (0xCA7D8700000000 ~ Bits.Bswap64(v64))))
	return Bits.Bswap64(v65)
end

local function FNameEncodedLength(header)
	local v1 = ((((header >> 5) & 0x1F) + (((header << 5) & 0xFFFFFFFF) & 0x3E0)) & 0xFFFFFFFF)
	return v1
end

Decrypt["FName.Header"] = function(header)
	local wide = (header & 0x8000) == 0x8000
	local length = FNameEncodedLength(header)
	if wide then
		length = length // 2
	end
	return (length << 6) | (wide and 1 or 0)
end

local function FNameDecodeNarrow(character, encodedLength)
	return (((CachedReadU16((((0xF13F1BB + ((Process.Base() + 0x2C809A) + 7)) + ((((0xD04 + encodedLength) & 0xFFFFFFFF) & 0x3F) * 2)) + 0x48)) >> 3) & 0xFF) ~ character)
end
local function FNameDecodeWide(character, encodedLength)
	return (CachedReadU16((((Process.Base() + 0xF40725C) + ((((0xD04 + (encodedLength >> 1)) & 0xFFFFFFFF) & 0x3F) * 2)) + 0x48)) ~ character)
end

Decrypt["FName.Character"] = function(character, position, length, wide)
	if wide then
		return FNameDecodeWide(character, length * 2 + position * 2) & 0xFFFF
	end
	return FNameDecodeNarrow(character, length + position) & 0xFF
end

Decrypt["FField.NamePrivate"] = function(value, address)
	local v1 = Process.ReadU64(address + 8)
	local v2 = (Bits.Clmul(0xB354053ABCA80361, value) ~ v1)
	return Bits.Rol64(((Bits.Clmul(0x463AB8D0D040949, v2) ~ value) ~ 0x1456D3E9CC4D0D82), 32)
end

Decrypt["FFieldClass.Name"] = function(value, address)
	local v1 = Process.ReadU64(address + 8)
	local v2 = ((((value & 0xFFFF) << 13) & 0xFFFF) | (((((value >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((value >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((value >> 48) << 13) & 0xFFFF) << 48))
	local v3 = ((((v1 & 0xFFFF) << 13) & 0xFFFF) | (((((v1 >> 16) & 0xFFFF) << 13) & 0xFFFF) << 16) | (((((v1 >> 32) & 0xFFFF) << 13) & 0xFFFF) << 32) | ((((v1 >> 48) << 13) & 0xFFFF) << 48))
	local v4 = (v2 | (((value & 0xFFFF) >> 3) | ((((value >> 16) & 0xFFFF) >> 3) << 16) | ((((value >> 32) & 0xFFFF) >> 3) << 32) | (((value >> 48) >> 3) << 48)))
	local v5 = (v3 | (((v1 & 0xFFFF) >> 3) | ((((v1 >> 16) & 0xFFFF) >> 3) << 16) | ((((v1 >> 32) & 0xFFFF) >> 3) << 32) | (((v1 >> 48) >> 3) << 48)))
	local v6 = ((((v4 >> 16) | (v5 << 48)) & 0xFFFF) | ((((v4 >> 48) | (v5 << 16)) & 0xFFFF) << 16) | ((v4 & 0xFFFF) << 32) | ((((v4 >> 32) | (v5 << 32)) & 0xFFFF) << 48))
	local v7 = ((((((v6 & 0xFFFFFFFF) << 10) & 0xFFFFFFFF) | ((((v6 >> 32) << 10) & 0xFFFFFFFF) << 32)) | (((v6 & 0xFFFFFFFF) >> 22) | (((v6 >> 32) >> 22) << 32))) ~ 0x38BE3FBBF0B47954)
	return Bits.Rol64(v7, 32)
end

Decrypt["FProperty.Offset_Internal"] = function(value, address)
	local v1 = (0xD36480DF ~ value)
	return Bits.Bswap32(v1)
end

