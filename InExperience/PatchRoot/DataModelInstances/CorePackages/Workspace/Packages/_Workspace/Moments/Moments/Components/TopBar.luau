-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(Moments.Enums.MomentsFeedType)
local MomentsHeaderContainerModule = require(Moments.Components.MomentsHeader.MomentsHeaderContainer)
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	defaultTitle = "Feature.Moments.Label.MomentsExperienceName"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), MomentsHeaderContainerModule (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsSearchInterfaceModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	return ReactModule.createElement(MomentsHeaderContainerModule, {
		animateWithImmersiveChrome = true,
		layoutOrder = p1.layoutOrder,
		variant = if p1.isBaseScreen then "base" else "close",
		showFtuxTooltip = p1.showFtuxTooltip,
		onFtuxTooltipDismissed = p1.onFtuxTooltipDismissed,
		onCreatePressed = p1.onCreatePressed,
		onCreateAvatarMomentPressed = if FFlagMomentsCreateAvatarPosts then p1.onCreateAvatarMomentPressed else nil,
		onClose = p1.onClose,
		onNavigateToTrending = p1.onNavigateToTrending,
		onSearch = if FFlagMomentsSearchInterfaceModule then p1.onSearch else nil,
		onNavigateToMyMoments = p1.onNavigateToMyMoments,
		title = p1.title or UseLocalizationResult.defaultTitle,
		showTopScrim = p1.showTopScrim,
		showHamburger = p1.showHamburger,
		selectedFeedType = p1.selectedFeedType,
		onFeedTypeSelected = p1.onFeedTypeSelected
	})
end