-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local JoinPhraseModule = require(script:FindFirstAncestor("BuildExperience").Parent.DictationCore.joinPhrase)
local Set = {
	[46] = true,
	[33] = true,
	[63] = true,
	[65294] = true,
	[65281] = true,
	[65311] = true,
	[12290] = true,
	[65377] = true,
	[8230] = true,
	[10] = true,
	[13] = true
}

local function codepointAt(p1, p2)
	local Success, Result = pcall(utf8.codepoint, p1, p2)
	
	return if Success then Result else nil
end

local function firstCodepoint(p1)
	local Success, Result = pcall(utf8.codepoint, p1, 1)
	
	return if Success then Result else nil
end

local function lastCodepoint(Match) --[[ Line: 44 | Recovered 3 calls inlined by the compiler ]]
	local Success, Result = pcall(utf8.offset, Match, -1)
	
	if Success and Result ~= nil then
		local Success1, Result1 = pcall(utf8.codepoint, Match, Result)
		
		return if Success1 then Result1 else nil
	else
		return nil
	end
end

local function isUnspacedScript(p1: number): boolean
	return p1 ~= nil and (p1 >= 12288 and p1 <= 12351 or (p1 >= 12352 and p1 <= 12543 or (p1 >= 12784 and p1 <= 12799 or (p1 >= 13312 and p1 <= 19903 or (p1 >= 19968 and p1 <= 40959 or (p1 >= 63744 and p1 <= 64255 or (p1 >= 65281 and p1 <= 65295 or (p1 >= 65306 and p1 <= 65312 or (p1 >= 65339 and p1 <= 65344 or (p1 >= 65371 and p1 <= 65439 or p1 >= 131072 and p1 <= 195103))))))))))
end

local Set1 = {
	[34] = true,
	[39] = true,
	[41] = true,
	[93] = true,
	[187] = true,
	[8217] = true,
	[8221] = true,
	[12301] = true,
	[12303] = true,
	[65289] = true
}

local function lastVisibleCodepoint(Text: string)
	local Match: string = string.match(Text, "^(.-)[ \t]*$") or Text
	local Success, Result = pcall(utf8.offset, Match, -1)
	
	if Success and Result ~= nil then
		local Success1, Result1 = pcall(utf8.codepoint, Match, Result)
		
		return if Success1 then Result1 else nil
	else
		return nil
	end
end

local function endsSentence(Text: string): boolean
	-- upvalues: Set1 (copy), Set (copy), lastCodepoint (copy)
	local Match: string = string.match(Text, "^(.-)[ \t]*$") or Text
	local LastCodepointResult = nil
	while true do
		LastCodepointResult = lastCodepoint(Match)
		if LastCodepointResult == nil then
			return false
		elseif not Set1[LastCodepointResult] then
			return Set[LastCodepointResult] == true
		else
			Match = string.sub(Match, 1, utf8.offset(Match, -1) - 1)
		end
	end
end

local function lowerFirstLetter(Text: string): string
	local Match: string? = string.match(Text, "^%a+")
	
	if Match == nil or Match == "I" then
		return Text
	end
	local Segment = string.sub(Match, 1, 1)
	
	if Segment ~= string.upper(Segment) or Segment == string.lower(Segment) then
		return Text
	elseif string.find(Match, "%u", 2) == nil then
		local Segment1 = string.sub(Text, #Match + 1, #Match + 2)
		
		return if string.find(Segment1, "^%d") == nil and string.find(Segment1, "^%.%a") == nil then string.lower(Segment) .. string.sub(Text, 2) else Text
	else
		return Text
	end
end

local Patterns = {
	"。", "！", "？", "．", "｡", "…"
}
local Segments = { "。", "．", "｡" }

local function dropClosingFullStop(Text: string): string
	-- upvalues: Segments (copy), Patterns (copy)
	local Text1: string? = nil
	
	if string.sub(Text, -1) == "." and string.sub(Text, -2, -2) ~= "." then
		Text1 = string.sub(Text, 1, -2)
	else
		for _, Segment in Segments do
			if string.sub(Text, -#Segment) == Segment then
				Text1 = string.sub(Text, 1, -#Segment - 1)
				break
			end
		end
	end
	if Text1 == nil or string.find(Text1, "%S") == nil then
		return Text
	end
	if string.find(Text1, "[%.!%?]%s+%S") ~= nil or string.find(Text1, "[!%?][^%s]") ~= nil then
		return Text
	end
	for _, Pattern in Patterns do
		if string.find(Text1, Pattern, 1, true) ~= nil then
			return Text
		end
	end
	return Text1
end

local function attach(Text: string, Text1)
	-- upvalues: isUnspacedScript (copy), JoinPhraseModule (copy), lastCodepoint (copy)
	local ByteValue = string.byte(Text, -1)
	
	if not (ByteValue == 32 or ByteValue ~= nil and (ByteValue >= 9 and ByteValue <= 13)) then
		local LastCodepointResult = lastCodepoint(Text)
		if isUnspacedScript(LastCodepointResult) then
			local Success, Result = pcall(utf8.codepoint, Text1, 1)
			
			if isUnspacedScript(if Success then Result else nil) then
				return Text .. Text1
			end
		end
	end
	return JoinPhraseModule(Text, Text1)
end

return function(Text: string, p1)
	-- upvalues: JoinPhraseModule (copy), endsSentence (copy), attach (copy), isUnspacedScript (copy), lowerFirstLetter (copy), dropClosingFullStop (copy), lastCodepoint (copy)
	if string.find(Text, "%S") == nil then
		return JoinPhraseModule(Text, p1)
	end
	local JoinPhraseModuleResult: string = JoinPhraseModule("", p1)
	
	if JoinPhraseModuleResult == "" then
		return Text
	end
	if string.find(JoinPhraseModuleResult, "^[%.!%?]+$") ~= nil or JoinPhraseModuleResult == utf8.char(12290) then
		return if endsSentence(Text) then Text else string.gsub(Text, "[ \t]+$", "") .. JoinPhraseModuleResult
	end
	if endsSentence(Text) then
		return attach(Text, JoinPhraseModuleResult)
	end
	local Match: string = string.match(Text, "^(.-)[ \t]*$") or Text
	local LastCodepointResult = lastCodepoint(Match)
	return attach(Text, (dropClosingFullStop(if isUnspacedScript(LastCodepointResult) then JoinPhraseModuleResult else lowerFirstLetter(JoinPhraseModuleResult))))
end