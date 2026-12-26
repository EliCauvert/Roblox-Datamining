-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local CreateCommentSessionFiltersStoreModule = require(script.createCommentSessionFiltersStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateCommentSessionFiltersStoreModule (copy)
	return CreateCommentSessionFiltersStoreModule()
end)