local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local HttpService = game:GetService("HttpService")
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppEventsModule = require(Parent.RobloxAppEvents)
local GetDeepLinkStoreModule = require(Moments.Stores.GetDeepLinkStore)
local _ = require(Moments.Stores.GetDeepLinkStore.createDeepLinkStore)
local CreateMomentsStoreModule = require(Moments.Stores.GetMomentsStore.createMomentsStore)
local GetImmersiveChromeStoreModule = require(Moments.Stores.GetImmersiveChromeStore)
local FFlagMomentsEmojiSetsApiModule = require(Moments.Flags.FFlagMomentsEmojiSetsApi)
local FFlagMomentsFixDeepLinkRefocusStaleNavigationModule = require(Moments.Flags.FFlagMomentsFixDeepLinkRefocusStaleNavigation)
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local ConsumeEntrySourceModule = require(Moments.Utils.consumeEntrySource)
local LogMomentsLayerExposureFunction = MomentsCommonModule.Utils.logMomentsLayerExposure
local InnerNavigatorModule = require(Moments.Navigation.InnerNavigator)
local MomentSearchProviderModule = require(Moments.Components.MomentSearch.MomentSearchProvider)
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local MomentsHostShellModule = require(Moments.Components.MomentsHostShell)
local _ = require(Moments.MomentsHostContext)
local UseResetTeleportingOnGameLeaveModule = require(Moments.Hooks.useResetTeleportingOnGameLeave)
local GetExperienceDetailsSheetStoreModule = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local MomentsGetMomentsReactionsStoreModule = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local FunnelEventNames = Analytics.FunnelEventNames
local SessionManager = Analytics.SessionManager
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local FireFunnelAnalyticsEventFunction = Analytics.fireFunnelAnalyticsEvent
local MomentsSurfaceLoadManager = MomentsCommonModule.Performance.MomentsSurfaceLoadManager
local UseMomentsGatingFunction = MomentsCommonModule.Hooks.useMomentsGating
local CanRenderNativeMomentsFunction = MomentsCommonModule.canRenderNativeMoments
local MomentsSessionHeartbeats = {}
local FFlagMomentsCreateAvatarPosts = SharedFlagsModule.FFlagMomentsCreateAvatarPosts
local FFlagMomentsAvatarLookTryOn = SharedFlagsModule.FFlagMomentsAvatarLookTryOn
local FFlagMomentsCommentDeepLinks = SharedFlagsModule.FFlagMomentsCommentDeepLinks
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType
local GetActiveRoutesFunction = NavigationModule.getActiveRoutes

local function _(p1)
	return if type(p1) == "string" and p1 ~= "" then p1 elseif type(p1) == "number" then tostring(p1) else nil
end

local function getMomentIdFromLaunchData(LaunchData)
	-- upvalues: HttpService (copy)
	if type(LaunchData) ~= "string" or LaunchData == "" then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), LaunchData (copy)
		return HttpService:JSONDecode(LaunchData)
	end)
	
	if Success and type(Result) == "table" then
		local PostId = Result.postId
		
		return if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil
	else
		return nil
	end
end

local _ = function(FeedItemId)
	-- upvalues: ShareLinkTargetIdType (copy)
	return if FeedItemId == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
end

local function getTargetIdTypeFromLaunchData(LaunchData)
	-- upvalues: HttpService (copy), ShareLinkTargetIdType (copy)
	if type(LaunchData) == "string" and LaunchData ~= "" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), LaunchData (copy)
			return HttpService:JSONDecode(LaunchData)
		end)
		
		return if Success and type(Result) == "table" and Result.targetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
	else
		return nil
	end
end

local function getDeepLinkedMomentIdFromParams(Params)
	-- upvalues: getMomentIdFromLaunchData (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		local PostId1 = if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil
		
		if PostId1 ~= nil then
			return PostId1
		end
		local MomentIdFromLaunchData = getMomentIdFromLaunchData(ExtraProps.launchData)
		
		if MomentIdFromLaunchData ~= nil then
			return MomentIdFromLaunchData
		end
	end
	local PostId = Params.postId
	local PostId2 = if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil
	
	return if PostId2 == nil then getMomentIdFromLaunchData(Params.launchData) else PostId2
end

local function getDeepLinkedMomentTargetIdTypeFromParams(Params)
	-- upvalues: ShareLinkTargetIdType (copy), getMomentIdFromLaunchData (copy), getTargetIdTypeFromLaunchData (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		
		if (if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil) ~= nil then
			return if ExtraProps.targetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
		elseif getMomentIdFromLaunchData(ExtraProps.launchData) ~= nil then
			return (getTargetIdTypeFromLaunchData(ExtraProps.launchData))
		end
	end
	local PostId = Params.postId
	local PostId1 = if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil
	
	return if PostId1 == nil then getTargetIdTypeFromLaunchData(Params.launchData) elseif Params.targetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
end

local function getCommentsTargetFromTable(ExtraProps)
	if type(ExtraProps) == "table" then
		local CommentId = if type(ExtraProps.commentId) == "string" and ExtraProps.commentId ~= "" then ExtraProps.commentId else nil
		
		return if CommentId == nil and ExtraProps.openComments ~= true then nil else { commentId = CommentId }
	else
		return nil
	end
end

local _ = function(p1)
	-- upvalues: HttpService (copy), getCommentsTargetFromTable (copy)
	if type(p1) == "string" and p1 ~= "" then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), p1 (copy)
			return HttpService:JSONDecode(p1)
		end)
		
		return if Success then getCommentsTargetFromTable(Result) else nil
	else
		return nil
	end
end

local function getDeepLinkedCommentsTargetFromParams(Params)
	-- upvalues: getCommentsTargetFromTable (copy), getMomentIdFromLaunchData (copy), HttpService (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		
		if (if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil) ~= nil then
			return (getCommentsTargetFromTable(ExtraProps))
		elseif getMomentIdFromLaunchData(ExtraProps.launchData) ~= nil then
			local LaunchData = ExtraProps.launchData
			
			if type(LaunchData) == "string" and LaunchData ~= "" then
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), LaunchData (copy)
					return HttpService:JSONDecode(LaunchData)
				end)
				
				return if Success then getCommentsTargetFromTable(Result) else nil
			else
				return nil
			end
		end
	end
	local PostId = Params.postId
	
	if (if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil) ~= nil then
		return (getCommentsTargetFromTable(Params))
	end
	local LaunchData1 = Params.launchData
	
	if type(LaunchData1) == "string" and LaunchData1 ~= "" then
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), LaunchData1 (copy)
			return HttpService:JSONDecode(LaunchData1)
		end)
		
		return if Success1 then getCommentsTargetFromTable(Result1) else nil
	else
		return nil
	end
end

local _ = function(p1): string
	return if p1 == nil then "" else `:comments:{p1.commentId or ""}`
end

local function getDeepLinkRequestFromNavigationParams(DangerouslyGetParentResult, p1)
	-- upvalues: FFlagMomentsCommentDeepLinks (copy), getDeepLinkedMomentIdFromParams (copy), getDeepLinkedMomentTargetIdTypeFromParams (copy), getDeepLinkedCommentsTargetFromParams (copy)
	if not DangerouslyGetParentResult or not DangerouslyGetParentResult.getParam then
		return nil
	end
	local config = {
		extraProps = DangerouslyGetParentResult.getParam("extraProps"),
		postId = DangerouslyGetParentResult.getParam("postId"),
		targetIdType = DangerouslyGetParentResult.getParam("targetIdType"),
		launchData = DangerouslyGetParentResult.getParam("launchData"),
		commentId = if FFlagMomentsCommentDeepLinks then DangerouslyGetParentResult.getParam("commentId") else nil,
		openComments = if FFlagMomentsCommentDeepLinks then DangerouslyGetParentResult.getParam("openComments") else nil
	}
	local DeepLinkedMomentIdFromParams = getDeepLinkedMomentIdFromParams(config)
	
	if DeepLinkedMomentIdFromParams == nil then
		return nil
	else
		local DeepLinkedMomentTargetIdTypeFromParams = getDeepLinkedMomentTargetIdTypeFromParams(config)
		local DeepLinkedCommentsTargetFromParams = if FFlagMomentsCommentDeepLinks then getDeepLinkedCommentsTargetFromParams(config) else nil
		
		return {
			momentId = DeepLinkedMomentIdFromParams,
			targetIdType = DeepLinkedMomentTargetIdTypeFromParams,
			commentsTarget = DeepLinkedCommentsTargetFromParams,
			key = `{p1}:params:{tostring(config.extraProps)}:{tostring(config.postId)}:{tostring(config.launchData)}:{DeepLinkedMomentIdFromParams}:{tostring(DeepLinkedMomentTargetIdTypeFromParams)}{if DeepLinkedCommentsTargetFromParams == nil then "" else `:comments:{DeepLinkedCommentsTargetFromParams.commentId or ""}`}`
		}
	end
end

local function getDeepLinkRequestFromNavigationState(State, p2)
	-- upvalues: GetActiveRoutesFunction (copy), getDeepLinkedMomentIdFromParams (copy), getDeepLinkedMomentTargetIdTypeFromParams (copy), FFlagMomentsCommentDeepLinks (copy), getDeepLinkedCommentsTargetFromParams (copy)
	local ActiveRoutes = GetActiveRoutesFunction(State)
	local ActiveRoute = nil
	local DeepLinkedMomentIdFromParams = nil
	
	for i = #ActiveRoutes, 1, -1 do
		ActiveRoute = ActiveRoutes[i]
		DeepLinkedMomentIdFromParams = getDeepLinkedMomentIdFromParams(ActiveRoute.params)
		
		if DeepLinkedMomentIdFromParams ~= nil then
			local DeepLinkedMomentTargetIdTypeFromParams = getDeepLinkedMomentTargetIdTypeFromParams(ActiveRoute.params)
			local DeepLinkedCommentsTargetFromParams = if FFlagMomentsCommentDeepLinks then getDeepLinkedCommentsTargetFromParams(ActiveRoute.params) else nil
			
			return {
				momentId = DeepLinkedMomentIdFromParams,
				targetIdType = DeepLinkedMomentTargetIdTypeFromParams,
				commentsTarget = DeepLinkedCommentsTargetFromParams,
				key = `{p2}:state:{tostring(ActiveRoute.key)}:{tostring(ActiveRoute.params)}:{DeepLinkedMomentIdFromParams}:{tostring(DeepLinkedMomentTargetIdTypeFromParams)}{if DeepLinkedCommentsTargetFromParams == nil then "" else `:comments:{DeepLinkedCommentsTargetFromParams.commentId or ""}`}`
			}
		end
	end
	return nil
end

local function getDeepLinkRequest(Navigation)
	-- upvalues: getDeepLinkRequestFromNavigationParams (copy), getDeepLinkRequestFromNavigationState (copy)
	local DangerouslyGetParentResult = Navigation
	local Count = 0
	local DeepLinkRequestFromNavigationParams = nil
	while DangerouslyGetParentResult ~= nil do
		local Text = tostring(Count)
		DeepLinkRequestFromNavigationParams = getDeepLinkRequestFromNavigationParams(DangerouslyGetParentResult, Text) or getDeepLinkRequestFromNavigationState(DangerouslyGetParentResult.state, Text)
		
		if DeepLinkRequestFromNavigationParams ~= nil then
			return DeepLinkRequestFromNavigationParams
		end
		if not DangerouslyGetParentResult._dangerouslyGetParent then break end
		DangerouslyGetParentResult = DangerouslyGetParentResult._dangerouslyGetParent()
		Count += 1
	end
	return nil
end

local _ = function(p3, p4, p5, p6)
	p3.setDeepLinkedMoment(p4, p5, p6)
end

local function SearchProviderLifecycle(p3)
	-- upvalues: Moments (copy), ReactModule (copy), MomentSearchProviderModule (copy)
	local CreateMomentSearchProviderModule = require(Moments.Components.MomentSearch.createMomentSearchProvider)
	local UseMomentsSessionResult = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession()
	local UseRefResult = ReactModule.useRef(nil)
	
	if p3.provider == nil and UseRefResult.current == nil then
		UseRefResult.current = CreateMomentSearchProviderModule({
			getSessionId = function()
				-- upvalues: UseMomentsSessionResult (copy)
				return UseMomentsSessionResult.getMomentsSessionId(false)
			end
		})
	end
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				UseRefResult.current.dispose()
				UseRefResult.current = nil
			end
		end
	end, {})
	
	return ReactModule.createElement(MomentSearchProviderModule.Provider, { value = p3.provider or UseRefResult.current }, p3.children)
end

local function MomentsTabEntry(Current)
	-- upvalues: ReactModule (copy), CreateMomentsStoreModule (copy), UseResetTeleportingOnGameLeaveModule (copy), getDeepLinkRequest (copy), GetDeepLinkStoreModule (copy), FFlagMomentsCommentDeepLinks (copy), RobloxAppEventsModule (copy), AppPage (copy), ConsumeEntrySourceModule (copy), Moments (copy), LogMomentsLayerExposureFunction (copy), FFlagMomentsEmojiSetsApiModule (copy), MomentsGetMomentsReactionsStoreModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), MomentsSessionHeartbeats (copy), SessionManager (copy), FunnelEventNames (copy), FireFunnelAnalyticsEventFunction (copy), MomentsSurfaceLoadManager (copy), GetExperienceDetailsSheetStoreModule (copy), GetImmersiveChromeStoreModule (copy), RoactNavigationModule (copy), FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (copy), UseMomentsTabIsVisibleModule (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsAvatarLookTryOn (copy), UseMomentsGatingFunction (copy), CanRenderNativeMomentsFunction (copy), MomentsHostShellModule (copy), FFlagMomentsSearchInterfaceModule (copy), SearchProviderLifecycle (copy), InnerNavigatorModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(nil)
	
	if UseRefResult3.current == nil then
		UseRefResult3.current = CreateMomentsStoreModule()
	end
	UseResetTeleportingOnGameLeaveModule()
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef({})
	local DeepLinkRequest = getDeepLinkRequest(Current.navigation)
	local MomentId = if DeepLinkRequest == nil then nil else DeepLinkRequest.momentId
	local Key = if DeepLinkRequest == nil then nil else DeepLinkRequest.key
	
	if MomentId ~= nil and UseRefResult4.current ~= Key then
		GetDeepLinkStoreModule().setDeepLinkedMoment(MomentId, if DeepLinkRequest == nil then nil else DeepLinkRequest.targetIdType, if FFlagMomentsCommentDeepLinks and DeepLinkRequest ~= nil then DeepLinkRequest.commentsTarget else nil)
		UseRefResult4.current = Key
	end
	ReactModule.useEffect(function()
		-- upvalues: MomentId (copy), UseRefResult2 (copy), RobloxAppEventsModule (upval), AppPage (upval)
		if MomentId ~= nil and UseRefResult2.current then
			RobloxAppEventsModule.ReloadPage:fire(AppPage.Moments)
		end
		UseRefResult2.current = true
	end, { Key, MomentId, Current.navigation })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult3 (copy), ConsumeEntrySourceModule (upval), UseRefResult (copy), UseRefResult5 (copy), Moments (upval), LogMomentsLayerExposureFunction (upval), FFlagMomentsEmojiSetsApiModule (upval), MomentsGetMomentsReactionsStoreModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), Analytics (upval), MomentsSessionHeartbeats (upval), SessionManager (upval), FunnelEventNames (upval), FireFunnelAnalyticsEventFunction (upval)
		if UseRefResult1.current then return end
		UseRefResult1.current = true
		local Current = UseRefResult3.current
		local ConsumeEntrySourceModuleResult = ConsumeEntrySourceModule(UseRefResult.current.navigation, UseRefResult5.current)
		Current.resetSession()
		Current.setSessionSource(ConsumeEntrySourceModuleResult)
		
		if require(Moments.Flags.FFlagMomentsCTAIxpEnabled) then
			LogMomentsLayerExposureFunction(require(Moments.Flags.FStringMomentsCTAIxpLayer))
		end
		if require(Moments.Flags.FFlagMomentsCreatorAttributionIxpEnabled) then
			LogMomentsLayerExposureFunction(require(Moments.Flags.FStringMomentsCreatorAttributionIxpLayer))
		end
		if require(Moments.Flags.FFlagMomentsFeedIxpEnabled) then
			LogMomentsLayerExposureFunction(require(Moments.Flags.FStringMomentsFeedIxpLayer))
		end
		if require(Moments.Flags.FFlagMomentsReactionsIxpEnabled) then
			LogMomentsLayerExposureFunction(require(Moments.Flags.FStringMomentsReactionsIxpLayer))
		end
		if require(Moments.Flags.FFlagMomentsSearchIxpEnabled) then
			LogMomentsLayerExposureFunction(require(Moments.Flags.FStringMomentsSearchIxpLayer))
		end
		if FFlagMomentsEmojiSetsApiModule then
			local GetAndFetchEmojiSetsFunction: () -> () = MomentsGetMomentsReactionsStoreModule(false).getAndFetchEmojiSets
			assert(GetAndFetchEmojiSetsFunction ~= nil, "expected getAndFetchEmojiSets when FFlagMomentsEmojiSetsApi is on")
			GetAndFetchEmojiSetsFunction()
		end
		FireAnalyticsEventFunction(EventNames.TapMomentsTab, {
			moments_session_id = Current.getMomentsSessionId(false),
			source = ConsumeEntrySourceModuleResult
		})
		Analytics.reportMomentsSessionStarted(ConsumeEntrySourceModuleResult)
		local MomentsSessionHeartbeat = Analytics.createMomentsSessionHeartbeat()
		MomentsSessionHeartbeats[Current.getMomentsSessionId(false)] = MomentsSessionHeartbeat
		MomentsSessionHeartbeat.start(ConsumeEntrySourceModuleResult)
		FireFunnelAnalyticsEventFunction(FunnelEventNames.FunnelTypes.AppNavigation, FunnelEventNames.AppNavigationSteps.AppLaunched, (SessionManager.startSession(FunnelEventNames.FunnelTypes.AppNavigation)))
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), MomentsSurfaceLoadManager (upval), GetExperienceDetailsSheetStoreModule (upval), UseRefResult3 (copy), FireAnalyticsEventFunction (upval), EventNames (upval), MomentsSessionHeartbeats (upval), Analytics (upval), SessionManager (upval), FunnelEventNames (upval)
		if not UseRefResult1.current then return end
		UseRefResult1.current = false
		MomentsSurfaceLoadManager.abort("blur")
		GetExperienceDetailsSheetStoreModule(false).close()
		local Current = UseRefResult3.current
		FireAnalyticsEventFunction(EventNames.MomentsSessionEnded, {
			moments_session_id = Current.getMomentsSessionId(false),
			source = Current.getSessionSource(false),
			duration_seconds = tostring((math.floor(os.clock() - Current.getSessionStartTime(false))))
		})
		local MomentsSessionId = Current.getMomentsSessionId(false)
		local MomentsSessionHeartbeat = MomentsSessionHeartbeats[MomentsSessionId]
		
		if MomentsSessionHeartbeat then
			MomentsSessionHeartbeat.stop()
			MomentsSessionHeartbeats[MomentsSessionId] = nil
		end
		Analytics.reportMomentsSessionEnded(Current.getSessionSource(false))
		SessionManager.endSession(FunnelEventNames.FunnelTypes.AppNavigation)
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: GetImmersiveChromeStoreModule (upval), UseRefResult (copy)
		GetImmersiveChromeStoreModule(false).setOverlayCovering(false)
		local OnTabFocusedFunction: () -> () = UseRefResult.current.onTabFocused
		
		if OnTabFocusedFunction then
			OnTabFocusedFunction()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UseResult (copy), UseResult2 (copy), UseResult1 (copy), RoactNavigationModule (upval), FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (upval), UseRefResult (copy), getDeepLinkRequest (upval), UseRefResult4 (copy), GetDeepLinkStoreModule (upval), FFlagMomentsCommentDeepLinks (upval), RobloxAppEventsModule (upval), AppPage (upval)
		local Navigation = Current.navigation
		
		if Navigation and Navigation.addListener then
			UseResult()
			UseResult2()
			local AddListenerResult = Navigation.addListener(RoactNavigationModule.Events.DidFocus, function()
				-- upvalues: FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (upval), UseRefResult (upval), Navigation (copy), getDeepLinkRequest (upval), UseRefResult4 (upval), GetDeepLinkStoreModule (upval), FFlagMomentsCommentDeepLinks (upval), RobloxAppEventsModule (upval), AppPage (upval), UseResult (upval), UseResult2 (upval)
				local DeepLinkRequest = getDeepLinkRequest(if FFlagMomentsFixDeepLinkRefocusStaleNavigationModule then UseRefResult.current.navigation else Navigation)
				local IsCurrentMatch: boolean = DeepLinkRequest ~= nil and UseRefResult4.current == DeepLinkRequest.key
				
				if DeepLinkRequest ~= nil and not IsCurrentMatch then
					GetDeepLinkStoreModule().setDeepLinkedMoment(DeepLinkRequest.momentId, DeepLinkRequest.targetIdType, if FFlagMomentsCommentDeepLinks then DeepLinkRequest.commentsTarget else nil)
					UseRefResult4.current = DeepLinkRequest.key
					RobloxAppEventsModule.ReloadPage:fire(AppPage.Moments)
				end
				UseResult()
				UseResult2()
			end)
			local AddListenerResult1 = Navigation.addListener(RoactNavigationModule.Events.WillBlur, function()
				-- upvalues: UseResult1 (upval)
				UseResult1()
			end)
			
			return function()
				-- upvalues: UseResult1 (upval), AddListenerResult (copy), AddListenerResult1 (copy)
				UseResult1()
				AddListenerResult.remove()
				AddListenerResult1.remove()
			end
		else
			UseResult()
			UseResult2()
			
			return function()
				-- upvalues: UseResult1 (upval)
				UseResult1()
			end
		end
	end, { UseResult, UseResult1, UseResult2 })
	local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
	ReactModule.useEffect(function()
		-- upvalues: UseMomentsTabIsVisibleModuleResult (copy), UseResult2 (copy)
		if UseMomentsTabIsVisibleModuleResult then
			UseResult2()
		end
	end, { UseMomentsTabIsVisibleModuleResult, UseResult2 })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Current (copy), GetImmersiveChromeStoreModule (upval), FFlagMomentsCreateAvatarPosts (upval), FFlagMomentsAvatarLookTryOn (upval)
		local OpenProfileFunction = Current.openProfile
		local OpenOwnMomentsFunction = Current.openOwnMoments
		
		return {
			openProfile = if OpenProfileFunction then function(p3)
				-- upvalues: GetImmersiveChromeStoreModule (upval), OpenProfileFunction (copy)
				GetImmersiveChromeStoreModule(false).setOverlayCovering(true)
				OpenProfileFunction(p3)
			end else nil,
			openOwnMoments = if OpenOwnMomentsFunction then function()
				-- upvalues: GetImmersiveChromeStoreModule (upval), OpenOwnMomentsFunction (copy)
				GetImmersiveChromeStoreModule(false).setOverlayCovering(true)
				OpenOwnMomentsFunction()
			end else nil,
			openAvatarMomentsCreation = if FFlagMomentsCreateAvatarPosts then Current.openAvatarMomentsCreation else nil,
			openMomentsFeedReport = Current.openMomentsFeedReport,
			openAvatarLookTryOn = if FFlagMomentsAvatarLookTryOn then Current.openAvatarLookTryOn else nil,
			openMomentCommentReport = Current.openMomentCommentReport,
			openBlockUser = Current.openBlockUser
		}
	end, {
		Current.openProfile, Current.openOwnMoments,
		if FFlagMomentsCreateAvatarPosts then Current.openAvatarMomentsCreation else nil,
		Current.openMomentsFeedReport, Current.openMomentCommentReport,
		Current.openBlockUser,
		if FFlagMomentsAvatarLookTryOn then Current.openAvatarLookTryOn else nil
	})
	
	return if CanRenderNativeMomentsFunction((UseMomentsGatingFunction())) then ReactModule.createElement(MomentsHostShellModule, {
		sessionStore = UseRefResult3.current,
		openProfile = UseMemoResult.openProfile,
		openOwnMoments = UseMemoResult.openOwnMoments,
		openAvatarMomentsCreation = if FFlagMomentsCreateAvatarPosts then UseMemoResult.openAvatarMomentsCreation else nil,
		openMomentsFeedReport = UseMemoResult.openMomentsFeedReport,
		openAvatarLookTryOn = if FFlagMomentsAvatarLookTryOn then UseMemoResult.openAvatarLookTryOn else nil,
		openMomentCommentReport = UseMemoResult.openMomentCommentReport,
		openBlockUser = UseMemoResult.openBlockUser
	}, if FFlagMomentsSearchInterfaceModule then ReactModule.createElement(SearchProviderLifecycle, { provider = Current.searchProvider }, {
		Navigator = ReactModule.createElement(InnerNavigatorModule, { navigation = Current.navigation })
	}) else ReactModule.createElement(InnerNavigatorModule, { navigation = Current.navigation })) else nil
end

local MomentsTabEntryScreen = ReactModule.Component:extend("MomentsTabEntryScreen")

function MomentsTabEntryScreen.render(p3)
	-- upvalues: ReactModule (copy), MomentsTabEntry (copy)
	return ReactModule.createElement(MomentsTabEntry, p3.props)
end

MomentsTabEntryScreen.router = InnerNavigatorModule.router

return MomentsTabEntryScreen