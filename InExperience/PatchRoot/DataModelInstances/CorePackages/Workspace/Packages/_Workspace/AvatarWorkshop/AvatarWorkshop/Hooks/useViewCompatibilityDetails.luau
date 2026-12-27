local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)

return function()
	-- upvalues: ReactModule (copy)
	return ReactModule.useCallback(function() end, {})
end