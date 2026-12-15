local Foundation = script:FindFirstAncestor("Foundation")
local AffixedEdgeModule = require(Foundation.Enums.AffixedEdge)
local _ = require(Foundation.Enums.TransientRegion)
local _ = require(Foundation.Enums.TransientTier)

return {
	[AffixedEdgeModule.Bottom] = {
		capacity = 1,
		sequential = true,
		order = require(Foundation.Enums.QueueOrder).Newest,
		displaced = {
			[AffixedEdgeModule.Bottom] = require(Foundation.Enums.DisplacedBehavior).Suspend
		}
	}
}