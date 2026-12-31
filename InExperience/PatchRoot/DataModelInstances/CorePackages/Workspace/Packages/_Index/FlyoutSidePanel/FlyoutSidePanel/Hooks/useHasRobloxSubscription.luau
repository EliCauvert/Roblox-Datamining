local UseSelectorFunction = require(script:FindFirstAncestor("FlyoutSidePanel").Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function()
	-- upvalues: UseSelectorFunction (copy)
	return UseSelectorFunction(function(p1): boolean
		local User = p1.Users[p1.LocalUserId]
		
		return if User then User.hasRobloxSubscription == true else false
	end)
end