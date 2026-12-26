-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.2ms ]]

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryAvailabilityModule = require(Parent.DiscoveryAvailability)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local PromiseModule = require(Parent.Promise)
local SetPageSessionTimestampFunction = require(Parent.PageSessionRodux).SetPageSessionTimestamp
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local GetSduiServiceDependenciesStoreFunction = SduiCoreSystemModule.getSduiServiceDependenciesStore
local SduiPoolStore = SduiCoreSystemModule.SduiPoolStore
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiParseHelpers = SduiCoreSystemModule.SduiParseHelpers
local OneByTwoTileTelemetry = require(Parent.SponsoredTilesTelemetry).OneByTwoTileTelemetry
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local GetStartupStoreFunction = require(Parent.StartupStore).GetStartupStore
local HomeConstantsModule = require(Home.HomeConstants)
local HomePageFocusedFetchUtilsModule = require(Home.HomePageFocusedFetchUtils)
local HomePageSessionModule = require(Home.HomePageSession)
local HomeOmniFeedCache = require(Parent.DiscoveryUtils).HomeOmniFeedCache
local SduiHomePageCachePayloadModule = require(Home.SduiHomePageCachePayload)
local GetHomePageUrlModule = require(Home.getHomePageUrl)
local BuildHomePageRequestModule = require(Home.buildHomePageRequest)
local BuildHomeFeedStatsModule = require(Home.buildHomeFeedStats)
local MeasureHomeCollectionLayoutModule = require(Home.measureHomeCollectionLayout)
local WriteHomePageSduiPrefetchDescriptorModule = require(Home.writeHomePageSduiPrefetchDescriptor)
local WriteHomePageSduiPrefetchClientCapabilitiesModule = require(Home.writeHomePageSduiPrefetchClientCapabilities)
local PrefetchProtocol = require(Parent.PrefetchProtocol).PrefetchProtocol
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableHomePageSduiPrefetch = SharedFlagsModule.FFlagEnableHomePageSduiPrefetch
local FFlagUseSignalsForStartup = SharedFlagsModule.FFlagUseSignalsForStartup
local FFlagHomePageSduiPrefetchExtendedClientCapabilities = SharedFlagsModule.FFlagHomePageSduiPrefetchExtendedClientCapabilities
local FFlagLuaAppSduiHomePageSupport = SharedFlagsModule.FFlagLuaAppSduiHomePageSupport
local FFlagLuaAppSduiHomeFeedStats = SharedFlagsModule.FFlagLuaAppSduiHomeFeedStats
local FFlagLuaAppSduiHomeTtiMilestones = SharedFlagsModule.FFlagLuaAppSduiHomeTtiMilestones
local FFlagLuaAppAddHasOneByTwoFieldSdui = SharedFlagsModule.FFlagLuaAppAddHasOneByTwoFieldSdui
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui = SharedFlagsModule.FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui

local function resolveRequestIntent(RequestIntent, ForceRefresh) --[[ Line: 88 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HomeConstantsModule (copy)
	return if typeof(RequestIntent) == "string" and RequestIntent ~= "" then RequestIntent elseif ForceRefresh then HomeConstantsModule.RequestIntent.ManualRefresh else HomeConstantsModule.RequestIntent.LogIn
end

local function createHomePageRequestConfig(p1, p2)
	-- upvalues: SduiResponseType (copy), GetHomePageUrlModule (copy), AppPage (copy), SduiApiStorePostConfigContentType (copy), BuildHomePageRequestModule (copy), GetSduiTemplateStoreFunction (copy)
	local HomeApi = p1.homeApi
	
	return {
		enableTemplateCache = true,
		enableStreaming = false,
		allowNoConfigsBuilt = true,
		responseType = SduiResponseType.Protobuf,
		url = GetHomePageUrlModule(),
		surfaceKey = AppPage.Home,
		configKey = p2.configKey,
		loadTimer = p1.pageTimer,
		apiProto = HomeApi.HomePageResponse,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = HomeApi.HomePageRequest,
			body = BuildHomePageRequestModule(HomeApi, {
				sessionId = p2.sessionId,
				topicIds = p2.topicIds,
				requestIntent = p1.requestIntent,
				contextualFeatures = p1.contextualFeatures,
				cachedRobloxComponentToTemplateId = GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage.Home),
				clientCapabilities = p1.clientCapabilities,
				collectionLayout = p1.collectionLayout
			})
		}
	}
end

local function readRequestId(p1) --[[ Line: 133 | Recovered 2 calls inlined by the compiler ]]
	local RequestId = if type(p1) == "table" then p1.request_id else nil
	
	return if RequestId == nil or RequestId == "" then nil else RequestId
end

local function hasOneByTwoInResponse(p1): boolean
	if type(p1) ~= "table" then
		return false
	end
	for _, Value in p1.page_entries or {} do
		local InputData = Value.input_data
		local Value1 = if InputData and InputData.kind then InputData.kind.value else nil
		local ContentPools = if Value1 then Value1.content_pools else nil
		
		if ContentPools then
			for _, ContentPool in ContentPools do
				for _, Value11 in ContentPool.items or {} do
					local Layout = Value11.layout
					local ColSpan = if Layout then Layout.col_span or 1 else nil
					
					if Layout and Layout.row_span == 2 and ColSpan == 1 then
						return true
					end
				end
			end
		end
	end
	return false
end

local function readFriendRecommendations(p2)
	-- upvalues: FriendRecommendations (copy)
	local HydrationData = if type(p2) == "table" then p2.hydration_data else nil
	local FriendRecommendation = if type(HydrationData) == "table" then HydrationData.friend_recommendation else nil
	
	return if type(FriendRecommendation) == "table" then FriendRecommendations.mapFromProto(FriendRecommendation) else {}
end

local SduiPoolStore1 = nil

local function registerOneByTwoTileFunnelListener()
	-- upvalues: SduiPoolStore1 (ref), SduiPoolStore (copy), HomeConstantsModule (copy), OneByTwoTileTelemetry (copy)
	SduiPoolStore1 = SduiPoolStore.getSduiPoolStore(HomeConstantsModule.ConfigKey)
	SduiPoolStore1.setOneByTwoTileFunnelListener({
		onPlaced = OneByTwoTileTelemetry.logOneByTwoTilePlaced,
		onSkipped = OneByTwoTileTelemetry.logOneByTwoTileSkipped
	})
end

local function logOneByTwoTileResponseReceivedFromDecodedResponse(p2)
	-- upvalues: SduiCoreSystemModule (copy), OneByTwoTileTelemetry (copy)
	if type(p2) ~= "table" then return end
	for _, Value in p2.page_entries or {} do
		local Value1 = Value.input_data and (Value.input_data.kind and Value.input_data.kind.value)
		local ContentPools = Value1 and Value1.content_pools
		
		if ContentPools then
			for _, Value11 in SduiCoreSystemModule.getOneByTwoTileFlowIdsFromPools(ContentPools) do
				OneByTwoTileTelemetry.logOneByTwoTileResponseReceived({
					componentType = "OneByTwoTile",
					isSdui = true,
					oneByTwoTileFlowId = Value11.oneByTwoTileFlowId,
					contentType = Value11.contentType,
					adId = Value11.adId,
					alignmentType = Value11.alignmentType
				})
			end
		end
	end
end

local function commitHomeSession(_, p3)
	-- upvalues: HomePageSessionModule (copy), GetSduiServiceDependenciesStoreFunction (copy), AppPage (copy), SetPageSessionTimestampFunction (copy), readRequestId (copy)
	if HomePageSessionModule:Commit(readRequestId(p3)) then
		local Dependencies = GetSduiServiceDependenciesStoreFunction().getDependencies(AppPage.Home)
		assert(Dependencies, "dependencies is nil")
		Dependencies.dispatch(SetPageSessionTimestampFunction(AppPage.Home))
	end
end

local function setHomePageDataSource(Str) --[[ Line: 222 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: DiscoveryAvailabilityModule (copy)
	DiscoveryAvailabilityModule.Signals.getCacheStore().setHomePageDataSource(Str)
end

local function isServingCachedHomePage(): boolean
	-- upvalues: DiscoveryAvailabilityModule (copy)
	return DiscoveryAvailabilityModule.Signals.getCacheStore().getHomePageDataSource(false) == "Cache"
end

local Count = 0
local v1 = nil
local GetResult = nil

local function setHomePageDataStatuses(Status)
	-- upvalues: FFlagUseSignalsForStartup (copy), GetStartupStoreFunction (copy), GetSduiServiceDependenciesStoreFunction (copy), AppPage (copy)
	if FFlagUseSignalsForStartup then
		GetStartupStoreFunction(false).setHomePageDataStatus(Status)
		GetStartupStoreFunction(false).setFetchHomePageDataStatusAll(Status)
		
		return
	end
	local Dependencies = GetSduiServiceDependenciesStoreFunction().getDependencies(AppPage.Home)
	
	if Dependencies ~= nil then
		Dependencies.dispatch({ type = "SetHomePageDataStatus", status = Status })
		Dependencies.dispatch({ type = "SetFetchHomePageDataStatusAll", status = Status })
	end
end

local function fetchHomePage(PageTimer, p3)
	-- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (copy), SduiPoolStore1 (ref), SduiPoolStore (copy), HomeConstantsModule (copy), OneByTwoTileTelemetry (copy), GetSduiApiStoreFunction (copy), FFlagLuaAppSduiHomeTtiMilestones (copy), Count (ref), v1 (ref), LoggingProtocolModule (copy), setHomePageDataStatuses (copy), RetrievalStatus (copy), FFlagEnableHomePageSduiPrefetch (copy), HomePageSessionModule (copy), PrefetchProtocol (copy), GetResult (ref), Parent (copy), SduiCapabilities (copy), MeasureHomeCollectionLayoutModule (copy), HomePageFocusedFetchUtilsModule (copy), PromiseModule (copy), createHomePageRequestConfig (copy), SduiSharedUtilitiesModule (copy), FFlagLuaAppSduiHomePageSupport (copy), FriendRecommendations (copy), readFriendRecommendations (copy), commitHomeSession (copy), FFlagLuaAppSduiHomeFeedStats (copy), SduiLogger (copy), BuildHomeFeedStatsModule (copy), AppPage (copy), FFlagLuaAppAddHasOneByTwoFieldSdui (copy), hasOneByTwoInResponse (copy), logOneByTwoTileResponseReceivedFromDecodedResponse (copy), SduiErrors (copy), SduiParseHelpers (copy), SduiHomePageCachePayloadModule (copy), HomeOmniFeedCache (copy), DiscoveryAvailabilityModule (copy), FFlagHomePageSduiPrefetchExtendedClientCapabilities (copy), WriteHomePageSduiPrefetchClientCapabilitiesModule (copy), WriteHomePageSduiPrefetchDescriptorModule (copy), fetchHomePage (copy), resolveRequestIntent (copy), readRequestId (copy), setHomePageDataSource (copy)
	if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
		SduiPoolStore1 = SduiPoolStore.getSduiPoolStore(HomeConstantsModule.ConfigKey)
		SduiPoolStore1.setOneByTwoTileFunnelListener({
			onPlaced = OneByTwoTileTelemetry.logOneByTwoTilePlaced,
			onSkipped = OneByTwoTileTelemetry.logOneByTwoTileSkipped
		})
	end
	local ConfigKey = HomeConstantsModule.ConfigKey
	local SduiApiStore = GetSduiApiStoreFunction()
	local ForceRefresh = if p3 then p3.forceRefresh else nil
	local ContextualFeatures = if p3 then p3.contextualFeatures else nil
	local RequestIntent = if p3 then p3.requestIntent else nil
	local ResolveRequestIntentResult = resolveRequestIntent(RequestIntent, ForceRefresh)
	local FocusedRefresh = if p3 then p3.focusedRefresh else nil
	local _, Data2 = SduiApiStore.getData(ConfigKey)
	local NoFocusedRefresh: boolean = if ForceRefresh then not SduiApiStore.isInFlight(ConfigKey) and not FocusedRefresh else Data2 and (not SduiApiStore.isInFlight(ConfigKey) and not FocusedRefresh)
	local NoFocusedRefresh1: boolean = FFlagLuaAppSduiHomeTtiMilestones and (p3 ~= nil and (p3.logLaunchTtiMilestones == true and NoFocusedRefresh))
	local v2: number? = nil
	
	if FFlagLuaAppSduiHomeTtiMilestones and NoFocusedRefresh1 then
		Count += 1
		v2 = Count
		v1 = v2
		LoggingProtocolModule.default:logEventOnce("fetch_homepage_data_begin")
	end
	if NoFocusedRefresh then
		setHomePageDataStatuses(RetrievalStatus.Fetching)
		local AdoptResult = false
		
		if FFlagEnableHomePageSduiPrefetch and HomePageSessionModule:GetCommitted() == nil then
			local PopPendingPrefetchGuidResult = PrefetchProtocol.default:popPendingPrefetchGuid()
			
			if PopPendingPrefetchGuidResult ~= nil then
				AdoptResult = HomePageSessionModule:Adopt(PopPendingPrefetchGuidResult)
			end
		end
		if not AdoptResult then
			HomePageSessionModule:Refresh()
		end
	end
	if FFlagLuaAppSduiHomeTtiMilestones and NoFocusedRefresh1 then
		GetResult = HomePageSessionModule:Get()
	end
	local HomePage = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
	local EnabledCapabilityNumbersWithoutExtendedMarker = SduiCapabilities.getEnabledCapabilityNumbersWithoutExtendedMarker()
	local ClientCapabilities = SduiCapabilities.buildClientCapabilities()
	local Data = {
		pageTimer = PageTimer,
		homeApi = HomePage,
		requestIntent = ResolveRequestIntentResult,
		contextualFeatures = ContextualFeatures,
		clientCapabilities = ClientCapabilities,
		collectionLayout = if FFlagEnableHomePageSduiPrefetch then MeasureHomeCollectionLayoutModule() else nil
	}
	local RegisterResult = if FocusedRefresh then HomePageFocusedFetchUtilsModule.register(FocusedRefresh) else nil
	
	if FocusedRefresh and RegisterResult == nil then
		return PromiseModule.resolve(false), ConfigKey
	end
	local GetResult1 = if FFlagLuaAppSduiHomeTtiMilestones then HomePageSessionModule:Get() else nil
	local HomePageRequestConfig = createHomePageRequestConfig(Data, {
		configKey = ConfigKey,
		sessionId = if FFlagLuaAppSduiHomeTtiMilestones then GetResult1 else HomePageSessionModule:Get(),
		topicIds = if FocusedRefresh then { FocusedRefresh.topicId } else nil
	})
	HomePageRequestConfig.mergeStrategy = SduiSharedUtilitiesModule.streamingFeedMergeStrategy
	
	if RegisterResult then
		HomePageFocusedFetchUtilsModule.applyToRequestConfig(HomePageRequestConfig, RegisterResult)
	end
	if RegisterResult == nil then
		function HomePageRequestConfig.onSuccess(p4, p5)
			-- upvalues: FFlagLuaAppSduiHomePageSupport (upval), FriendRecommendations (upval), readFriendRecommendations (upval), commitHomeSession (upval), FFlagLuaAppSduiHomeFeedStats (upval), SduiLogger (upval), BuildHomeFeedStatsModule (upval), AppPage (upval), FFlagLuaAppAddHasOneByTwoFieldSdui (upval), hasOneByTwoInResponse (upval), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval), logOneByTwoTileResponseReceivedFromDecodedResponse (upval), SduiErrors (upval), SduiParseHelpers (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval), FFlagLuaAppSduiHomeTtiMilestones (upval), v1 (upval), GetResult (upval), GetResult1 (copy), LoggingProtocolModule (upval), SduiHomePageCachePayloadModule (upval), HomeOmniFeedCache (upval), DiscoveryAvailabilityModule (upval), FFlagEnableHomePageSduiPrefetch (upval), FFlagHomePageSduiPrefetchExtendedClientCapabilities (upval), WriteHomePageSduiPrefetchClientCapabilitiesModule (upval), ClientCapabilities (copy), WriteHomePageSduiPrefetchDescriptorModule (upval), EnabledCapabilityNumbersWithoutExtendedMarker (copy), readRequestId (upval), setHomePageDataSource (upval)
			if FFlagLuaAppSduiHomePageSupport then
				FriendRecommendations.getStore().replaceFriendRecommendations((readFriendRecommendations(p5)))
			end
			commitHomeSession(p4, p5)
			
			if FFlagLuaAppSduiHomeFeedStats then
				local ReportSduiV2FeedStatsFunction: (any, any, any, any, any) -> () = SduiLogger.reportSduiV2FeedStats
				local HomeFeedStatsModule = BuildHomeFeedStatsModule(p5)
				local Home = AppPage.Home
				ReportSduiV2FeedStatsFunction(HomeFeedStatsModule, Home, readRequestId(p5), nil, if FFlagLuaAppAddHasOneByTwoFieldSdui then hasOneByTwoInResponse(p5) else nil)
			end
			if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
				local Success, Result = pcall(function()
					-- upvalues: logOneByTwoTileResponseReceivedFromDecodedResponse (upval), p5 (copy)
					logOneByTwoTileResponseReceivedFromDecodedResponse(p5)
					
					return nil
				end)
				
				if not Success then
					SduiLogger.reportError(SduiErrors.SduiErrorType.CodeError, {
						name = "OneByTwoTileResponseReceived",
						message = SduiParseHelpers.stringifyValue(Result)
					}, AppPage.Home)
				end
			end
			setHomePageDataStatuses(RetrievalStatus.Done)
			
			if FFlagLuaAppSduiHomeTtiMilestones and v1 ~= nil and GetResult == GetResult1 then
				v1 = nil
				GetResult = nil
				LoggingProtocolModule.default:logEventOnce("fetch_homepage_data_end")
			end
			if p5 then
				task.defer(function()
					-- upvalues: SduiHomePageCachePayloadModule (upval), p5 (copy), HomeOmniFeedCache (upval)
					local SduiHomePageCachePayload = SduiHomePageCachePayloadModule.buildSduiHomePageCachePayload(p5)
					
					if SduiHomePageCachePayload then
						HomeOmniFeedCache.cacheSduiHomePageData(SduiHomePageCachePayloadModule.serializeSduiHomePageCache(SduiHomePageCachePayload))
					end
				end)
				setHomePageDataSource("API")
			end
			if FFlagEnableHomePageSduiPrefetch then
				if FFlagHomePageSduiPrefetchExtendedClientCapabilities then
					WriteHomePageSduiPrefetchClientCapabilitiesModule(ClientCapabilities)
					
					return
				end
				WriteHomePageSduiPrefetchDescriptorModule(EnabledCapabilityNumbersWithoutExtendedMarker)
			end
		end
		
		HomePageRequestConfig.recoverFromError = {
			getDecodedResponse = function()
				-- upvalues: SduiHomePageCachePayloadModule (upval), HomeOmniFeedCache (upval)
				return SduiHomePageCachePayloadModule.deserializeSduiHomePageCache(HomeOmniFeedCache.getCachedSduiHomePageData())
			end,
			onApplied = function()
				-- upvalues: DiscoveryAvailabilityModule (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval), FFlagLuaAppSduiHomeTtiMilestones (upval), v1 (upval), GetResult (upval), GetResult1 (copy), LoggingProtocolModule (upval), setHomePageDataSource (upval)
				setHomePageDataSource("Cache")
				setHomePageDataStatuses(RetrievalStatus.Done)
				
				if FFlagLuaAppSduiHomeTtiMilestones and v1 ~= nil and GetResult == GetResult1 then
					v1 = nil
					GetResult = nil
					LoggingProtocolModule.default:logEventOnce("fetch_homepage_data_end")
				end
			end
		}
		
		function HomePageRequestConfig.refresh(PageTimer)
			-- upvalues: fetchHomePage (upval), ContextualFeatures (copy)
			return (fetchHomePage(PageTimer, {
				forceRefresh = true,
				contextualFeatures = ContextualFeatures
			}))
		end
	end
	local IfNeeded = SduiApiStore.fetchIfNeeded(HomePageRequestConfig, if RegisterResult then true else ForceRefresh)
	
	if FFlagLuaAppSduiHomeTtiMilestones and v2 ~= nil and IfNeeded then
		IfNeeded = IfNeeded:andThen(function(Result)
			-- upvalues: v1 (upval), v2 (ref), GetResult (upval)
			task.defer(function()
				-- upvalues: v1 (upval), v2 (upval), GetResult (upval)
				if v1 == v2 then
					v1 = nil
					GetResult = nil
				end
			end)
			
			return Result
		end)
	end
	if RegisterResult then
		return HomePageFocusedFetchUtilsModule.resolve(IfNeeded, RegisterResult), ConfigKey
	end
	if IfNeeded then
		IfNeeded = IfNeeded:catch(function(_)
			-- upvalues: FFlagLuaAppSduiHomeTtiMilestones (upval), v2 (ref), v1 (upval), GetResult (upval), DiscoveryAvailabilityModule (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval)
			if FFlagLuaAppSduiHomeTtiMilestones and v2 ~= nil and v1 == v2 then
				v1 = nil
				GetResult = nil
			end
			if DiscoveryAvailabilityModule.Signals.getCacheStore().getHomePageDataSource(false) ~= "Cache" then
				setHomePageDataStatuses(RetrievalStatus.Failed)
			end
		end)
	end
	return IfNeeded, ConfigKey
end

return fetchHomePage