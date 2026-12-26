-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ReactModule = require(Parent.React)
local NavigationModule = require(Parent.Navigation)
local AppNavBarModule = require(Parent.AppNavBar)
local AppTabBarRoduxModule = require(Parent.AppTabBarRodux)
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local SetTabBarVisibleFunction = AppTabBarRoduxModule.Actions.SetTabBarVisible

return function(p1, RouteName)
	-- upvalues: UseStoreFunction (copy), NavigationModule (copy), AppNavBarModule (copy), ReactModule (copy), SetTabBarVisibleFunction (copy)
	local UseStoreResult = UseStoreFunction()
	local UseNavigationFocusResult = NavigationModule.useNavigationFocus()
	local State = p1.state
	local IsNotUseNavBarPlacementResultMatch: boolean = AppNavBarModule.useNavBarPlacement() ~= AppNavBarModule.Placement.Bottom or State.routes[State.index].routeName == RouteName
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationFocusResult (copy), UseStoreResult (copy), IsNotUseNavBarPlacementResultMatch (copy), AppNavBarModule (upval), SetTabBarVisibleFunction (upval)
		if UseNavigationFocusResult and UseStoreResult:getState().TabBarVisible ~= IsNotUseNavBarPlacementResultMatch then
			AppNavBarModule.AppNavTelemetry.logVisibilityStart(IsNotUseNavBarPlacementResultMatch)
			UseStoreResult:dispatch(SetTabBarVisibleFunction(IsNotUseNavBarPlacementResultMatch))
		end
	end, {
		UseStoreResult,
		UseNavigationFocusResult,
		IsNotUseNavBarPlacementResultMatch
	})
end