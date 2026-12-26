-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local _ = require(InlineRichText.Types)
local TokenNameModule = require(InlineRichText.Enums.TokenName)
local ParseXmlAttributesModule = require(InlineRichText.Parser.parseXmlAttributes)
local EscapeRichFormattingModule = require(InlineRichText.Utils.escapeRichFormatting)
local UnescapeRichFormattingModule = require(InlineRichText.Utils.unescapeRichFormatting)
local FFlagInlineRichTextSkipPlaintextEscape = require(Parent.SharedFlags).FFlagInlineRichTextSkipPlaintextEscape
local List = {
	{ name = "OPEN_CLOSE", pattern = "^<([%w-]+)%s?([^>]*)/>" },
	{ name = "OPEN", pattern = "^<([%w-]+)%s?([^>]*)>" },
	{ name = "CLOSE", pattern = "^</([%w-]+)%s?([^>]*)>" }
}
local Methods = {
	OPEN = function(List, Text, p1)
		-- upvalues: ParseXmlAttributesModule (copy), TokenNameModule (copy)
		table.insert(List, {
			name = TokenNameModule.Open,
			text = Text,
			attributes = ParseXmlAttributesModule(p1)
		})
	end,
	CLOSE = function(List, Text)
		-- upvalues: TokenNameModule (copy)
		table.insert(List, {
			name = TokenNameModule.Close,
			text = Text,
			attributes = {}
		})
	end,
	OPEN_CLOSE = function(List, Text, p1)
		-- upvalues: ParseXmlAttributesModule (copy), TokenNameModule (copy)
		table.insert(List, {
			name = TokenNameModule.Open,
			text = Text,
			attributes = ParseXmlAttributesModule(p1)
		})
		table.insert(List, {
			name = TokenNameModule.Close,
			text = Text,
			attributes = {}
		})
	end
}

return function(Text: string)
	-- upvalues: List (copy), TokenNameModule (copy), FFlagInlineRichTextSkipPlaintextEscape (copy), UnescapeRichFormattingModule (copy), EscapeRichFormattingModule (copy), Methods (copy)
	local Init = 0
	local StartIndex = 0
	local List1 = {}
	local Replaced = string.gsub(Text, "\n+", " ")
	local StartIndex1 = nil
	local Name = nil
	local Flag = nil
	local Item1 = nil
	local EndIndex = nil
	local Item = nil
	
	for i in string.gmatch(Replaced, "()<") do
		if i < Init then continue end
		Init = i
		Flag = false
		
		for _, Value in List do
			Name = Value.name
			local Pattern = Value.pattern
			StartIndex1, EndIndex = string.find(Replaced, Pattern, Init)
			
			if StartIndex1 and EndIndex then
				local List2 = { string.match(Replaced, Pattern, Init) }
				Item = List2[1]
				Item1 = List2[2] or ""
				
				if Item then
					if Init ~= StartIndex then
						local Segment = string.sub(Replaced, StartIndex, Init - 1)
						table.insert(List1, {
							name = TokenNameModule.Text,
							text = if FFlagInlineRichTextSkipPlaintextEscape then UnescapeRichFormattingModule(Segment) else EscapeRichFormattingModule(Segment),
							attributes = {}
						})
					end
					if Item == "br" then
						if Name == "OPEN" or Name == "OPEN_CLOSE" then
							table.insert(List1, { text = "", name = TokenNameModule.Break, attributes = {} })
						end
					else
						Methods[Name](List1, Item, Item1)
					end
					Init += EndIndex - StartIndex1 + 1
					StartIndex = Init
					Flag = true
					break
				end
			end
		end
		if not Flag then
			Init += 1
		end
	end
	local StartIndex2 = #Replaced + 1
	
	if StartIndex2 ~= StartIndex then
		local Segment = string.sub(Replaced, StartIndex, StartIndex2 - 1)
		table.insert(List1, {
			name = TokenNameModule.Text,
			text = if FFlagInlineRichTextSkipPlaintextEscape then UnescapeRichFormattingModule(Segment) else EscapeRichFormattingModule(Segment),
			attributes = {}
		})
	end
	if List1[1] and List1[1].name == TokenNameModule.Text and List1[1].text == "" then
		table.remove(List1, 1)
	end
	return List1
end