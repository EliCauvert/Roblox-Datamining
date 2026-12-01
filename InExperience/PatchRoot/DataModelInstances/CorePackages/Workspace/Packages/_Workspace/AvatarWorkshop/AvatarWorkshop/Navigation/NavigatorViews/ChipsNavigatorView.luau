local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local LocalizationModule = require(Parent.Localization)
local RoactNavigationModule = require(Parent.RoactNavigation)
local ReactModule = require(Parent.React)
local _ = require(AvatarWorkshop.Navigation.NavigationTypes)
local ChipsLayoutModule = require(AvatarWorkshop.Components.Layouts.ChipsLayout)
local GetActiveRouteModule = require(AvatarWorkshop.Navigation.getActiveRoute)
local ScreenTitlesModule = require(AvatarWorkshop.Constants.ScreenTitles)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: GetActiveRouteModule (copy), UseLocalizationFunction (copy), ScreenTitlesModule (copy), ReactModule (copy), ChipsLayoutModule (copy), RoactNavigationModule (copy)
	local ActiveRouteModule = GetActiveRouteModule(p1.navigation)
	local Routes = p1.navigation.state.routes
	local UseLocalizationResult = UseLocalizationFunction(ScreenTitlesModule)
	local Chips = {}
	
	for _, route in Routes do
		table.insert(Chips, {
			id = route.key,
			text = UseLocalizationResult[route.routeName]
		})
	end
	return ReactModule.createElement(ChipsLayoutModule, {
		chips = Chips,
		activeChipId = ActiveRouteModule.key,
		onChipActivated = ReactModule.useCallback(function(Key)
			-- upvalues: Routes (copy), p1 (copy)
			for _, route in Routes do
				if route.key == Key then
					p1.navigation.navigate(route.routeName)
					break
				end
			end
		end, { p1.navigation, Routes })
	}, {
		Content = ReactModule.createElement(RoactNavigationModule.RobloxSwitchView, p1)
	})
end