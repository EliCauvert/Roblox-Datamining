-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local CreateCommentReactionsStoreModule = require(script.createCommentReactionsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateCommentReactionsStoreModule (copy)
	return CreateCommentReactionsStoreModule()
end)