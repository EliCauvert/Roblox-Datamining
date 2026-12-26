-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local MergeContextsModule = require(Markdown.Utils.mergeContexts)
local _ = require(Markdown.Types)

return function(p1, p2)
	-- upvalues: MergeContextsModule (copy)
	if p1.name == "TABLE_HEADER" then
		return MergeContextsModule(p2, { textStyles = { bold = true } })
	else
		return p2
	end
end