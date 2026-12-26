-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RoactNavigationModule = require(script:FindFirstAncestor("FriendsLanding").Parent.RoactNavigation)

local function getUpdatedNavigation(p1) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	local DangerouslyGetParentResult = p1._dangerouslyGetParent()
	
	return DangerouslyGetParentResult and p1.state and p1.state.key and DangerouslyGetParentResult.getChildNavigation(p1.state.key) or p1
end

return function(p1)
	-- upvalues: RoactNavigationModule (copy), getUpdatedNavigation (copy)
	local UpdatedNavigation = getUpdatedNavigation(p1)
	
	return RoactNavigationModule.getActiveChildNavigationOptions(UpdatedNavigation)
end