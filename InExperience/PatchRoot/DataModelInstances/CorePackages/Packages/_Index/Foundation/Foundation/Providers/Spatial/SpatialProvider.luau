local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local CreateSpatialManagerModule = require(script.Parent.createSpatialManager)

return function(p1)
	-- upvalues: ReactModule (copy), CreateSpatialManagerModule (copy), SpatialContextsModule (copy)
	return ReactModule.createElement(SpatialContextsModule.ManagerContext.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: CreateSpatialManagerModule (upval)
			return CreateSpatialManagerModule()
		end, {})
	}, {
		OwnerReset = ReactModule.createElement(SpatialContextsModule.OwnerContext.Provider, { value = SpatialContextsModule.NO_OWNER }, {
			TierReset = ReactModule.createElement(SpatialContextsModule.TetheredTierContext.Provider, { value = SpatialContextsModule.NO_TIER_OVERRIDE }, p1.children)
		})
	})
end