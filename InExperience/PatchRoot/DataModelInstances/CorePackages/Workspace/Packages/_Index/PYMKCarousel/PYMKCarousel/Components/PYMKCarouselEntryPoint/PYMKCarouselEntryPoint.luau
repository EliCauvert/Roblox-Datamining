-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Parent = PYMKCarousel.Parent
local DependenciesModule = require(PYMKCarousel.dependencies)
local React = DependenciesModule.React
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseSelectorFunction = DependenciesModule.Hooks.useSelector
local UseLocalUserIdFunction = RobloxAppHooksModule.useLocalUserId
local SetupFireEventFunction = require(PYMKCarousel.Analytics).setupFireEvent
local GetSessionIdByKeyFunction = DependenciesModule.RoduxAnalytics.Selectors.getSessionIdByKey
local RecommendationSessionIdKey = require(PYMKCarousel.Common.Constants).RECOMMENDATION_SESSION_ID_KEY
local HomepagePYMKCarouselSourceName = require(PYMKCarousel.Common.Constants).HomepagePYMKCarouselSourceName
local PYMKCollectionCarouselModule = require(PYMKCarousel.Components.PYMKCollectionCarousel)
local _ = require(PYMKCarousel.Analytics.AnalyticsTypes)
local _ = require(PYMKCarousel.Common.DirectRecommendationTypes)
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlagsModule.FFlagLuaAppUserSeenCollectionUnifiedFields
local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = SharedFlagsModule.FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = SharedFlagsModule.FFlagProfilePlatformSeededPymk
local FFlagPYMKCarouselSettingsMenuEnabledModule = require(PYMKCarousel.Flags.FFlagPYMKCarouselSettingsMenuEnabled)

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagPymkCarouselExtendProps (copy), UseSelectorFunction (copy), GetSessionIdByKeyFunction (copy), RecommendationSessionIdKey (copy), React (copy), SetupFireEventFunction (copy), HomepagePYMKCarouselSourceName (copy), PYMKCollectionCarouselModule (copy), FFlagLuaAppUserSeenCollectionUnifiedFields (copy), FFlagProfilePlatformSeededPymk (copy), FFlagPYMKCarouselSettingsMenuEnabledModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local RecommendationSessionId = nil
	
	if FFlagLuaAppEnableSduiHomePage then
		RecommendationSessionId = p1.recommendationSessionId
	elseif FFlagPymkCarouselExtendProps then
		RecommendationSessionId = UseSelectorFunction(function(p2)
			-- upvalues: GetSessionIdByKeyFunction (upval), RecommendationSessionIdKey (upval)
			return GetSessionIdByKeyFunction(p2)(RecommendationSessionIdKey)
		end)
		
		if p1.recommendations then
			RecommendationSessionId = p1.recommendationSessionId
		end
	else
		RecommendationSessionId = UseSelectorFunction(function(p2)
			-- upvalues: GetSessionIdByKeyFunction (upval), RecommendationSessionIdKey (upval)
			return GetSessionIdByKeyFunction(p2)(RecommendationSessionIdKey)
		end)
	end
	local UseMemoResult = React.useMemo(function()
		-- upvalues: SetupFireEventFunction (upval), UseLocalUserIdResult (copy), RecommendationSessionId (ref), p1 (copy), FFlagPymkCarouselExtendProps (upval), HomepagePYMKCarouselSourceName (upval)
		return SetupFireEventFunction({
			infoForAllEvents = {
				rowNumber = 1,
				uid = UseLocalUserIdResult,
				recommendationSessionId = RecommendationSessionId,
				sortIndex = p1.sortAnalyticsData.sortIndex,
				sortId = p1.sortAnalyticsData.sortId,
				appPage = p1.sortAnalyticsData.appPage,
				feedRowNumber = p1.sortAnalyticsData.startRow,
				source = if FFlagPymkCarouselExtendProps then if p1.analyticsSurface then p1.analyticsSurface.source else HomepagePYMKCarouselSourceName else nil
			},
			analytics = {
				Diag = p1.diagService,
				EventStream = p1.eventIngestService
			},
			context = if FFlagPymkCarouselExtendProps and p1.analyticsSurface then p1.analyticsSurface.context else nil
		})
	end, {
		UseLocalUserIdResult,
		RecommendationSessionId,
		p1.sortAnalyticsData,
		if FFlagPymkCarouselExtendProps then p1.analyticsSurface else nil
	})
	
	if not UseLocalUserIdResult then
		return nil
	elseif RecommendationSessionId or p1.findFriendsTileEnabled then
		return React.createElement(PYMKCollectionCarouselModule, {
			findFriendsTileEnabled = p1.findFriendsTileEnabled,
			seeAllTileEnabled = p1.seeAllTileEnabled,
			recommendationSessionId = RecommendationSessionId,
			carouselTitle = p1.carouselTitle,
			sideMargin = p1.sideMargin,
			openProfilePeekView = p1.openProfilePeekView,
			showToast = p1.showToast,
			goToAddFriendsPage = p1.goToAddFriendsPage,
			shouldShowContactImporterBadge = p1.shouldShowContactImporterBadge,
			pageContext = p1.pageContext,
			scrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal,
			fireAnalyticsEvent = UseMemoResult,
			appCompositionEnabled = p1.appCompositionEnabled,
			sortAnalyticsData = if FFlagLuaAppUserSeenCollectionUnifiedFields then p1.sortAnalyticsData else nil,
			recommendations = if FFlagPymkCarouselExtendProps or FFlagLuaAppEnableSduiHomePage then p1.recommendations else nil,
			onRecommendationsShown = if FFlagPymkCarouselExtendProps then p1.onRecommendationsShown else nil,
			analyticsSurface = if FFlagPymkCarouselExtendProps then p1.analyticsSurface else nil,
			seedUserDisplayName = if FFlagProfilePlatformSeededPymk then p1.seedUserDisplayName else nil,
			personalizationSettingsSurfaceKey = if FFlagPYMKCarouselSettingsMenuEnabledModule then p1.personalizationSettingsSurfaceKey else nil
		})
	else
		return nil
	end
end