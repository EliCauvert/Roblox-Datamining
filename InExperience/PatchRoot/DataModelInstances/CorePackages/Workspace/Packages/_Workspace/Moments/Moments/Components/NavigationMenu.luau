-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local FFlagMomentsFollowingFeedModule = require(Moments.Flags.FFlagMomentsFollowingFeed)
local UseTrendingFeedLabelModule = require(Moments.Hooks.useTrendingFeedLabel)
local ThreeDotsHorizontal = BuilderIconsModule.Icon.ThreeDotsHorizontal
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseToggleStateFunction = MomentsCommonModule.Hooks.useToggleState
local Config = {
	trending = "Feature.Moments.Label.FeedTrending",
	myMoments = "Feature.Moments.Label.FeedMyMoments"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), FFlagMomentsFollowingFeedModule (copy), UseTrendingFeedLabelModule (copy), UseToggleStateFunction (copy), ReactModule (copy), IconButton (copy), ThreeDotsHorizontal (copy), ButtonVariant (copy), InputSize (copy), Menu (copy), FoundationModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseTrendingFeedLabelModuleResult = if FFlagMomentsFollowingFeedModule then UseTrendingFeedLabelModule() else UseLocalizationResult.trending
	local UseToggleStateResult = UseToggleStateFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy)
		if UseToggleStateResult.enabled then
			UseToggleStateResult.disable()
		else
			UseToggleStateResult.enable()
		end
	end, {
		UseToggleStateResult.enabled,
		UseToggleStateResult.enable,
		UseToggleStateResult.disable
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), p1 (copy)
		UseToggleStateResult.disable()
		p1.onNavigateToTrending()
	end, { UseToggleStateResult.disable, p1.onNavigateToTrending })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), p1 (copy)
		UseToggleStateResult.disable()
		p1.onNavigateToMyMoments()
	end, { UseToggleStateResult.disable, p1.onNavigateToMyMoments })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTrendingFeedLabelModuleResult (ref), UseResult1 (copy), UseLocalizationResult (copy), UseResult2 (copy)
		return {
			{
				id = "trending",
				text = UseTrendingFeedLabelModuleResult,
				onActivated = UseResult1
			},
			{
				id = "myMoments",
				text = UseLocalizationResult.myMoments,
				onActivated = UseResult2
			}
		}
	end, {
		UseResult1,
		UseResult2,
		UseLocalizationResult,
		UseTrendingFeedLabelModuleResult
	})
	
	return ReactModule.createElement(Menu, {
		align = FoundationModule.Enums.PopoverAlign.End,
		isOpen = UseToggleStateResult.enabled,
		items = UseMemoResult,
		LayoutOrder = p1.layoutOrder,
		onPressedOutside = UseToggleStateResult.disable,
		side = FoundationModule.Enums.PopoverSide.Bottom
	}, {
		MoreMenuButton = ReactModule.createElement(IconButton, {
			isCircular = true,
			Selectable = true,
			LayoutOrder = p1.layoutOrder,
			icon = ThreeDotsHorizontal,
			onActivated = UseResult,
			variant = p1.buttonVariant or ButtonVariant.OverMedia,
			size = InputSize.Medium,
			testId = p1.buttonTestId or "--moments-navigation-menu-button"
		})
	})
end