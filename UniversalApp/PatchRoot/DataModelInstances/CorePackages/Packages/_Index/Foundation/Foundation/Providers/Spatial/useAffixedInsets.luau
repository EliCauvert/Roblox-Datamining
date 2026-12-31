local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local NOINSETS = require(script.Parent.spatialSpec).NO_INSETS

return function()
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy), NOINSETS (copy)
	local UseContextResult = ReactModule.useContext(SpatialContextsModule.ManagerContext)
	local UseStateResult, UseStateResult2 = ReactModule.useState(if UseContextResult == nil then NOINSETS else UseContextResult.getAffixedInsets())
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), UseStateResult2 (copy), NOINSETS (upval)
		if UseContextResult == nil then
			UseStateResult2(NOINSETS)
			
			return nil
		else
			UseStateResult2(UseContextResult.getAffixedInsets())
			
			return UseContextResult.subscribeAffixed(UseStateResult2)
		end
	end, { UseContextResult })
	
	return UseStateResult
end