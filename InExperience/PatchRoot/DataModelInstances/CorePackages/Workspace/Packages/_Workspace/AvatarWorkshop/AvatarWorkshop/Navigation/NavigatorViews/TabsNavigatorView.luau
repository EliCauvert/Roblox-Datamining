-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local _ = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local RoactNavigationModule = require(Parent.RoactNavigation)
local ReactModule = require(Parent.React)
local _ = require(AvatarWorkshop.Navigation.NavigationTypes)
local TabsLayoutModule = require(AvatarWorkshop.Components.Layouts.TabsLayout)
local GetActiveRouteModule = require(AvatarWorkshop.Navigation.getActiveRoute)
local ScreenTitlesModule = require(AvatarWorkshop.Constants.ScreenTitles)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: GetActiveRouteModule (copy), UseLocalizationFunction (copy), ScreenTitlesModule (copy), ReactModule (copy), TabsLayoutModule (copy), RoactNavigationModule (copy)
	local ActiveRouteModule = GetActiveRouteModule(p1.navigation)
	local Routes = p1.navigation.state.routes
	local UseLocalizationResult = UseLocalizationFunction(ScreenTitlesModule)
	local Tabs = {}
	
	for _, Route in Routes do
		table.insert(Tabs, {
			id = Route.key,
			text = UseLocalizationResult[Route.routeName]
		})
	end
	local UseResult = ReactModule.useCallback(function(Key)
		-- upvalues: Routes (copy), p1 (copy)
		for _, Route in Routes do
			if Route.key == Key then
				p1.navigation.navigate(Route.routeName)
				break
			end
		end
	end, { p1.navigation, Routes })
	local Key = p1.navigation.state.key
	local WorkshopName: string = if Key then `--avatar-workshop-tabs-{Key}` else "--avatar-workshop-tabs"
	
	return ReactModule.createElement(TabsLayoutModule, {
		tabs = Tabs,
		activeTabId = ActiveRouteModule.key,
		onTabActivated = UseResult,
		testId = WorkshopName
	}, {
		Content = ReactModule.createElement(RoactNavigationModule.RobloxSwitchView, p1)
	})
end