local Parent = script:FindFirstAncestor("Markdown").Parent
local SafeFlagsModule = require(Parent.SafeFlags)
local FlagsModule = {
	FFlagMarkdownUseRobloxProfileParser = SafeFlagsModule.createGetFFlag("MarkdownUseRobloxProfileParser")(),
	FFlagMarkdownDefaultRobloxProfile = SafeFlagsModule.createGetFFlag("MarkdownDefaultRobloxProfile")(),
	FFlagMarkdownCommonMarkTables = SafeFlagsModule.createGetFFlag("MarkdownCommonMarkTables")(),
	FFlagMarkdownFormattingTags = SafeFlagsModule.createGetFFlag("MarkdownFormattingTags")(),
	FFlagMarkdownMentionDisplayNames = SafeFlagsModule.createGetFFlag("MarkdownMentionDisplayNames")(),
	FFlagMarkdownMentionNode = SafeFlagsModule.createGetFFlag("MarkdownMentionNode")()
}
local config = {
	FFlagMarkdownRecycledInlineLayout = SafeFlagsModule.createGetFFlag("MarkdownRecycledInlineLayout")()
}
setmetatable(FlagsModule, {
	__index = function(p1, p2)
		-- upvalues: config (copy), Parent (copy)
		local Entry = config[p2]
		
		if Entry == nil then
			return nil
		end
		if Entry and not require(Parent.RecycledInlineLayout).isSupported then
			warn(`Markdown: {p2} reads as off: RecycledInlineLayout needs FFlagViewRecyclerReact08.`)
			Entry = false
		end
		rawset(p1, p2, Entry)
		
		return Entry
	end
})

return FlagsModule