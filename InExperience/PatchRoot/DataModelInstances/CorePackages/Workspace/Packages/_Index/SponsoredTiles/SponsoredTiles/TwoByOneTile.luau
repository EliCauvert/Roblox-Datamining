local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local GameTileModule = require(Parent.GameTile)
local FormatExperienceThumbnailFunction = GameTileModule.formatExperienceThumbnail
local UseIsHoveredTileFunction = GameTileModule.useIsHoveredTile
local UseNavigateToGameDetailsFunction = GameTileModule.useNavigateToGameDetails
local GameTileThumbnailBadges = GameTileModule.GameTileThumbnailBadges
local GetAvailableGameTileOverflowMenuItemsFunction = GameTileModule.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenuModule = require(SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu)
local TwoByOneTileLayoutModule = require(SponsoredTiles.TwoByOneTileLayout)
local TwoByOneTileTelemetry = require(Parent.SponsoredTilesTelemetry).TwoByOneTileTelemetry
local _ = require(SponsoredTiles.types)
local SponsoredFootnoteLabelModule = require(SponsoredTiles.SponsoredFootnoteLabel)
local HiddenTileContent = GameTileModule.HiddenTileContent
local HoverTileCoordinator = GameTileModule.HoverTileCoordinator
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ButtonSize = FoundationModule.Enums.ButtonSize
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Image = FoundationModule.Image
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local ResponsiveModule = require(Parent.Responsive)
local AppBloxModule = require(Parent.AppBlox)
local GetOverflowMenuSignalStoreFunction = AppBloxModule.getOverflowMenuSignalStore
local UseOverflowMenuOpenFunction = AppBloxModule.useOverflowMenuOpen
local UseTriggerFeedbackFunction = require(Parent.InteractionFeedback).useTriggerFeedback
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local PlayButton = require(Parent.GamePlayButton).PlayButton
local UseOnPlayButtonCallbackFunction = require(Parent.GamePlayButton).useOnPlayButtonCallback
local UsePlayButtonStateFunction = require(Parent.GamePlayButton).usePlayButtonState
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTagsModule = require(Parent.RoactServiceTags)
local RoactNetworking = RoactServiceTagsModule.RoactNetworking
local AppSessionService = RoactServiceTagsModule.AppSessionService
local RobloxAppSessionizationModule = require(Parent.RobloxAppSessionization)
local SetGamePlaySessionFunction = RobloxAppSessionizationModule.SetGamePlaySession
local SessionType = RobloxAppSessionizationModule.SessionType
local SharedFlagsModule = require(Parent.SharedFlags)
local SponsoredGamesRecordClickFunction = require(Parent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local GameCollectionItemTypes = DiscoveryTypesModule.GameCollectionItemTypes
local UseValidTileBadgesFunction = GameTileModule.useValidTileBadges
local UseTagAsViewportAutoplayCandidateFunction = require(Parent.VideoUtils).useTagAsViewportAutoplayCandidate
local UseTagAsSponsoredAdViewabilityCandidateFunction = require(Parent.SponsoredAdViewability).useTagAsSponsoredAdViewabilityCandidate
local OmniRecommendationsContentType = DiscoveryTypesModule.OmniRecommendationsContentType
local SponsoredTilesTelemetryModule = require(Parent.SponsoredTilesTelemetry)
local OpenAdClickoutUrlModule = require(SponsoredTiles.openAdClickoutUrl)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagLuaAppSponsoredTileBadgeContentPaddingModule = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local FFlagLuaAppAdClickoutEventModule = require(SponsoredTiles.Flags.FFlagLuaAppAdClickoutEvent)
local FFlagLuaAppSpanTileLayoutSplitModule = require(SponsoredTiles.Flags.FFlagLuaAppSpanTileLayoutSplit)
local FIntLuaAppTwoByOneTileSmallScreenBreakpointModule = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileSmallScreenBreakpoint)
local FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileLogoHeightPercentLandscape)
local FIntLuaAppTwoByOneTileLogoHeightPercentSquareModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileLogoHeightPercentSquare)
local FIntLuaAppTwoByOneTileGradientStartOpacityPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientStartOpacityPercent)
local FIntLuaAppTwoByOneTileGradientEndOpacityPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientEndOpacityPercent)
local FIntLuaAppTwoByOneTileGradientWidthPercentModule: number = require(SponsoredTiles.Flags.FIntLuaAppTwoByOneTileGradientWidthPercent)
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlagsModule.FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppFeatureTileHapticsFix = SharedFlagsModule.FFlagLuaAppFeatureTileHapticsFix
local FFlagLuaAppTileVideoCandidateOnly = SharedFlagsModule.FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppHomeThumbnailPrefetch = SharedFlagsModule.FFlagLuaAppHomeThumbnailPrefetch
local FFlagLuaAppSduiSponsoredTwoByOneTile = SharedFlagsModule.FFlagLuaAppSduiSponsoredTwoByOneTile
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlagsModule.FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlagsModule.FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppAdClickoutDeeplink = SharedFlagsModule.FFlagLuaAppAdClickoutDeeplink
local ResolveGameTileThumbnailUri = if FFlagLuaAppHomeThumbnailPrefetch then GameTileModule.resolveGameTileThumbnailUri else nil
local TileLongPress: string = if FFlagLuaAppFeatureTileHapticsFix then "TileLongPress" else "TwoByOneTileLongPress"
local _Color3 = Color3.new(1, 1, 1)
local _Color3_1 = Color3.new(0, 0, 0)
local FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio = FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModule / 100
local FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio = FIntLuaAppTwoByOneTileLogoHeightPercentSquareModule / 100
local FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio = FIntLuaAppTwoByOneTileGradientStartOpacityPercentModule / 100
local FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio = FIntLuaAppTwoByOneTileGradientEndOpacityPercentModule / 100
local XScale = FIntLuaAppTwoByOneTileGradientWidthPercentModule / 100
local config = {
	Default = {
		ctaStyle = nil,
		onCtaActivation = "JoinGame",
		onTileActivation = "OpenEdp"
	},
	Variant1 = {
		ctaStyle = nil,
		onCtaActivation = nil,
		onTileActivation = "JoinGame"
	},
	Variant2 = {
		ctaStyle = "StandardLight",
		onCtaActivation = "OpenEdp",
		onTileActivation = "JoinGame"
	},
	Variant3 = {
		ctaStyle = "OverMedia",
		onCtaActivation = "OpenEdp",
		onTileActivation = "JoinGame"
	}
}

return function(p1)
	-- upvalues: UseNavigateToGameDetailsFunction (copy), UseRoactServiceFunction (copy), RoactNetworking (copy), AppSessionService (copy), UseLocalizationFunction (copy), FFlagLuaAppEnableFlexibleFeatureTileVariants (copy), OmniRecommendationsContentType (copy), UseNavigationFunction (copy), config (copy), UseTokensFunction (copy), ResponsiveModule (copy), FIntLuaAppTwoByOneTileSmallScreenBreakpointModule (copy), ButtonSize (copy), ReactModule (copy), GetTextSizeFunction (copy), FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio (copy), FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio (copy), UseValidTileBadgesFunction (copy), UseTriggerFeedbackFunction (copy), UseOverflowMenuOpenFunction (copy), UseIsHoveredTileFunction (copy), FFlagLuaAppSduiSponsoredTwoByOneTile (copy), SponsoredGamesRecordClickFunction (copy), GameCollectionItemTypes (copy), TwoByOneTileTelemetry (copy), GetAvailableGameTileOverflowMenuItemsFunction (copy), TileLongPress (copy), GetOverflowMenuSignalStoreFunction (copy), SetGamePlaySessionFunction (copy), SessionType (copy), HoverTileCoordinator (copy), UsePlayButtonStateFunction (copy), UseOnPlayButtonCallbackFunction (copy), FFlagLuaAppAdClickoutEventModule (copy), SponsoredTilesTelemetryModule (copy), FFlagLuaAppAdClickoutDeeplink (copy), OpenAdClickoutUrlModule (copy), AppPage (copy), FFlagLuaAppHomeThumbnailPrefetch (copy), ResolveGameTileThumbnailUri (copy), FormatExperienceThumbnailFunction (copy), ImpressionsTagUtility (copy), UseTagAsViewportAutoplayCandidateFunction (copy), FFlagLuaAppTileVideoCandidateOnly (copy), UseTagAsSponsoredAdViewabilityCandidateFunction (copy), FFlagLuaAppSpanTileLayoutSplitModule (copy), HiddenTileContent (copy), TwoByOneTileLayoutModule (copy), NormalizeFontFaceFunction (copy), PlayButton (copy), FFlagLuaAppSponsoredTileFootnoteText (copy), SponsoredFootnoteLabelModule (copy), SpanTileOverflowMenuModule (copy), FFlagLuaAppHomePageFirstImageLoadObserver (copy), XScale (copy), _Color3 (copy), FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio (copy), FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio (copy), _Color3_1 (copy), GameTileThumbnailBadges (copy), FFlagLuaAppSponsoredTileBadgeContentPaddingModule (copy), Image (copy)
	local UseNavigateToGameDetailsResult = UseNavigateToGameDetailsFunction()
	local UseRoactServiceResult = UseRoactServiceFunction(RoactNetworking)
	local UseRoactServiceResult1 = UseRoactServiceFunction(AppSessionService)
	local UseLocalizationResult = UseLocalizationFunction({
		sponsoredText = "Feature.GamePage.Label.Sponsored",
		joinButtonText = "Common.VisitGame.Label.Play"
	})
	local IsContentTypeMatch = if FFlagLuaAppEnableFlexibleFeatureTileVariants then p1.contentType == OmniRecommendationsContentType.AdLink else nil
	local ClickoutUrl = if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch and p1.clickoutUrl ~= "" and p1.ctaText ~= nil and p1.ctaText ~= "" then p1.clickoutUrl else nil
	local UseNavigationResult = if FFlagLuaAppEnableFlexibleFeatureTileVariants then UseNavigationFunction() else nil
	local CtaText = if p1.ctaText then p1.ctaText else UseLocalizationResult.joinButtonText
	local Entry = config[p1.tileVariant] or config.Default
	local NoIsContentTypeMatch: boolean = if FFlagLuaAppEnableFlexibleFeatureTileVariants then p1.ctaText ~= nil and (p1.ctaText ~= "" and (not IsContentTypeMatch or ClickoutUrl ~= nil)) else Entry.onCtaActivation == "OpenEdp"
	local UseTokensResult = UseTokensFunction()
	local _UDim = UDim.new(0, UseTokensResult.Radius.Medium)
	local TitleSmall = nil
	local Small = nil
	local Medium = nil
	local XXSmall = nil
	local Medium1 = nil
	local TitleLarge = nil
	local Size800 = nil
	local BodySmall = nil
	local CaptionSmall = nil
	
	if ResponsiveModule.useResponsive({
		{
			Key = "Smaller",
			maxWidth = FIntLuaAppTwoByOneTileSmallScreenBreakpointModule
		}
	}) == "Smaller" then
		Medium = UseTokensResult.Padding.Medium
		Medium1 = UseTokensResult.Padding.Medium
		TitleLarge = UseTokensResult.Typography.TitleLarge
		BodySmall = UseTokensResult.Typography.BodySmall
		CaptionSmall = UseTokensResult.Typography.CaptionSmall
		XXSmall = UseTokensResult.Gap.XXSmall
		Small = ButtonSize.Small
		Size800 = UseTokensResult.Size.Size_800
		TitleSmall = UseTokensResult.Typography.TitleSmall
	else
		Medium = UseTokensResult.Padding.Large
		Medium1 = UseTokensResult.Padding.Large
		TitleLarge = UseTokensResult.Typography.HeadingMedium
		BodySmall = UseTokensResult.Typography.BodyMedium
		CaptionSmall = UseTokensResult.Typography.CaptionMedium
		XXSmall = UseTokensResult.Gap.XSmall
		Small = ButtonSize.Medium
		Size800 = UseTokensResult.Size.Size_1000
		TitleSmall = UseTokensResult.Typography.TitleMedium
	end
	local ScaledLarge = UseTokensResult.Padding.Large * 4
	local UseMemoResult = ReactModule.useMemo(function(): UDim
		-- upvalues: GetTextSizeFunction (upval), CtaText (copy), TitleSmall (ref), ScaledLarge (copy)
		return UDim.new(0, GetTextSizeFunction(CtaText, TitleSmall.FontSize, TitleSmall.Font, Vector2.new(1e999, 1e999)).X + ScaledLarge)
	end, { CtaText, TitleSmall, ScaledLarge })
	local WhiteColor3 = if FFlagLuaAppEnableFlexibleFeatureTileVariants or Entry.ctaStyle == "StandardLight" then UseTokensResult.Color.Extended.White.White_20.Color3 else UseTokensResult.LightMode.ActionOverMedia.Background.Color3
	local Transparency = if FFlagLuaAppEnableFlexibleFeatureTileVariants or Entry.ctaStyle == "StandardLight" then UseTokensResult.Color.Extended.White.White_20.Transparency else UseTokensResult.LightMode.ActionOverMedia.Background.Transparency
	local Number: number? = tonumber(p1.logoAspectRatio)
	local Number1: number = if Number and Number > 0 then Number else 1
	local FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio1 = if Number1 == 3 then FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio else FIntLuaAppTwoByOneTileLogoHeightPercentSquareModuleRatio
	local UniverseId = if FFlagLuaAppEnableFlexibleFeatureTileVariants then if p1.universeId == "0" then "" else p1.universeId or "" else p1.universeId
	local PlaceId = p1.placeId
	local UseValidTileBadgesResult = UseValidTileBadgesFunction(UniverseId, p1.topicId, p1.badgeOverride)
	local HoverKey = p1.hoverKey
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseTriggerFeedbackResult = UseTriggerFeedbackFunction()
	local UseOverflowMenuOpenResult = UseOverflowMenuOpenFunction(HoverKey)
	local UseIsHoveredTileResult = UseIsHoveredTileFunction(UseRefResult, HoverKey, true)
	local UseRefResult1 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FFlagLuaAppSduiSponsoredTwoByOneTile (upval), SponsoredGamesRecordClickFunction (upval), UseRoactServiceResult (copy)
		if p1.isSponsored and p1.adId and (not FFlagLuaAppSduiSponsoredTwoByOneTile or not p1.disableSponsoredClickRecording) then
			SponsoredGamesRecordClickFunction(UseRoactServiceResult, p1.adId)
		end
	end, {
		UseRoactServiceResult,
		p1.isSponsored,
		p1.adId,
		if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.disableSponsoredClickRecording else nil
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy)
		UseRefResult1.current = false
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: FFlagLuaAppSduiSponsoredTwoByOneTile (upval), p1 (copy), GameCollectionItemTypes (upval), UseNavigateToGameDetailsResult (copy), UniverseId (copy), TwoByOneTileTelemetry (upval)
		if FFlagLuaAppSduiSponsoredTwoByOneTile and p1.onOpenGameDetails then
			p1.onOpenGameDetails()
		else
			UseNavigateToGameDetailsResult(UniverseId, {
				index = p1.index,
				placeIdOverride = p1.placeIdOverride,
				experienceJoinData = {
					launchData = if p1.launchDataOverride then p1.launchDataOverride else nil,
					tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
					nativeAdData = p1.adId
				}
			})
			
			if not FFlagLuaAppSduiSponsoredTwoByOneTile then
				TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
			end
			if p1.reportGameDetailOpened then
				p1.reportGameDetailOpened(p1.index, UniverseId)
			end
		end
		if FFlagLuaAppSduiSponsoredTwoByOneTile then
			TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
		end
	end, {
		UseNavigateToGameDetailsResult, UniverseId, p1.index, p1.placeIdOverride,
		p1.launchDataOverride, p1.reportGameDetailOpened, p1.adId,
		if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.onOpenGameDetails else nil
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy)
		UseStateResult2(true)
		
		if p1.onSelectionGained then
			p1.onSelectionGained()
		end
	end, { p1.onSelectionGained })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy)
		UseStateResult2(false)
		
		if p1.onSelectionLost then
			p1.onSelectionLost()
		end
	end, { p1.onSelectionLost })
	local IsSponsored = p1.isSponsored
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: GetAvailableGameTileOverflowMenuItemsFunction (upval), IsSponsored (copy), p1 (copy), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), IsContentTypeMatch (copy)
		return GetAvailableGameTileOverflowMenuItemsFunction({
			isSponsored = IsSponsored,
			enableSponsoredFeedback = p1.enableSponsoredFeedback,
			enableReportAd = p1.enableReportAd,
			enableReportExperience = if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then nil else p1.enableReportExperience,
			enableExplicitFeedback = if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then nil else p1.enableExplicitFeedback
		})
	end, {
		IsSponsored, p1.enableSponsoredFeedback, p1.enableReportAd,
		p1.enableReportExperience, p1.enableExplicitFeedback,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then IsContentTypeMatch else nil
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), FFlagLuaAppSduiSponsoredTwoByOneTile (upval), p1 (copy), UseMemoResult1 (copy), UseTriggerFeedbackResult (copy), UseOverflowMenuOpenResult (copy), UniverseId (copy), TileLongPress (upval), GetOverflowMenuSignalStoreFunction (upval), HoverKey (copy)
		local Current = UseRefResult1.current
		UseRefResult1.current = true
		
		if FFlagLuaAppSduiSponsoredTwoByOneTile and Current == false and p1.onTouchLongPress then
			p1.onTouchLongPress()
			
			return
		end
		if Current == false and next(UseMemoResult1) ~= nil then
			if UseTriggerFeedbackResult and not UseOverflowMenuOpenResult then
				UseTriggerFeedbackResult(TileLongPress, "Press", p1.appPage or "Unknown", { universeId = UniverseId, sortId = p1.topicId })
			end
			GetOverflowMenuSignalStoreFunction().openMenu(HoverKey)
		end
	end, {
		HoverKey, p1.appPage, p1.topicId, UseTriggerFeedbackResult, UseMemoResult1,
		UseOverflowMenuOpenResult, UniverseId,
		if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.onTouchLongPress else nil
	})
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRoactServiceResult1 (copy), SetGamePlaySessionFunction (upval), SessionType (upval), UseIsHoveredTileResult (copy), HoverTileCoordinator (upval), p1 (copy), PlaceId (copy), UniverseId (copy), GameCollectionItemTypes (upval)
		if UseRoactServiceResult1 then
			SetGamePlaySessionFunction(UseRoactServiceResult1, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
		end
		if UseIsHoveredTileResult then
			HoverTileCoordinator.default:reset()
		end
		if p1.reportExperienceLaunched then
			p1.reportExperienceLaunched({
				placeId = PlaceId,
				universeId = UniverseId,
				adId = p1.adId,
				tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
				placeIdOverride = p1.placeIdOverride,
				launchDataOverride = p1.launchDataOverride
			}, p1.appPage, GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile, GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile, p1.index, p2)
		end
	end, {
		UseRoactServiceResult1, p1.reportExperienceLaunched, PlaceId, UniverseId,
		p1.appPage, p1.index, p1.adId, p1.placeIdOverride, p1.launchDataOverride,
		UseIsHoveredTileResult
	})
	local UsePlayButtonStateResult = UsePlayButtonStateFunction(UseRoactServiceResult, UniverseId)
	local TwoByOneTile = UseOnPlayButtonCallbackFunction(UniverseId, p1.appPage, "TwoByOneTile", nil, "TwoByOneTile", {
		launchData = p1.launchDataOverride,
		tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
		nativeAdData = p1.adId
	}, if p1.placeIdOverride then p1.placeIdOverride else p1.placeId)
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: TwoByOneTileTelemetry (upval), UseResult (copy)
		TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
		TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		UseResult()
	end, { UseResult })
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: TwoByOneTileTelemetry (upval), UseResult (copy), UseResult2 (copy)
		TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		UseResult()
		UseResult2()
	end, { UseResult, UseResult2 })
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: TwoByOneTileTelemetry (upval), TwoByOneTile (copy), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), UsePlayButtonStateResult (copy), UseResult6 (copy)
		TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
		TwoByOneTile(FFlagLuaAppEnableFlexibleFeatureTileVariants and UsePlayButtonStateResult.secondaryPlayButtonState or UsePlayButtonStateResult.playButtonState, UseResult6)
	end, {
		TwoByOneTile,
		UsePlayButtonStateResult.playButtonState,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then UsePlayButtonStateResult.secondaryPlayButtonState else nil,
		UseResult6
	})
	local UseResult10 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then ReactModule.useCallback(function(Detail)
		-- upvalues: p1 (copy), SponsoredGamesRecordClickFunction (upval), UseRoactServiceResult (copy), FFlagLuaAppAdClickoutEventModule (upval), SponsoredTilesTelemetryModule (upval), GameCollectionItemTypes (upval), FFlagLuaAppAdClickoutDeeplink (upval), OpenAdClickoutUrlModule (upval), UseNavigationResult (copy), AppPage (upval)
		if p1.isSponsored and p1.adId then
			SponsoredGamesRecordClickFunction(UseRoactServiceResult, p1.adId)
		end
		if FFlagLuaAppAdClickoutEventModule and p1.adId ~= nil and p1.adId ~= "" then
			SponsoredTilesTelemetryModule.Events.adClickout(p1.adId, GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile, Detail)
		end
		if FFlagLuaAppAdClickoutDeeplink then
			OpenAdClickoutUrlModule(UseNavigationResult, Detail)
			
			return
		else
			UseNavigationResult.navigate(AppPage.GenericWebPage, {
				detail = Detail,
				extraProps = { showDomainAsTitle = true }
			})
		end
	end, {
		UseNavigationResult,
		UseRoactServiceResult,
		p1.isSponsored,
		p1.adId
	}) else nil
	local UseResult11 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then ReactModule.useCallback(function()
		-- upvalues: TwoByOneTileTelemetry (upval), UseResult10 (copy), ClickoutUrl (copy)
		TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
		UseResult10(ClickoutUrl)
	end, { ClickoutUrl, UseResult10 }) else nil
	local UseResult12 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), IsContentTypeMatch (copy), ClickoutUrl (copy), UseIsHoveredTileResult (copy), HoverTileCoordinator (upval), TwoByOneTileTelemetry (upval), UseResult10 (copy), UseResult (copy), UseResult9 (copy), Entry (copy), UseResult2 (copy)
		if UseRefResult1.current then
			UseRefResult1.current = false
			
			return
		end
		if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch and ClickoutUrl == nil then return end
		if UseIsHoveredTileResult then
			HoverTileCoordinator.default:reset()
		end
		if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then
			TwoByOneTileTelemetry.logTwoByOneTileActivated()
			UseResult10(ClickoutUrl)
			
			return
		end
		TwoByOneTileTelemetry.logTwoByOneTileActivated()
		UseResult()
		
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then
			UseResult9()
			
			return
		end
		if Entry.onTileActivation == "OpenEdp" then
			UseResult2()
			
			return
		end
		if Entry.onTileActivation == "JoinGame" then
			UseResult9()
		end
	end, {
		UseIsHoveredTileResult,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else Entry.onTileActivation,
		UseResult2, UseResult9, UseResult,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then IsContentTypeMatch else nil,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then ClickoutUrl else nil,
		if FFlagLuaAppEnableFlexibleFeatureTileVariants then UseResult10 else nil
	})
	local ResolveGameTileThumbnailUriResult = if FFlagLuaAppHomeThumbnailPrefetch then ResolveGameTileThumbnailUri({
		useGridTile = true,
		isEmphasized = true,
		placeId = PlaceId,
		perEntryWideAssetId = p1.wideAssetId,
		topicId = p1.topicId
	}) else FormatExperienceThumbnailFunction(p1.wideAssetId, if FFlagLuaAppEnableFlexibleFeatureTileVariants then PlaceId or "" else PlaceId, true)
	local AgeRatingLabel = p1.ageRatingLabel
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: ImpressionsTagUtility (upval), UseRefResult2 (copy), p1 (copy)
		ImpressionsTagUtility.AddTag(UseRefResult2, p1.impressionsTag, p1.index)
		
		return function()
			-- upvalues: ImpressionsTagUtility (upval), UseRefResult2 (upval), p1 (upval)
			ImpressionsTagUtility.RemoveTag(UseRefResult2, p1.impressionsTag, p1.index)
		end
	end, { p1.impressionsTag, p1.index })
	UseTagAsViewportAutoplayCandidateFunction(UseRefResult2, p1.videoPlaybackContext, not FFlagLuaAppTileVideoCandidateOnly and nil)
	UseTagAsSponsoredAdViewabilityCandidateFunction(UseRefResult2, if p1.isSponsored and p1.adId ~= nil and not p1.isHidden then {
		mediaType = "image",
		encryptedAdTrackingData = p1.adId,
		tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
	} else nil)
	
	if FFlagLuaAppSpanTileLayoutSplitModule then
		if p1.isHidden then
			return ReactModule.createElement(TwoByOneTileLayoutModule, {
				rootSize = if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.rootSize else nil,
				size = p1.size,
				layoutOrder = p1.layoutOrder,
				zIndex = p1.zIndex,
				selectionOrder = p1.SelectionOrder,
				rootRef = UseRefResult2,
				tileRef = UseRefResult,
				hiddenContent = if FFlagLuaAppSduiSponsoredTwoByOneTile and p1.renderHiddenState then p1.renderHiddenState(UseRefResult) else ReactModule.createElement(HiddenTileContent, {
					appPage = p1.appPage,
					collectionId = p1.topicId,
					setGameHidden = p1.setGameHidden,
					universeId = UniverseId,
					parentRef = UseRefResult,
					isSponsored = IsSponsored
				})
			})
		else
			local FootnoteText = p1.footnoteText
			local Inverted: boolean = AgeRatingLabel ~= nil and (AgeRatingLabel ~= "" and not (FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch))
			local IsNotFootnoteTextMatch: boolean = FootnoteText ~= nil and FootnoteText ~= ""
			local CaptionSmall1 = UseTokensResult.Typography.CaptionSmall
			local MutedColor3 = UseTokensResult.DarkMode.Content.Muted.Color3
			local NormalizeFontFaceResult = NormalizeFontFaceFunction(CaptionSmall1.Font)
			
			return ReactModule.createElement(TwoByOneTileLayoutModule, {
				rootSize = if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.rootSize else nil,
				size = p1.size,
				layoutOrder = p1.layoutOrder,
				zIndex = p1.zIndex,
				selectionOrder = p1.SelectionOrder,
				rootRef = UseRefResult2,
				tileRef = UseRefResult,
				onActivated = UseResult12,
				onTouchLongPress = UseResult5,
				onSelectionGained = UseResult3,
				onSelectionLost = UseResult4,
				onGuiStateChanged = UseResult1,
				backgroundImage = ResolveGameTileThumbnailUriResult,
				tileBadges = UseValidTileBadgesResult,
				logoImageAssetId = p1.logoImageAssetId,
				logoAspectRatio = p1.logoAspectRatio,
				headline = p1.headline,
				subtitle = p1.subtitle,
				cta = ReactModule.createElement(ReactModule.Fragment, nil, {
					JoinButtonContainer = not FFlagLuaAppEnableFlexibleFeatureTileVariants and (Entry.onCtaActivation == "JoinGame" and ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Position = UDim2.fromScale(0, 1),
						AnchorPoint = Vector2.new(0, 1)
					}, {
						JoinButton = ReactModule.createElement(PlayButton, {
							eventContext = "TwoByOneTile",
							launchSource = "TwoByOneTile",
							hidePlayableIcon = true,
							preferSecondaryPlayButton = true,
							universeId = UniverseId,
							placeId = if p1.placeIdOverride then p1.placeIdOverride else PlaceId,
							referralSource = p1.appPage,
							playableText = CtaText,
							buttonSize = Small,
							width = UseMemoResult,
							onActivated = UseResult7,
							reportExperienceLaunched = UseResult6,
							experienceJoinData = if p1.launchDataOverride then { launchData = p1.launchDataOverride } else nil
						})
					})),
					ViewGameDetailsButton = NoIsContentTypeMatch and ReactModule.createElement("TextButton", {
						Size = UDim2.new(UseMemoResult.Scale, UseMemoResult.Offset, 0, Size800),
						Position = UDim2.fromScale(0, 1),
						AnchorPoint = Vector2.new(0, 1),
						BackgroundColor3 = WhiteColor3,
						BackgroundTransparency = Transparency,
						Text = CtaText,
						TextColor3 = UseTokensResult.LightMode.ActionOverMedia.Foreground.Color3,
						FontFace = NormalizeFontFaceFunction(TitleSmall.Font),
						TextSize = TitleSmall.FontSize,
						[ReactModule.Event.Activated] = if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then UseResult11 else UseResult8
					}, {
						UICorner = ReactModule.createElement("UICorner", {
							CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
						})
					})
				}),
				footnote = ReactModule.createElement(ReactModule.Fragment, nil, {
					BottomRightLabelStack = if FFlagLuaAppSponsoredTileFootnoteText and (Inverted or IsNotFootnoteTextMatch) then ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1 - UseMemoResult.Scale, -UseMemoResult.Offset - UseTokensResult.Gap.XSmall, 0, 0),
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.fromScale(1, 1)
					}, {
						UIListLayout = ReactModule.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Vertical,
							HorizontalAlignment = Enum.HorizontalAlignment.Right,
							SortOrder = Enum.SortOrder.LayoutOrder
						}),
						MaturityLabel = if Inverted then ReactModule.createElement("TextLabel", {
							BackgroundTransparency = 1,
							LayoutOrder = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = UDim2.new(0, 0, 0, UseTokensResult.Size.Size_400),
							Text = AgeRatingLabel,
							TextSize = CaptionSmall1.FontSize,
							FontFace = Font.new(NormalizeFontFaceResult.Family, Enum.FontWeight.Regular, NormalizeFontFaceResult.Style),
							TextColor3 = MutedColor3,
							TextXAlignment = Enum.TextXAlignment.Right,
							TextTruncate = Enum.TextTruncate.SplitWord
						}) else nil,
						FootnoteLabel = if IsNotFootnoteTextMatch then ReactModule.createElement(SponsoredFootnoteLabelModule, {
							layoutOrder = 2,
							text = FootnoteText,
							textXAlignment = Enum.TextXAlignment.Right,
							maxWidth = UseTokensResult.Size.Size_2500 * 3
						}) else nil
					}) else nil,
					BottomRightLabel = if FFlagLuaAppSponsoredTileFootnoteText or FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then nil else ReactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
						Text = AgeRatingLabel,
						TextSize = CaptionSmall.FontSize,
						FontFace = NormalizeFontFaceFunction(CaptionSmall.Font),
						TextColor3 = UseTokensResult.Color.Extended.Gray.Gray_400.Color3,
						TextXAlignment = Enum.TextXAlignment.Right,
						TextTruncate = Enum.TextTruncate.SplitWord,
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.fromScale(1, 1)
					})
				}),
				overflowMenu = if FFlagLuaAppSduiSponsoredTwoByOneTile and p1.renderOverflowMenu then p1.renderOverflowMenu({
					isHovered = UseIsHoveredTileResult,
					isSelected = UseStateResult,
					menuKey = HoverKey,
					parentRef = UseRefResult
				}) else ReactModule.createElement(SpanTileOverflowMenuModule, {
					zIndex = 4,
					hoverKey = HoverKey,
					parentRef = UseRefResult,
					universeId = UniverseId,
					placeId = PlaceId,
					adId = p1.adId,
					payerName = p1.payerName,
					sponsoredUserCohort = p1.sponsoredUserCohort,
					appPage = p1.appPage,
					topicId = p1.topicId,
					isSponsored = p1.isSponsored,
					contentType = if FFlagLuaAppEnableFlexibleFeatureTileVariants then p1.contentType else nil,
					setGameHidden = p1.setGameHidden or function() end,
					isHovered = UseIsHoveredTileResult,
					isSelected = UseStateResult,
					availableMenuItems = UseMemoResult1
				})
			})
		end
	elseif p1.isHidden then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.rootSize else nil,
			LayoutOrder = p1.layoutOrder,
			ZIndex = p1.zIndex,
			ref = UseRefResult2
		}, {
			TwoByOneTileContainer = ReactModule.createElement("TextButton", {
				BackgroundTransparency = 1,
				Selectable = false,
				Size = p1.size or UDim2.fromScale(1, 1),
				ref = UseRefResult,
				SelectionOrder = p1.SelectionOrder
			}, {
				HiddenTileContent = if FFlagLuaAppSduiSponsoredTwoByOneTile and p1.renderHiddenState then p1.renderHiddenState(UseRefResult) else ReactModule.createElement(HiddenTileContent, {
					appPage = p1.appPage,
					collectionId = p1.topicId,
					setGameHidden = p1.setGameHidden,
					universeId = UniverseId,
					parentRef = UseRefResult,
					isSponsored = IsSponsored
				})
			})
		})
	else
		local FootnoteText = p1.footnoteText
		local Inverted: boolean = AgeRatingLabel ~= nil and (AgeRatingLabel ~= "" and not (FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch))
		local IsNotFootnoteTextMatch: boolean = FootnoteText ~= nil and FootnoteText ~= ""
		local CaptionSmall2 = UseTokensResult.Typography.CaptionSmall
		local MutedColor3 = UseTokensResult.DarkMode.Content.Muted.Color3
		local NormalizeFontFaceResult = NormalizeFontFaceFunction(CaptionSmall2.Font)
		
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = if FFlagLuaAppSduiSponsoredTwoByOneTile then p1.rootSize else nil,
			LayoutOrder = p1.layoutOrder,
			ZIndex = p1.zIndex,
			ref = UseRefResult2
		}, {
			TwoByOneTileContainer = ReactModule.createElement("TextButton", {
				Size = p1.size or UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ref = UseRefResult,
				SelectionOrder = p1.SelectionOrder,
				[ReactModule.Event.TouchLongPress] = UseResult5,
				[ReactModule.Event.Activated] = UseResult12,
				[ReactModule.Event.SelectionGained] = UseResult3,
				[ReactModule.Event.SelectionLost] = UseResult4,
				[ReactModule.Change.GuiState] = UseResult1
			}, {
				BackgroundImage = ReactModule.createElement("ImageLabel", {
					[ReactModule.Tag] = if FFlagLuaAppHomePageFirstImageLoadObserver then "observed-image" else nil,
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Image = ResolveGameTileThumbnailUriResult,
					ScaleType = Enum.ScaleType.Crop,
					ZIndex = 0
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim })
				}),
				GradientOverlayLeft = ReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					ZIndex = 1,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UDim2.new(XScale, 0, 1, 0),
					BackgroundColor3 = _Color3
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim }),
					UIGradientLeft = ReactModule.createElement("UIGradient", {
						Rotation = 0,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio),
							NumberSequenceKeypoint.new(1, FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio)
						}),
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, _Color3_1),
							ColorSequenceKeypoint.new(1, _Color3_1)
						})
					})
				}),
				GradientOverlayBottom = ReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					BorderSizePixel = 0,
					ZIndex = 1,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 0, 1, 0),
					Size = UDim2.new(1, 0, XScale, 0),
					BackgroundColor3 = _Color3
				}, {
					UICorner = ReactModule.createElement("UICorner", { CornerRadius = _UDim }),
					UIGradientBottom = ReactModule.createElement("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, FIntLuaAppTwoByOneTileGradientEndOpacityPercentModuleRatio),
							NumberSequenceKeypoint.new(1, FIntLuaAppTwoByOneTileGradientStartOpacityPercentModuleRatio)
						}),
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, _Color3_1),
							ColorSequenceKeypoint.new(1, _Color3_1)
						})
					})
				}),
				TileBadge = UseValidTileBadgesResult and ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 2,
					Size = UDim2.fromScale(1, 1)
				}, {
					Badge = ReactModule.createElement(GameTileThumbnailBadges, {
						tileBadgesByPosition = UseValidTileBadgesResult,
						padding = if FFlagLuaAppSponsoredTileBadgeContentPaddingModule then Medium else nil
					})
				}),
				ContentOverlay = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 3,
					Size = UDim2.fromScale(1, 1)
				}, {
					UIPadding = ReactModule.createElement("UIPadding", {
						PaddingLeft = UDim.new(0, Medium),
						PaddingRight = UDim.new(0, Medium),
						PaddingTop = UDim.new(0, Medium1),
						PaddingBottom = UDim.new(0, Medium1)
					}),
					Logo = p1.logoImageAssetId and ReactModule.createElement(Image, {
						Position = UDim2.new(1, 0, 0, 0),
						AnchorPoint = Vector2.new(1, 0),
						Image = "rbxassetid://" .. tostring(p1.logoImageAssetId),
						Size = UDim2.new(1, 0, FIntLuaAppTwoByOneTileLogoHeightPercentLandscapeModuleRatio1, 0),
						aspectRatio = Number1
					}),
					HeaderFrame = ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						Position = UDim2.new(0, 0, 0.47, 0),
						AnchorPoint = Vector2.new(0, 0.5)
					}, {
						UIListLayout = ReactModule.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Vertical,
							SortOrder = Enum.SortOrder.LayoutOrder,
							Padding = UDim.new(0, XXSmall)
						}),
						Headline = ReactModule.createElement("TextLabel", {
							LayoutOrder = 1,
							BackgroundTransparency = 1,
							TextWrapped = true,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							Text = p1.headline or "",
							FontFace = NormalizeFontFaceFunction(TitleLarge.Font),
							TextSize = TitleLarge.FontSize,
							TextColor3 = _Color3,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top
						}),
						Subtitle = ReactModule.createElement("TextLabel", {
							LayoutOrder = 2,
							BackgroundTransparency = 1,
							TextWrapped = true,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							Text = p1.subtitle or "",
							FontFace = NormalizeFontFaceFunction(BodySmall.Font),
							TextSize = BodySmall.FontSize,
							TextColor3 = _Color3,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top
						})
					}),
					JoinButtonContainer = not FFlagLuaAppEnableFlexibleFeatureTileVariants and (Entry.onCtaActivation == "JoinGame" and ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.XY,
						Position = UDim2.new(0, 0, 1, 0),
						AnchorPoint = Vector2.new(0, 1)
					}, {
						JoinButton = ReactModule.createElement(PlayButton, {
							eventContext = "TwoByOneTile",
							launchSource = "TwoByOneTile",
							hidePlayableIcon = true,
							preferSecondaryPlayButton = true,
							universeId = UniverseId,
							placeId = if p1.placeIdOverride then p1.placeIdOverride else PlaceId,
							referralSource = p1.appPage,
							playableText = CtaText,
							buttonSize = Small,
							width = UseMemoResult,
							onActivated = UseResult7,
							reportExperienceLaunched = UseResult6,
							experienceJoinData = if p1.launchDataOverride then { launchData = p1.launchDataOverride } else nil
						})
					})),
					ViewGameDetailsButton = NoIsContentTypeMatch and ReactModule.createElement("TextButton", {
						Size = UDim2.new(UseMemoResult.Scale, UseMemoResult.Offset, 0, Size800),
						Position = UDim2.new(0, 0, 1, 0),
						AnchorPoint = Vector2.new(0, 1),
						BackgroundColor3 = WhiteColor3,
						BackgroundTransparency = Transparency,
						Text = CtaText,
						TextColor3 = UseTokensResult.LightMode.ActionOverMedia.Foreground.Color3,
						FontFace = NormalizeFontFaceFunction(TitleSmall.Font),
						TextSize = TitleSmall.FontSize,
						[ReactModule.Event.Activated] = if FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then UseResult11 else UseResult8
					}, {
						UICorner = ReactModule.createElement("UICorner", {
							CornerRadius = UDim.new(0, UseTokensResult.Radius.Medium)
						})
					}),
					BottomRightLabelStack = if FFlagLuaAppSponsoredTileFootnoteText and (Inverted or IsNotFootnoteTextMatch) then ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1 - UseMemoResult.Scale, -UseMemoResult.Offset - UseTokensResult.Gap.XSmall, 0, 0),
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.new(1, 0, 1, 0)
					}, {
						UIListLayout = ReactModule.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Vertical,
							HorizontalAlignment = Enum.HorizontalAlignment.Right,
							SortOrder = Enum.SortOrder.LayoutOrder
						}),
						MaturityLabel = if Inverted then ReactModule.createElement("TextLabel", {
							BackgroundTransparency = 1,
							LayoutOrder = 1,
							AutomaticSize = Enum.AutomaticSize.X,
							Size = UDim2.new(0, 0, 0, UseTokensResult.Size.Size_400),
							Text = AgeRatingLabel,
							TextSize = CaptionSmall2.FontSize,
							FontFace = Font.new(NormalizeFontFaceResult.Family, Enum.FontWeight.Regular, NormalizeFontFaceResult.Style),
							TextColor3 = MutedColor3,
							TextXAlignment = Enum.TextXAlignment.Right,
							TextTruncate = Enum.TextTruncate.SplitWord
						}) else nil,
						FootnoteLabel = if IsNotFootnoteTextMatch then ReactModule.createElement(SponsoredFootnoteLabelModule, {
							layoutOrder = 2,
							text = FootnoteText,
							textXAlignment = Enum.TextXAlignment.Right,
							maxWidth = UseTokensResult.Size.Size_2500 * 3
						}) else nil
					}) else nil,
					BottomRightLabel = if FFlagLuaAppSponsoredTileFootnoteText or FFlagLuaAppEnableFlexibleFeatureTileVariants and IsContentTypeMatch then nil else ReactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						AutomaticSize = Enum.AutomaticSize.X,
						Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
						Text = AgeRatingLabel,
						TextSize = CaptionSmall.FontSize,
						FontFace = NormalizeFontFaceFunction(CaptionSmall.Font),
						TextColor3 = UseTokensResult.Color.Extended.Gray.Gray_400.Color3,
						TextXAlignment = Enum.TextXAlignment.Right,
						TextTruncate = Enum.TextTruncate.SplitWord,
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.new(1, 0, 1, 0)
					})
				}),
				OverflowMenu = if FFlagLuaAppSduiSponsoredTwoByOneTile and p1.renderOverflowMenu then p1.renderOverflowMenu({
					isHovered = UseIsHoveredTileResult,
					isSelected = UseStateResult,
					menuKey = HoverKey,
					parentRef = UseRefResult
				}) else ReactModule.createElement(SpanTileOverflowMenuModule, {
					zIndex = 4,
					hoverKey = HoverKey,
					parentRef = UseRefResult,
					universeId = UniverseId,
					placeId = PlaceId,
					adId = p1.adId,
					payerName = p1.payerName,
					sponsoredUserCohort = p1.sponsoredUserCohort,
					appPage = p1.appPage,
					topicId = p1.topicId,
					isSponsored = p1.isSponsored,
					contentType = if FFlagLuaAppEnableFlexibleFeatureTileVariants then p1.contentType else nil,
					setGameHidden = p1.setGameHidden or function() end,
					isHovered = UseIsHoveredTileResult,
					isSelected = UseStateResult,
					availableMenuItems = UseMemoResult1
				})
			})
		})
	end
end