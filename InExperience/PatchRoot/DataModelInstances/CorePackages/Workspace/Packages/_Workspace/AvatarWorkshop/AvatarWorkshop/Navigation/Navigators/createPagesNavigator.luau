-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local _ = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)

return function(p1, p2, p3)
	-- upvalues: RoactNavigationModule (copy)
	local SwitchRouterResult = RoactNavigationModule.SwitchRouter(p2, {
		initialRouteName = if p3 then p3.initialRouteName else nil
	})
	
	return RoactNavigationModule.createNavigator(p1, SwitchRouterResult, {})
end