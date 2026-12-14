local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.AffixedEdge)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local SpatialSpecModule = require(script.Parent.spatialSpec)

return function(p1, p2)
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy), SpatialSpecModule (copy)
	local UseContextResult = ReactModule.useContext(SpatialContextsModule.ManagerContext)
	local v1 = if p2 == nil then 0 else p2
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseContextResult (copy)
		return if UseContextResult == nil then 0 else UseContextResult.nextId()
	end, { UseContextResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: UseContextResult (copy), p1 (copy), v1 (copy), UseMemoResult (copy)
		return if UseContextResult == nil then 0 else UseContextResult.getAffixedOffset(p1, v1, UseMemoResult)
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), UseStateResult2 (copy), p1 (copy), v1 (copy), UseMemoResult (copy)
		if UseContextResult == nil then
			UseStateResult2(0)
			
			return nil
		else
			UseStateResult2(UseContextResult.getAffixedOffset(p1, v1, UseMemoResult))
			
			return UseContextResult.subscribeAffixed(function()
				-- upvalues: UseStateResult2 (upval), UseContextResult (upval), p1 (upval), v1 (upval), UseMemoResult (upval)
				UseStateResult2(UseContextResult.getAffixedOffset(p1, v1, UseMemoResult))
			end)
		end
	end, { UseContextResult, p1, v1, UseMemoResult })
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), UseMemoResult (copy)
		return if UseContextResult == nil then nil else function()
			-- upvalues: UseContextResult (upval), UseMemoResult (upval)
			UseContextResult.removeAffixed(UseMemoResult)
		end
	end, { UseContextResult, UseMemoResult })
	
	return {
		zIndex = SpatialSpecModule.AFFIXED_ZINDEX[p1],
		offset = UseStateResult,
		reportSize = ReactModule.useCallback(function(p3)
			-- upvalues: UseContextResult (copy), UseMemoResult (copy), p1 (copy), v1 (copy)
			if UseContextResult ~= nil then
				UseContextResult.setAffixed(UseMemoResult, p1, p3, v1)
			end
		end, { UseContextResult, UseMemoResult, p1, v1 })
	}
end