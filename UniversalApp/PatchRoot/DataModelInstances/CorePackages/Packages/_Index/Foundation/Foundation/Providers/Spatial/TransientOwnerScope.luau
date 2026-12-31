local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local _ = require(script.Parent.resolveTransient)

return function(p1)
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy)
	return ReactModule.createElement(SpatialContextsModule.OwnerContext.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			return { owner = p1.owner }
		end, { p1.owner })
	}, {
		TierReset = ReactModule.createElement(SpatialContextsModule.TetheredTierContext.Provider, { value = SpatialContextsModule.NO_TIER_OVERRIDE }, p1.children)
	})
end