-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Map = {
	["&"] = "&amp;",
	["<"] = "&lt;",
	[">"] = "&gt;",
	["\""] = "&quot;",
	["'"] = "&apos;"
}

local function escape(Text: string): string --[[ Line: 17 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Map (copy)
	return (string.gsub(Text, "[&<>\"']", Map))
end

local function findMatchStart(Text: string, Pattern): number
	local FoundAt: number? = string.find(Text, Pattern, 1, true)
	local FoundAt1: number? = FoundAt
	while FoundAt1 ~= nil do
		if FoundAt1 == 1 or string.match(string.sub(Text, FoundAt1 - 1, FoundAt1 - 1), "%w") == nil then
			return FoundAt1
		end
		FoundAt1 = string.find(Text, Pattern, FoundAt1 + 1, true)
	end
	return FoundAt
end

return function(Text: string, Text1: string, p1): string
	-- upvalues: Map (copy), findMatchStart (copy), escape (copy)
	if Text1 == nil or Text1 == "" then
		return escape(Text)
	end
	local MatchStart: number = findMatchStart(string.lower(Text), string.lower(Text1))
	
	if MatchStart == nil then
		return escape(Text)
	else
		local EndIndex = MatchStart + #Text1 - 1
		local ColorName: string = `<font color="#{p0:ToHex()}">`
		
		local function muted(Segment: string): string --[[ Line: 51 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: ColorName (copy), Map (upval), escape (upval)
			return if Segment == "" then "" else `{ColorName}{escape(Segment)}</font>`
		end
		
		local Segment = string.sub(Text, 1, MatchStart - 1)
		local Segment1 = string.sub(Text, EndIndex + 1)
		
		return muted(Segment) .. `<b>{escape(string.sub(Text, MatchStart, EndIndex))}</b>` .. muted(Segment1)
	end
end