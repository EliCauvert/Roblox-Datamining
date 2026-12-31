local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local _ = require(script.Parent.createRegionQueue)
local _ = require(script.Parent.regionQueuePolicies)
local config = { isVisible = false, isDismissed = false }

return function(p1, p2)
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy), config (copy)
	local UseContextResult = ReactModule.useContext(SpatialContextsModule.ManagerContext)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseContextResult (copy)
		return if UseContextResult == nil then 0 else UseContextResult.nextId()
	end, { UseContextResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(config)
	local Region = if p1 == nil then nil else p1.region
	local Tier = if p1 == nil then nil else p1.tier
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), Region (copy), Tier (copy), UseMemoResult (copy), UseStateResult2 (copy)
		if UseContextResult == nil or Region == nil or Tier == nil then
			return nil
		else
			UseContextResult.registerRegion(Region, UseMemoResult, Tier, UseStateResult2)
			
			return function()
				-- upvalues: UseContextResult (upval), Region (upval), UseMemoResult (upval)
				UseContextResult.unregisterRegion(Region, UseMemoResult)
			end
		end
	end, { UseContextResult, Region, UseMemoResult, Tier })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), Region (copy), UseMemoResult (copy), p2 (copy)
		if UseContextResult ~= nil and Region ~= nil then
			UseContextResult.updateRegion(Region, UseMemoResult, {
				isOpen = p2.isOpen,
				isMounted = p2.isMounted,
				claimKey = p2.claimKey,
				priority = p2.priority
			})
		end
	end, {
		UseContextResult, Region, UseMemoResult, Tier, p2.isOpen, p2.isMounted,
		p2.claimKey, p2.priority
	})
	
	return if UseContextResult == nil or Region == nil then { isDismissed = false, isVisible = p2.isOpen } else UseStateResult
end