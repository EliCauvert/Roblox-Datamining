local MarketplaceItems = script:FindFirstAncestor("MarketplaceItems")
local _ = MarketplaceItems.Parent
local CreatingUniverseIdModule = require(MarketplaceItems.creatingUniverseId)

return {
	create = function(_)
		-- upvalues: CreatingUniverseIdModule (copy)
		return {
			api = function(p1)
				-- upvalues: CreatingUniverseIdModule (upval)
				return {
					getCreatingUniverseId = function(p2)
						-- upvalues: CreatingUniverseIdModule (upval), p1 (copy)
						return CreatingUniverseIdModule((p1.get(p2)))
					end
				}
			end
		}
	end
}