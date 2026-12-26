-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Escape = require(script:FindFirstAncestor("RecycledInlineLayout").Parent.MarkdownCore).Utils.Escape

local function openTag(p1): string
	local Attributes = p1.attributes
	
	if Attributes == nil or next(Attributes) == nil then
		return `<{p1.name}>`
	end
	local List = {}
	
	for Attribute in Attributes do
		table.insert(List, Attribute)
	end
	table.sort(List)
	local List1 = { p1.name }
	
	for _, Value in List do
		local Text: string = Attributes[Value]
		local Str: string = if string.find(Text, "\"", 1, true) then "'" else "\""
		table.insert(List1, `{Value}={Str}{Text}{Str}`)
	end
	return `<{table.concat(List1, " ")}>`
end

return {
	format = function(p2, List)
		-- upvalues: Escape (copy), openTag (copy)
		if List == nil or #List == 0 then
			return p2
		end
		local EscapeRichFormattingResult = Escape.escapeRichFormatting(p2)
		
		for _, Value in List do
			EscapeRichFormattingResult = `{openTag(Value)}{EscapeRichFormattingResult}</{Value.name}>`
		end
		return EscapeRichFormattingResult
	end,
	hasTags = function(p3): boolean
		return p3 ~= nil and #p3 > 0
	end,
	escape = function(p3)
		-- upvalues: Escape (copy)
		return Escape.escapeRichFormatting(p3)
	end,
	openTag = openTag
}