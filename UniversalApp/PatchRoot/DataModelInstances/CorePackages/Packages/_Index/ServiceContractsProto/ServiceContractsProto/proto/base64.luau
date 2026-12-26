-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

--!native

local ByteValues = {}
local T = {}

for i = 1, 64 do
	local IDelta = i - 1
	local ByteValue = string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", i)
	ByteValues[IDelta] = ByteValue
	T[ByteValue] = IDelta
end
T[61] = 0

local function buildStringFromCodes(p1): string
	local List = {}
	
	for i = 1, #p1, 4096 do
		table.insert(List, (string.char(unpack(p1, i, (math.min(i + 4096 - 1, #p1))))))
	end
	return table.concat(List, "")
end

return {
	encode = function(Text: string)
		-- upvalues: ByteValues (copy), buildStringFromCodes (copy)
		local CountText = #Text
		local ScaledCeiledCountText = math.ceil(CountText / 3) * 4
		local CountTextRemainder = CountText % 3
		
		if CountTextRemainder == 0 then
			Text ..= "\0"
		end
		local Buffer = table.create(ScaledCeiledCountText, 0)
		local A = 0
		local ScaledCeiledCountTextRatio = ScaledCeiledCountText / 4
		local B: number = if CountTextRemainder == 0 then 1 else 2
		for i = A, ScaledCeiledCountTextRatio - B do
			local NewI = i * 4 + 1
			local Shifted = bit32.rshift(string.unpack(">J", Text, i * 3 + 1), 8)
			Buffer[NewI] = ByteValues[bit32.rshift(Shifted, 18)]
			Buffer[NewI + 1] = ByteValues[bit32.band(bit32.rshift(Shifted, 12), 63)]
			Buffer[NewI + 2] = ByteValues[bit32.band(bit32.rshift(Shifted, 6), 63)]
			Buffer[NewI + 3] = ByteValues[bit32.band(Shifted, 63)]
		end
		if CountTextRemainder == 1 then
			local ByteValue = string.byte(Text, CountText)
			Buffer[ScaledCeiledCountText - 3] = ByteValues[bit32.rshift(ByteValue, 2)]
			Buffer[ScaledCeiledCountText - 2] = ByteValues[bit32.band(bit32.lshift(ByteValue, 4), 63)]
			Buffer[ScaledCeiledCountText - 1] = 61
			Buffer[ScaledCeiledCountText] = 61
		elseif CountTextRemainder == 2 then
			local Unpacked: number = string.unpack(">H", Text, CountText - 1)
			Buffer[ScaledCeiledCountText - 3] = ByteValues[bit32.rshift(Unpacked, 10)]
			Buffer[ScaledCeiledCountText - 2] = ByteValues[bit32.band(bit32.rshift(Unpacked, 4), 63)]
			Buffer[ScaledCeiledCountText - 1] = ByteValues[bit32.band(bit32.lshift(Unpacked, 2), 63)]
			Buffer[ScaledCeiledCountText] = 61
		end
		return buildStringFromCodes(Buffer)
	end,
	decode = function(Text: string)
		-- upvalues: T (copy), buildStringFromCodes (copy)
		local CountText = #Text
		local ScaledCeiledCountText = math.ceil(CountText / 4) * 3
		local A: number = if string.byte(Text, CountText - 1) == 61 then 2 elseif string.byte(Text, CountText) == 61 then 1 else 0
		local Buffer = table.create(ScaledCeiledCountText - A, 0)
		
		for i = 0, ScaledCeiledCountText / 3 - 1 do
			local Index = i * 4 + 1
			local NewI = i * 3 + 1
			local ByteValue, ByteValue2, ByteValue3, ByteValue4 = string.byte(Text, Index, Index + 3)
			local Bits = bit32.bor(bit32.lshift(T[ByteValue], 18), bit32.lshift(T[ByteValue2], 12), bit32.lshift(T[ByteValue3], 6), T[ByteValue4])
			Buffer[NewI] = bit32.rshift(Bits, 16)
			Buffer[NewI + 1] = bit32.band(bit32.rshift(Bits, 8), 255)
			Buffer[NewI + 2] = bit32.band(Bits, 255)
		end
		if A >= 1 then
			Buffer[ScaledCeiledCountText] = nil
			
			if A >= 2 then
				Buffer[ScaledCeiledCountText - 1] = nil
			end
		end
		return buildStringFromCodes(Buffer)
	end
}