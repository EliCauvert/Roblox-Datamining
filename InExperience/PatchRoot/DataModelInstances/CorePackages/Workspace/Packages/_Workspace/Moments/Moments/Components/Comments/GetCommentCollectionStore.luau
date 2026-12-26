-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local GetCommentSessionFiltersStoreModule = require(script.Parent.GetCommentSessionFiltersStore)
local CreateCommentCollectionStoreModule = require(script.createCommentCollectionStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateCommentCollectionStoreModule (copy), GetCommentSessionFiltersStoreModule (copy)
	return CreateCommentCollectionStoreModule({
		sessionFilters = GetCommentSessionFiltersStoreModule(false)
	})
end)