-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local ChromeModule = require(Parent.Chrome)
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local RoactRoduxModule = require(Parent.RoactRodux)
local RoduxModule = require(Parent.Rodux)
local StyleModule = require(Parent.Style)
local UIBloxModule = require(Parent.UIBlox)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local AppFeaturePolicies = UniversalAppPolicyModule.AppFeaturePolicies
local RoactAppPolicy = UniversalAppPolicyModule.RoactAppPolicy
local Constants = UIBloxModule.App.Style.Constants
local UiModeStyleProvider = StyleModule.UiModeStyleProvider
local UnibarStyle = ChromeModule.UnibarStyle
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local NewResult = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
local Methods = {
	isFocused = function(): boolean
		return true
	end,
	addListener = function(_, _)
		return { remove = function() end }
	end
}

return function(Element, List, p1)
	-- upvalues: RoduxModule (copy), IsPioneerLaunchFunction (copy), ReactModule (copy), RoactAppPolicy (copy), AppFeaturePolicies (copy), RoactNavigationModule (copy), Methods (copy), RoactRoduxModule (copy), LocalizationProvider (copy), Localization (copy), LocalizationService (copy), UiModeStyleProvider (copy), ColorMode (copy), Constants (copy), UnibarStyle (copy), ReactFocusNavigationModule (copy), NewResult (copy), Provider (copy)
	local p2 = p1 or RoduxModule.Store.new(function(p3)
		return p3 or {}
	end)
	local Element1 = Element
	
	if IsPioneerLaunchFunction() then
		Element1 = ReactModule.createElement(RoactAppPolicy.Provider, { policy = { AppFeaturePolicies } }, Element1)
	end
	for _, Value in List do
		Element1 = ReactModule.createElement(Value, nil, Element1)
	end
	local Element2 = ReactModule.createElement(RoactNavigationModule.Provider, { value = Methods }, Element1)
	
	return ReactModule.createElement(RoactRoduxModule.StoreProvider, { store = p2 }, {
		LocalizationProvider = ReactModule.createElement(LocalizationProvider, {
			localization = Localization.new(LocalizationService.RobloxLocaleId)
		}, {
			UiModeStyleProvider = ReactModule.createElement(UiModeStyleProvider, {
				style = {
					themeName = ColorMode.Dark,
					fontName = Constants.FontName.Gotham
				}
			}, {
				UnibarStyleProvider = ReactModule.createElement(UnibarStyle.Provider, {}, {
					FocusNavigationProvider = ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = NewResult }, {
						Registry = ReactModule.createElement(Provider, nil, Element2)
					})
				})
			})
		})
	})
end