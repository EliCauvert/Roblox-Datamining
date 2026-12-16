local RoactNavigationModule = require(script:FindFirstAncestor("AppChat").Parent.RoactNavigation)
local ChatLandingStackNavigatorScreensModule = require(script.Parent.chatLandingStackNavigatorScreens)

local function instantTransitionConfig()
	return {
		transitionSpec = { frequency = 1000000, dampingRatio = 1 }
	}
end

return function(p1)
	-- upvalues: RoactNavigationModule (copy), ChatLandingStackNavigatorScreensModule (copy), instantTransitionConfig (copy)
	return RoactNavigationModule.createRobloxStackNavigator(ChatLandingStackNavigatorScreensModule, {
		defaultNavigationOptions = { absorbInputSelectable = false },
		transitionConfig = if p1 then instantTransitionConfig else nil
	})
end