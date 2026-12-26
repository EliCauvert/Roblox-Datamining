-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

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

function Module.MakeDecoder(p4, p5, p6)
	-- upvalues: Module (copy)
	local T = {}
	
	for i, Value in pairs(Module.MakeEncoder(p4, p5, p6)) do
		T[Value] = i
	end
	return T
end

local Encoder = Module.MakeEncoder()
local Decoder = Module.MakeDecoder()
local CharFunction = string.char
local ConcatFunction = table.concat
local ExtractFunction = bit32.extract

function Module.Encode(Text: string, p7, p8)
	-- upvalues: Encoder (copy), ExtractFunction (copy), CharFunction (copy), ConcatFunction (copy)
	local p9 = p7 or Encoder
	local T = {}
	local Index = 1
	local CountText = #Text
	local CountTextRemainder = CountText % 3
	local T1 = {}
	
	for i = 1, CountText - CountTextRemainder, 3 do
		local ByteValue, ByteValue2, ByteValue3 = Text:byte(i, i + 2)
		local NewByteValue = ByteValue * 65536 + ByteValue2 * 256 + ByteValue3
		local Entry = nil
		
		if p8 then
			Entry = T1[NewByteValue]
			
			if not Entry then
				Entry = CharFunction(p9[ExtractFunction(NewByteValue, 18, 6)], p9[ExtractFunction(NewByteValue, 12, 6)], p9[ExtractFunction(NewByteValue, 6, 6)], p9[ExtractFunction(NewByteValue, 0, 6)])
				T1[NewByteValue] = Entry
			end
		else
			Entry = CharFunction(p9[ExtractFunction(NewByteValue, 18, 6)], p9[ExtractFunction(NewByteValue, 12, 6)], p9[ExtractFunction(NewByteValue, 6, 6)], p9[ExtractFunction(NewByteValue, 0, 6)])
		end
		T[Index] = Entry
		Index += 1
	end
	if CountTextRemainder == 2 then
		local ByteValue1, ByteValue2_1 = Text:byte(CountText - 1, CountText)
		local NewByteValue = ByteValue1 * 65536 + ByteValue2_1 * 256
		T[Index] = CharFunction(p9[ExtractFunction(NewByteValue, 18, 6)], p9[ExtractFunction(NewByteValue, 12, 6)], p9[ExtractFunction(NewByteValue, 6, 6)], p9[64])
	elseif CountTextRemainder == 1 then
		local ScaledByteValue = Text:byte(CountText) * 65536
		T[Index] = CharFunction(p9[ExtractFunction(ScaledByteValue, 18, 6)], p9[ExtractFunction(ScaledByteValue, 12, 6)], p9[64], p9[64])
	end
	return ConcatFunction(T)
end

function Module.EncodeUrl(p10, p11)
	-- upvalues: Module (copy)
	return Module.ToUrlSafeBase64((Module.Encode(p10, nil, p11)))
end

function Module.Decode(Text: string, p10, p11)
	-- upvalues: Decoder (copy), CharFunction (copy), ExtractFunction (copy), ConcatFunction (copy)
	local p12 = p10 or Decoder
	local v1 = nil
	local v2 = nil
	
	for i, Value in pairs(p12) do
		if Value == 62 then
			v1 = i
		elseif Value == 63 then
			v2 = i
		end
	end
	local Replaced: string = Text:gsub(("[^%%w%%%s%%%s%%=]"):format(CharFunction(v1), (CharFunction(v2))), "")
	local T = {}
	local T1 = {}
	local Index = 1
	local CountReplaced = #Replaced
	local A: number = if Replaced:sub(-2) == "==" then 2 elseif Replaced:sub(-1) == "=" then 1 else 0
	local B = 1
	local CountReplacedDelta: number = if A > 0 then CountReplaced - 4 else CountReplaced
	for i = B, CountReplacedDelta, 4 do
		local ByteValue, ByteValue2, ByteValue3, ByteValue4 = Replaced:byte(i, i + 3)
		local Entry = nil
		
		if p11 then
			local NewByteValue = ByteValue * 16777216 + ByteValue2 * 65536 + ByteValue3 * 256 + ByteValue4
			Entry = T[NewByteValue]
			
			if not Entry then
				local NewEntry = p12[ByteValue] * 262144 + p12[ByteValue2] * 4096 + p12[ByteValue3] * 64 + p12[ByteValue4]
				Entry = CharFunction(ExtractFunction(NewEntry, 16, 8), ExtractFunction(NewEntry, 8, 8), (ExtractFunction(NewEntry, 0, 8)))
				T[NewByteValue] = Entry
			end
		else
			local NewEntry = p12[ByteValue] * 262144 + p12[ByteValue2] * 4096 + p12[ByteValue3] * 64 + p12[ByteValue4]
			Entry = CharFunction(ExtractFunction(NewEntry, 16, 8), ExtractFunction(NewEntry, 8, 8), (ExtractFunction(NewEntry, 0, 8)))
		end
		T1[Index] = Entry
		Index += 1
	end
	if A == 1 then
		local ByteValue1, ByteValue2_1, ByteValue3_1 = Replaced:byte(CountReplaced - 3, CountReplaced - 1)
		local NewEntry = p12[ByteValue1] * 262144 + p12[ByteValue2_1] * 4096 + p12[ByteValue3_1] * 64
		T1[Index] = CharFunction(ExtractFunction(NewEntry, 16, 8), (ExtractFunction(NewEntry, 8, 8)))
	elseif A == 2 then
		local ByteValue5, ByteValue2_2 = Replaced:byte(CountReplaced - 3, CountReplaced - 2)
		T1[Index] = CharFunction((ExtractFunction(p12[ByteValue5] * 262144 + p12[ByteValue2_2] * 4096, 16, 8)))
	end
	return ConcatFunction(T1)
end

function Module.DecodeUrl(p13, p14)
	-- upvalues: Module (copy)
	return Module.Decode(Module.FromUrlSafeBase64(p13), nil, p14)
end

function Module.ToUrlSafeBase64(Text: string): string
	return (string.gsub(string.gsub(string.gsub(Text, "+", "-"), "/", "_"), "=", ""))
end

function Module.FromUrlSafeBase64(Text: string): string
	local W = Text:gsub("[^%w%-_]", "")
	
	return (string.gsub(string.gsub(W .. string.rep("=", (4 - #W % 4) % 4), "_", "/"), "-", "+"))
end

return Module