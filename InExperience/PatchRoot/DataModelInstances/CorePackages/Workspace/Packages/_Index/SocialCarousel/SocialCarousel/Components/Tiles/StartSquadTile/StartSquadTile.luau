-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local LocalizationModule = require(Parent.Localization)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local ReactModule = require(Parent.React)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UseSocialCarouselContextModule = require(SocialCarousel.Contexts.useSocialCarouselContext)
local TileModule = require(SocialCarousel.BaseComponents.Tile)
local FFlagSocialCarouselXXSmallTilesModule = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local ConstantsModule = require(SocialCarousel.Common.Constants)

return function(p1)
	-- upvalues: FFlagSocialCarouselXXSmallTilesModule (copy), UseNavigationFunction (copy), UseSocialCarouselAnalyticsModule (copy), UseSocialCarouselContextModule (copy), UseLocalizationFunction (copy), ConstantsModule (copy), ReactModule (copy), AppPage (copy), TileModule (copy)
	local IsIsCompact: boolean = FFlagSocialCarouselXXSmallTilesModule and p1.isCompact == true
	local UseNavigationResult = UseNavigationFunction()
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UseSocialCarouselContextModuleResult = UseSocialCarouselContextModule()
	local UseLocalizationResult = UseLocalizationFunction({
		startPartyText = ConstantsModule.LOCALIZATION.START_SQUAD_TEXT
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseNavigationResult (copy), AppPage (upval), UseSocialCarouselAnalyticsModuleResult (copy)
		if p1.item and p1.item.onActivated then
			p1.item.onActivated()
		else
			UseNavigationResult.navigate(AppPage.Chat)
		end
		UseSocialCarouselAnalyticsModuleResult.startSquadPressed(p1.index)
	end, {
		UseNavigationResult,
		p1.item,
		p1.index,
		UseSocialCarouselAnalyticsModuleResult.startSquadPressed
	})
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval)
		UseSocialCarouselContextModuleResult.onSuccessfulRender(ConstantsModule.ANALYTICS.UI_LOADING_EVENTS.START_SQUAD)
	end, {})
	
	return ReactModule.createElement(TileModule, {
		testId = p1.testId or `--social-social-carousel-view-start-squad-{p0.index}`,
		index = p1.index,
		itemSize = p1.itemSize,
		onActivated = UseResult,
		title = UseLocalizationResult.startPartyText,
		icon = if IsIsCompact then "person-play" else "icons/actions/friends/friendsplaying",
		iconScale = if IsIsCompact then ConstantsModule.TILE_ICON_SCALE else nil,
		selectionOrder = p1.selectionOrder
	})
end