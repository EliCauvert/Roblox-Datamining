-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)

return {
	ConversationListViewRecycler = function(p1)
		-- upvalues: ReactModule (copy)
		return ReactModule.createElement(require(script.Parent.ConversationListViewRecycler), p1)
	end,
	ConversationRow = require(script.Parent.ConversationRow)
}