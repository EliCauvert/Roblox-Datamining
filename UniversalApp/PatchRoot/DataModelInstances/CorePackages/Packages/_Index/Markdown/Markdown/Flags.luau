-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("Markdown").Parent
local SafeFlagsModule = require(Parent.SafeFlags)
local Module = {
	FFlagMarkdownUseRobloxProfileParser = SafeFlagsModule.createGetFFlag("MarkdownUseRobloxProfileParser")(),
	FFlagMarkdownDefaultRobloxProfile = SafeFlagsModule.createGetFFlag("MarkdownDefaultRobloxProfile")(),
	FFlagMarkdownCommonMarkTables = SafeFlagsModule.createGetFFlag("MarkdownCommonMarkTables")(),
	FFlagMarkdownFormattingTags = SafeFlagsModule.createGetFFlag("MarkdownFormattingTags")()
}
local Data = {
	FFlagMarkdownRecycledInlineLayout = SafeFlagsModule.createGetFFlag("MarkdownRecycledInlineLayout")()
}
setmetatable(Module, {
	__index = function(p1, p2)
		-- upvalues: Data (copy), Parent (copy)
		local Entry = Data[p2]
		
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

return Module