-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local FFlagInlineRichTextSkipPlaintextEscape = require(script:FindFirstAncestor("InlineRichText").Parent.SharedFlags).FFlagInlineRichTextSkipPlaintextEscape
local Character = utf8.char(8220)
local Character1 = utf8.char(8221)
local Character2 = utf8.char(8217)

local function decodeQuoteEntities(Text: string)
	return Text:gsub("&amp;quot;", "\""):gsub("&amp;apos;", "'"):gsub("&quot;", "\""):gsub("&apos;", "'"):gsub("&#34;", "\""):gsub("&#39;", "'")
end

local function toTypographicQuotesOutsideTags(Text: string): string
	-- upvalues: Character (copy), Character1 (copy), Character2 (copy)
	local List = {}
	local Flag = false
	local Enabled = true
	
	for i = 1, #Text do
		local Segment = Text:sub(i, i)
		
		if Segment == "<" then
			Flag = true
			table.insert(List, Segment)
		elseif Segment == ">" then
			Flag = false
			table.insert(List, Segment)
		elseif Flag then
			table.insert(List, Segment)
		elseif Segment == "\"" then
			table.insert(List, if Enabled then Character else Character1)
			Enabled = not Enabled
		elseif Segment == "'" then
			table.insert(List, Character2)
		else
			table.insert(List, Segment)
		end
	end
	return table.concat(List)
end

return function(p1)
	-- upvalues: decodeQuoteEntities (copy), FFlagInlineRichTextSkipPlaintextEscape (copy), toTypographicQuotesOutsideTags (copy)
	local DecodeQuoteEntitiesResult = decodeQuoteEntities(p1)
	
	if FFlagInlineRichTextSkipPlaintextEscape then
		return DecodeQuoteEntitiesResult
	else
		return toTypographicQuotesOutsideTags(DecodeQuoteEntitiesResult)
	end
end