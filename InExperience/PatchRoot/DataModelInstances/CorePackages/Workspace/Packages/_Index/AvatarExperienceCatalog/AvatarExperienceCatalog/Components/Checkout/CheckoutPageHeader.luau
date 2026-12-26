-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local CanGoBackFunction = require(Parent.Navigation).canGoBack
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ClearTryOnsFunction = require(Parent.AvatarExperienceRodux).Actions.ClearTryOns
local UseAvatarRouteFunction = AvatarExperienceNavigationModule.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreen = AvatarExperienceNavigationModule.Enums.AvatarScreen
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlagsModule.FFlagAXEnableExpiredUserLookCheckout

return ReactModule.memo(function()
	-- upvalues: FFlagAXEnableExpiredUserLookCheckout (copy), UseDispatchFunction (copy), UseNavigationFunction (copy), FoundationModule (copy), UseAvatarRouteFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), AvatarScreen (copy), ClearTryOnsFunction (copy), CanGoBackFunction (copy)
	local UseDispatchResult = if FFlagAXEnableExpiredUserLookCheckout then UseDispatchFunction() else nil
	local UseNavigationResult = UseNavigationFunction()
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseAvatarRouteResult = if FFlagAXEnableExpiredUserLookCheckout then UseAvatarRouteFunction() else nil
	local UseLocalizationResult = UseLocalizationFunction({ checkoutTitle = "Feature.Catalog.Header.Checkout" })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagAXEnableExpiredUserLookCheckout (upval), UseAvatarRouteResult (copy), AvatarScreen (upval), UseDispatchResult (copy), ClearTryOnsFunction (upval), CanGoBackFunction (upval), UseNavigationResult (copy)
		if FFlagAXEnableExpiredUserLookCheckout and (UseAvatarRouteResult and (UseAvatarRouteResult.current and UseAvatarRouteResult.current.name)) == AvatarScreen.ExpiredUserLookCheckout then
			UseDispatchResult(ClearTryOnsFunction())
		end
		if CanGoBackFunction(UseNavigationResult) then
			UseNavigationResult.goBack()
		end
	end, {
		UseNavigationResult,
		if FFlagAXEnableExpiredUserLookCheckout then UseAvatarRouteResult else nil,
		if FFlagAXEnableExpiredUserLookCheckout then UseDispatchResult else nil
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y size-full-0 bg-surface-0 row items-center padding-x-xlarge padding-y-medium gap-medium"
	}, {
		BackButton = ReactModule.createElement(FoundationModule.IconButton, {
			icon = "chevron-large-left",
			tag = "content-emphasis",
			onActivated = UseResult,
			size = FoundationModule.Enums.InputSize.Medium
		}),
		Title = ReactModule.createElement(FoundationModule.Text, {
			tag = "grow auto-y text-title-large content-emphasis",
			Text = UseLocalizationResult.checkoutTitle,
			TextTruncate = Enum.TextTruncate.AtEnd
		}),
		Spacer = ReactModule.createElement(FoundationModule.View, {
			Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, 0)
		})
	})
end)