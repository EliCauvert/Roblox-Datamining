local SponsoredTile = script:FindFirstAncestor("SponsoredTile")
local _ = SponsoredTile.Parent
local CreateFlowIdsModule = require(SponsoredTile.createFlowIds)

return {
	api = function(_, _)
		-- upvalues: CreateFlowIdsModule (copy)
		return { flowIdsFor = CreateFlowIdsModule() }
	end
}