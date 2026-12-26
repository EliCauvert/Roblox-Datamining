-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local PYMKCarouselModule = require(Parent.PYMKCarousel)
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local PymkNavigationBridgeModule = require(SocialServerDrivenUi.System.PymkNavigationBridge)
local NormalizeDirectRecommendationsModule = require(SocialServerDrivenUi.Common.normalizeDirectRecommendations)
local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = SharedFlagsModule.FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = SharedFlagsModule.FFlagProfilePlatformSeededPymk
local T = {}

local function readRecommendationHydration(Items, Store, p1)
	local DataResults = {}
	
	for _, Item in Items do
		local DataResult = Store.getFriendRecommendation(Item.id).data(p1)
		
		if DataResult then
			DataResults[Item.id] = DataResult
		end
	end
	return DataResults
end

return function(p2)
	-- upvalues: T (copy), SduiCoreSystemModule (copy), FFlagPymkCarouselExtendProps (copy), FriendRecommendations (copy), ReactModule (copy), SignalsModule (copy), NormalizeDirectRecommendationsModule (copy), readRecommendationHydration (copy), SignalsReactModule (copy), PymkNavigationBridgeModule (copy), SetCurrentToastMessageFunction (copy), AppPage (copy), PYMKCarouselModule (copy), FFlagLuaAppEnableSduiHomePage (copy), FFlagProfilePlatformSeededPymk (copy)
	local Items = p2.items or T
	local Dependencies = p2.sduiContext.dependencies
	local Number: number = tonumber(SduiCoreSystemModule.findAnalyticsField("collectionPosition", p2.analyticsContext.analyticsData or {}, -1)) or -1
	local StartRow = p2.startRow or -1
	local Store = if FFlagPymkCarouselExtendProps then FriendRecommendations.getStore(p2.sduiContext.configKey) else FriendRecommendations.getStore()
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), NormalizeDirectRecommendationsModule (upval), Items (copy), readRecommendationHydration (upval), Store (copy)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: NormalizeDirectRecommendationsModule (upval), Items (upval), readRecommendationHydration (upval), Store (upval)
			return NormalizeDirectRecommendationsModule(Items, (readRecommendationHydration(Items, Store, p3)))
		end)
	end, { Items, Store })))
	
	return ReactModule.createElement(PYMKCarouselModule.PYMKCarouselEntryPoint, {
		key = p2.recommendationRequestId,
		carouselTitle = p2.title or "",
		recommendations = if FFlagPymkCarouselExtendProps then if FFlagLuaAppEnableSduiHomePage or p2.sduiContext.appPage ~= AppPage.Home then UseSignalStateResult else nil else UseSignalStateResult,
		recommendationSessionId = p2.recommendationRequestId,
		openProfilePeekView = ReactModule.useCallback(function(p3, p4)
			-- upvalues: PymkNavigationBridgeModule (upval)
			PymkNavigationBridgeModule.requestOpenProfile(p3, p4)
		end, {}),
		showToast = ReactModule.useCallback(function(ToastMessage)
			-- upvalues: Dependencies (copy), SetCurrentToastMessageFunction (upval)
			Dependencies.dispatch(SetCurrentToastMessageFunction({ toastMessage = ToastMessage }))
		end, { Dependencies.dispatch }),
		goToAddFriendsPage = ReactModule.useCallback(function(_)
			-- upvalues: Dependencies (copy), AppPage (upval)
			Dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
		end, { Dependencies.getNavigation }),
		pageContext = p2.sduiContext.appPage,
		scrollViewPositionChangedSignal = p2.scrollViewPositionChangedSignal,
		sortAnalyticsData = ReactModule.useMemo(function()
			-- upvalues: Number (copy), p2 (copy), StartRow (copy)
			return {
				sortIndex = Number,
				appPage = p2.sduiContext.appPage,
				sortId = p2.sortId,
				startRow = StartRow
			}
		end, { Number, p2.sduiContext.appPage, p2.sortId, StartRow }),
		diagService = Dependencies.appAnalytics.Diag,
		eventIngestService = Dependencies.eventIngest,
		appCompositionEnabled = p2.sduiContext.appCompositionEnabled,
		onRecommendationsShown = if FFlagPymkCarouselExtendProps then p2.onRecommendationsShown else nil,
		analyticsSurface = if FFlagPymkCarouselExtendProps then p2.analyticsSurface else nil,
		seedUserDisplayName = if FFlagProfilePlatformSeededPymk then p2.seedUserDisplayName else nil
	})
end