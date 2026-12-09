local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local _ = require(Markdown.Types)
local Flag = false

return function()
	-- upvalues: Parent (copy), Flag (ref)
	local RecycledInlineLayoutModule = require(Parent.RecycledInlineLayout)
	
	if RecycledInlineLayoutModule.isSupported then
		return RecycledInlineLayoutModule
	end
	if not Flag then
		Flag = true
		warn("MarkdownViewer: RecycledInlineLayout needs FFlagViewRecyclerReact08; using the old InlineLayout.")
	end
	return nil
end