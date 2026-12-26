-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local _ = require(script:FindFirstAncestor("BuildExperience").Chat.chatTypes)
local Patterns = { "‘", "’" }
local Patterns1 = {
	"。", "、", "，", "！", "？", "：", "；", "「", "」", "『", "』",
	"（", "）", "…", "・", "“", "”", "„", "‚", "«", "»"
}
local Patterns2 = {
	"–", "—", "¿", "¡", "،", "؛", "؟", "۔", "।", "॥", ";", "·",
	"։"
}
local Map = {
	[376] = 255,
	[902] = 940,
	[904] = 941,
	[905] = 942,
	[906] = 943,
	[908] = 972,
	[910] = 973,
	[911] = 974
}
local List = {
	{ 256, 303 },
	{ 306, 311 },
	{ 330, 375 },
	{ 1120, 1153 },
	{ 1162, 1215 },
	{ 1232, 1327 },
	{ 7840, 7929 }
}
local List1 = { { 313, 328 }, { 377, 382 }, { 1217, 1230 } }
local List2 = {
	{ 65, 90, 32 },
	{ 192, 214, 32 },
	{ 216, 222, 32 },
	{ 913, 929, 32 },
	{ 931, 937, 32 },
	{ 1024, 1039, 80 },
	{ 1040, 1071, 32 }
}

local function lowerCodepoint(p1: number)
	-- upvalues: Map (copy), List2 (copy), List (copy), List1 (copy)
	local Entry = Map[p1]
	
	if Entry ~= nil then
		return Entry
	end
	for _, Value in List2 do
		if Value[1] <= p1 and p1 <= Value[2] then
			return p1 + Value[3]
		end
	end
	for _, Value in List do
		if Value[1] <= p1 and p1 <= Value[2] then
			return if p1 % 2 == 0 then p1 + 1 else p1
		end
	end
	for _, Value1 in List1 do
		if Value1[1] <= p1 and p1 <= Value1[2] then
			return if p1 % 2 == 1 then p1 + 1 else p1
		end
	end
	return p1
end

local function lower(Text: string)
	-- upvalues: lowerCodepoint (copy)
	local Lowered = string.lower(Text)
	local Success, Result = pcall(function(): string
		-- upvalues: Lowered (copy), lowerCodepoint (upval)
		local List = {}
		
		for _, Value in utf8.codes(Lowered) do
			table.insert(List, utf8.char((lowerCodepoint(Value))))
		end
		return table.concat(List)
	end)
	
	return if Success then Result else Lowered
end

local function normalize(Text: string): string
	-- upvalues: lowerCodepoint (copy), Patterns (copy), Patterns1 (copy), Patterns2 (copy)
	local Lowered = string.lower(Text)
	local Success, Result = pcall(function(): string
		-- upvalues: Lowered (copy), lowerCodepoint (upval)
		local List = {}
		
		for _, Value in utf8.codes(Lowered) do
			table.insert(List, utf8.char((lowerCodepoint(Value))))
		end
		return table.concat(List)
	end)
	local Text1 = if Success then Result else Lowered
	
	for _, Pattern in Patterns do
		Text1 = string.gsub(Text1, Pattern, "'")
	end
	local Replaced = string.gsub(Text1, "[%p]", function(Match): string
		return if Match == "'" then "" else " "
	end)
	
	for _, Value in Patterns1 do
		Replaced = string.gsub(Replaced, Value, "")
	end
	for _, Value1 in Patterns2 do
		Replaced = string.gsub(Replaced, Value1, " ")
	end
	return (string.gsub(string.gsub(Replaced, "%s+", " "), "^ ?(.-) ?$", "%1"))
end

return function(p2, List)
	-- upvalues: normalize (copy)
	local NormalizeResult = normalize(p2)
	
	if NormalizeResult == "" then
		return nil
	end
	for _, Value in List do
		if normalize(Value.value) == NormalizeResult then
			return Value
		end
	end
	return nil
end