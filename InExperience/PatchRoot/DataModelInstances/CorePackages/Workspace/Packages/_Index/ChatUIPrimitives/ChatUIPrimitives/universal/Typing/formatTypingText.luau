local config = {
	UserIsTyping = "{displayName} is typing",
	TwoUsersAreTyping = "{displayName1} and {displayName2} are typing",
	ThreeUsersAreTyping = "{displayName1}, {displayName2} and {displayName3} are typing",
	SeveralPlayersAreTyping = "Several players are typing",
	APlayerIsTyping = "A player is typing",
	PlayersAreTyping = "{count} players are typing"
}
local list = {
	"UserIsTyping",
	"TwoUsersAreTyping",
	"ThreeUsersAreTyping"
}
local list1 = {
	{ "displayName" },
	{ "displayName1", "displayName2" },
	{ "displayName1", "displayName2", "displayName3" }
}

local function localizeOrEnglish(p1, Text, p2)
	-- upvalues: config (copy)
	local Success, Result = pcall(p1, "CoreScripts.TextChat.TypingIndicator.Description." .. Text, p2)
	
	if Success and type(Result) == "string" then
		return Result
	else
		local Entry: string = config[Text]
		
		return if p2 == nil then Entry else string.gsub(Entry, "{(.-)}", function(Match): string
			-- upvalues: p2 (copy)
			return (tostring(p2[Match]))
		end)
	end
end

local function toSegments(Text: string, p1)
	local List = {}
	local StartIndex = 1
	while true do
		local StartIndex1, EndIndex, FoundAt3 = string.find(Text, "(%d)", StartIndex)
		if StartIndex1 == nil then break end
		if StartIndex < StartIndex1 then
			table.insert(List, { text = string.sub(Text, StartIndex, StartIndex1 - 1) })
		end
		local Number: number? = tonumber(FoundAt3)
		table.insert(List, { text = p1[Number], nameIndex = Number })
		StartIndex = EndIndex + 1
	end
	if StartIndex <= #Text then
		table.insert(List, { text = string.sub(Text, StartIndex) })
	end
	return List
end

local function toPlainText(List): string
	local Buffer = table.create(#List)
	
	for _, value in List do
		table.insert(Buffer, value.text)
	end
	return table.concat(Buffer)
end

local function namedSegments(p2, p3)
	-- upvalues: list1 (copy), toSegments (copy), localizeOrEnglish (copy), list (copy)
	local t = {}
	
	for i, value in list1[#p2] do
		t[value] = "" .. i .. ""
	end
	return (toSegments(localizeOrEnglish(p3, list[#p2], t), p2))
end

local function countSegments(Count, p4)
	-- upvalues: config (copy), localizeOrEnglish (copy)
	if Count == 1 then
		local Success, Result = pcall(p4, "CoreScripts.TextChat.TypingIndicator.Description.APlayerIsTyping", nil)
		
		return {
			{
				text = if Success and type(Result) == "string" then Result else config.APlayerIsTyping
			}
		}
	else
		return {
			{
				text = localizeOrEnglish(p4, "PlayersAreTyping", { count = Count })
			}
		}
	end
end

return {
	KEY_PREFIX = "CoreScripts.TextChat.TypingIndicator.Description.",
	format = function(p4, p5, Callback)
		-- upvalues: list (copy), config (copy), namedSegments (copy), toPlainText (copy), countSegments (copy)
		local CountP10 = #p4
		
		if CountP10 == 0 then
			return {}
		elseif #list < CountP10 then
			local Success, Result = pcall(p5, "CoreScripts.TextChat.TypingIndicator.Description.SeveralPlayersAreTyping", nil)
			
			return {
				{
					text = if Success and type(Result) == "string" then Result else config.SeveralPlayersAreTyping
				}
			}
		else
			local NamedSegmentsResult = namedSegments(p4, p5)
			
			return if Callback == nil or Callback(toPlainText(NamedSegmentsResult)) then NamedSegmentsResult else countSegments(CountP10, p5)
		end
	end,
	toPlainText = toPlainText
}