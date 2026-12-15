local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local _ = require(script.Parent.SystemTypes)

return function(p1)
	-- upvalues: EscapeRichTextModule (copy), FormatInlineIconModule (copy)
	if p1 == nil then
		return ""
	else
		local Text = if p1.richText == true then p1.text else EscapeRichTextModule(p1.text)
		
		return if p1.iconName == nil then Text else `{FormatInlineIconModule(p1.iconName, { weight = "600" })} {Text}`
	end
end