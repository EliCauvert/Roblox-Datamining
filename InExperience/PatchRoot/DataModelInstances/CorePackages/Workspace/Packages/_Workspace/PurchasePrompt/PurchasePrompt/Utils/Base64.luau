-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Module = {
	MakeEncoder = function(p1, p2, p3)
		local ByteValues = {}
		
		for i, Text in pairs({
			[0] = "A",
			"B",
			"C",
			"D",
			"E",
			"F",
			"G",
			"H",
			"I",
			"J",
			"K",
			"L",
			"M",
			"N",
			"O",
			"P",
			"Q",
			"R",
			"S",
			"T",
			"U",
			"V",
			"W",
			"X",
			"Y",
			"Z",
			"a",
			"b",
			"c",
			"d",
			"e",
			"f",
			"g",
			"h",
			"i",
			"j",
			"k",
			"l",
			"m",
			"n",
			"o",
			"p",
			"q",
			"r",
			"s",
			"t",
			"u",
			"v",
			"w",
			"x",
			"y",
			"z",
			"0",
			"1",
			"2",
			"3",
			"4",
			"5",
			"6",
			"7",
			"8",
			"9",
			p1 or "+",
			p2 or "/",
			p3 or "="
		}) do
			ByteValues[i] = Text:byte()
		end
		return ByteValues
	end
}
local Encoder = Module.MakeEncoder()
local CharFunction = string.char
local ConcatFunction = table.concat
local ExtractFunction = bit32.extract

function Module.Encode(Text: string, p4, p5)
	-- upvalues: Encoder (copy), ExtractFunction (copy), CharFunction (copy), ConcatFunction (copy)
	local p6 = p4 or Encoder
	local T = {}
	local Index = 1
	local CountText = #Text
	local CountTextRemainder = CountText % 3
	local T1 = {}
	
	for i = 1, CountText - CountTextRemainder, 3 do
		local ByteValue, ByteValue2, ByteValue3 = Text:byte(i, i + 2)
		local NewByteValue = ByteValue * 65536 + ByteValue2 * 256 + ByteValue3
		local Entry = nil
		
		if p5 then
			Entry = T1[NewByteValue]
			
			if not Entry then
				Entry = CharFunction(p6[ExtractFunction(NewByteValue, 18, 6)], p6[ExtractFunction(NewByteValue, 12, 6)], p6[ExtractFunction(NewByteValue, 6, 6)], p6[ExtractFunction(NewByteValue, 0, 6)])
				T1[NewByteValue] = Entry
			end
		else
			Entry = CharFunction(p6[ExtractFunction(NewByteValue, 18, 6)], p6[ExtractFunction(NewByteValue, 12, 6)], p6[ExtractFunction(NewByteValue, 6, 6)], p6[ExtractFunction(NewByteValue, 0, 6)])
		end
		T[Index] = Entry
		Index += 1
	end
	if CountTextRemainder == 2 then
		local ByteValue1, ByteValue2_1 = Text:byte(CountText - 1, CountText)
		local NewByteValue = ByteValue1 * 65536 + ByteValue2_1 * 256
		T[Index] = CharFunction(p6[ExtractFunction(NewByteValue, 18, 6)], p6[ExtractFunction(NewByteValue, 12, 6)], p6[ExtractFunction(NewByteValue, 6, 6)], p6[64])
	elseif CountTextRemainder == 1 then
		local ScaledByteValue = Text:byte(CountText) * 65536
		T[Index] = CharFunction(p6[ExtractFunction(ScaledByteValue, 18, 6)], p6[ExtractFunction(ScaledByteValue, 12, 6)], p6[64], p6[64])
	end
	return ConcatFunction(T)
end

return Module