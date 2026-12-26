-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local function imul32(Value: number, Value1: number): number
	local Shifted = bit32.rshift(Value, 16)
	local Bits = bit32.band(Value, 65535)
	local Shifted1 = bit32.rshift(Value1, 16)
	local Bits1 = bit32.band(Value1, 65535)
	local ScaledBits = Bits * Bits1
	local Value2 = Shifted * Bits1 + Bits * Shifted1
	local _ = Shifted * Shifted1 + bit32.rshift(Value2, 16)
	
	return (bit32.band(ScaledBits + bit32.lshift(bit32.band(Value2, 65535), 16), 4294967295))
end

return {
	textEncode = function(Text: string)
		local ByteValues = {}
		
		for i = 1, #Text do
			table.insert(ByteValues, (string.byte(Text, i)))
		end
		return ByteValues
	end,
	hashStringWithFnv1a32 = function(Text: string): string
		local ByteValues = {}
		
		for i = 1, #Text do
			table.insert(ByteValues, (string.byte(Text, i)))
		end
		local Value = 2166136261
		
		for _, ByteValue in ipairs(ByteValues) do
			local Bits = bit32.bxor(Value, ByteValue)
			local Shifted = bit32.rshift(Bits, 16)
			local Bits1 = bit32.band(Bits, 65535)
			local ScaledBits = Bits1 * 403
			local Value1 = Shifted * 403 + Bits1 * 256
			local _ = Shifted * 256 + bit32.rshift(Value1, 16)
			Value = bit32.band(ScaledBits + bit32.lshift(bit32.band(Value1, 65535), 16), 4294967295)
		end
		return (string.format("%08x", Value))
	end
}