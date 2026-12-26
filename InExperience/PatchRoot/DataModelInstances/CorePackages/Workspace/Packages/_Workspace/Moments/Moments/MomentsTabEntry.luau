-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.8ms ]]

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

local function normalizeDeepLinkedMomentId(PostId) --[[ Line: 100 | Recovered 7 calls inlined by the compiler ]]
	return if type(PostId) == "string" and PostId ~= "" then PostId elseif type(PostId) == "number" then tostring(PostId) else nil
end

local function getMomentIdFromLaunchData(LaunchData)
	-- upvalues: HttpService (copy), normalizeDeepLinkedMomentId (copy)
	if type(LaunchData) ~= "string" or LaunchData == "" then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), LaunchData (copy)
		return HttpService:JSONDecode(LaunchData)
	end)
	
	if Success and type(Result) == "table" then
		local PostId = Result.postId
		
		return normalizeDeepLinkedMomentId(PostId)
	else
		return nil
	end
end

local function normalizeTargetIdType(TargetIdType) --[[ Line: 124 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ShareLinkTargetIdType (copy)
	return if TargetIdType == ShareLinkTargetIdType.FeedItemId then ShareLinkTargetIdType.FeedItemId else nil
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
	-- upvalues: getMomentIdFromLaunchData (copy), normalizeDeepLinkedMomentId (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		local NormalizeDeepLinkedMomentIdResult = normalizeDeepLinkedMomentId(PostId)
		
		if NormalizeDeepLinkedMomentIdResult ~= nil then
			return NormalizeDeepLinkedMomentIdResult
		end
		local MomentIdFromLaunchData = getMomentIdFromLaunchData(ExtraProps.launchData)
		
		if MomentIdFromLaunchData ~= nil then
			return MomentIdFromLaunchData
		end
	end
	local PostId = Params.postId
	local NormalizeDeepLinkedMomentIdResult1 = normalizeDeepLinkedMomentId(PostId)
	
	return if NormalizeDeepLinkedMomentIdResult1 == nil then getMomentIdFromLaunchData(Params.launchData) else NormalizeDeepLinkedMomentIdResult1
end

local function getDeepLinkedMomentTargetIdTypeFromParams(Params)
	-- upvalues: ShareLinkTargetIdType (copy), getMomentIdFromLaunchData (copy), getTargetIdTypeFromLaunchData (copy), normalizeDeepLinkedMomentId (copy), normalizeTargetIdType (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		
		if normalizeDeepLinkedMomentId(PostId) ~= nil then
			return normalizeTargetIdType(ExtraProps.targetIdType)
		elseif getMomentIdFromLaunchData(ExtraProps.launchData) ~= nil then
			return (getTargetIdTypeFromLaunchData(ExtraProps.launchData))
		end
	end
	local PostId = Params.postId
	local NormalizeDeepLinkedMomentIdResult = normalizeDeepLinkedMomentId(PostId)
	
	return if NormalizeDeepLinkedMomentIdResult == nil then getTargetIdTypeFromLaunchData(Params.launchData) else normalizeTargetIdType(Params.targetIdType)
end

local function getCommentsTargetFromTable(ExtraProps)
	if type(ExtraProps) == "table" then
		local CommentId = if type(ExtraProps.commentId) == "string" and ExtraProps.commentId ~= "" then ExtraProps.commentId else nil
		
		return if CommentId == nil and ExtraProps.openComments ~= true then nil else { commentId = CommentId }
	else
		return nil
	end
end

local function getCommentsTargetFromLaunchData(p1)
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
	-- upvalues: getCommentsTargetFromTable (copy), getMomentIdFromLaunchData (copy), HttpService (copy), normalizeDeepLinkedMomentId (copy)
	if type(Params) ~= "table" then
		return nil
	end
	local ExtraProps = Params.extraProps
	
	if type(ExtraProps) == "table" then
		local PostId = ExtraProps.postId
		
		if normalizeDeepLinkedMomentId(PostId) ~= nil then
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
	
	if normalizeDeepLinkedMomentId(PostId) ~= nil then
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

local function getCommentsTargetKey(CommentsTarget): string --[[ Line: 239 | Recovered 2 calls inlined by the compiler ]]
	return if CommentsTarget == nil then "" else `:comments:{CommentsTarget.commentId or ""}`
end

local function getDeepLinkRequestFromNavigationParams(DangerouslyGetParentResult, Str)
	-- upvalues: FFlagMomentsCommentDeepLinks (copy), getDeepLinkedMomentIdFromParams (copy), getDeepLinkedMomentTargetIdTypeFromParams (copy), getDeepLinkedCommentsTargetFromParams (copy), getCommentsTargetKey (copy)
	if not DangerouslyGetParentResult or not DangerouslyGetParentResult.getParam then
		return nil
	end
	local Data = {
		extraProps = DangerouslyGetParentResult.getParam("extraProps"),
		postId = DangerouslyGetParentResult.getParam("postId"),
		targetIdType = DangerouslyGetParentResult.getParam("targetIdType"),
		launchData = DangerouslyGetParentResult.getParam("launchData"),
		commentId = if FFlagMomentsCommentDeepLinks then DangerouslyGetParentResult.getParam("commentId") else nil,
		openComments = if FFlagMomentsCommentDeepLinks then DangerouslyGetParentResult.getParam("openComments") else nil
	}
	local DeepLinkedMomentIdFromParams = getDeepLinkedMomentIdFromParams(Data)
	
	if DeepLinkedMomentIdFromParams == nil then
		return nil
	else
		local DeepLinkedMomentTargetIdTypeFromParams = getDeepLinkedMomentTargetIdTypeFromParams(Data)
		local DeepLinkedCommentsTargetFromParams = if FFlagMomentsCommentDeepLinks then getDeepLinkedCommentsTargetFromParams(Data) else nil
		
		return {
			momentId = DeepLinkedMomentIdFromParams,
			targetIdType = DeepLinkedMomentTargetIdTypeFromParams,
			commentsTarget = DeepLinkedCommentsTargetFromParams,
			key = `{Str}:params:{tostring(Data.extraProps)}:{tostring(Data.postId)}:{tostring(Data.launchData)}:{DeepLinkedMomentIdFromParams}:{tostring(DeepLinkedMomentTargetIdTypeFromParams)}{getCommentsTargetKey(DeepLinkedCommentsTargetFromParams)}`
		}
	end
end

local function getDeepLinkRequestFromNavigationState(State, Str)
	-- upvalues: GetActiveRoutesFunction (copy), getDeepLinkedMomentIdFromParams (copy), getDeepLinkedMomentTargetIdTypeFromParams (copy), FFlagMomentsCommentDeepLinks (copy), getDeepLinkedCommentsTargetFromParams (copy), getCommentsTargetKey (copy)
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
				key = `{Str}:state:{tostring(ActiveRoute.key)}:{tostring(ActiveRoute.params)}:{DeepLinkedMomentIdFromParams}:{tostring(DeepLinkedMomentTargetIdTypeFromParams)}{getCommentsTargetKey(DeepLinkedCommentsTargetFromParams)}`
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

local function seedDeepLinkedMoment(p1, MomentId, TargetIdType, CommentsTarget) --[[ Line: 328 | Recovered 2 calls inlined by the compiler ]]
	p1.setDeepLinkedMoment(MomentId, TargetIdType, CommentsTarget)
end

local function SearchProviderLifecycle(p1)
	-- upvalues: Moments (copy), ReactModule (copy), MomentSearchProviderModule (copy)
	local CreateMomentSearchProviderModule = require(Moments.Components.MomentSearch.createMomentSearchProvider)
	local UseMomentsSessionResult = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession()
	local UseRefResult = ReactModule.useRef(nil)
	
	if p1.provider == nil and UseRefResult.current == nil then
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
	
	return ReactModule.createElement(MomentSearchProviderModule.Provider, { value = p1.provider or UseRefResult.current }, p1.children)
end

local function MomentsTabEntry(Current)
	-- upvalues: ReactModule (copy), CreateMomentsStoreModule (copy), UseResetTeleportingOnGameLeaveModule (copy), getDeepLinkRequest (copy), GetDeepLinkStoreModule (copy), FFlagMomentsCommentDeepLinks (copy), RobloxAppEventsModule (copy), AppPage (copy), ConsumeEntrySourceModule (copy), Moments (copy), LogMomentsLayerExposureFunction (copy), FFlagMomentsEmojiSetsApiModule (copy), MomentsGetMomentsReactionsStoreModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), MomentsSessionHeartbeats (copy), SessionManager (copy), FunnelEventNames (copy), FireFunnelAnalyticsEventFunction (copy), MomentsSurfaceLoadManager (copy), GetExperienceDetailsSheetStoreModule (copy), GetImmersiveChromeStoreModule (copy), RoactNavigationModule (copy), FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (copy), UseMomentsTabIsVisibleModule (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsAvatarLookTryOn (copy), UseMomentsGatingFunction (copy), CanRenderNativeMomentsFunction (copy), MomentsHostShellModule (copy), FFlagMomentsSearchInterfaceModule (copy), SearchProviderLifecycle (copy), InnerNavigatorModule (copy), seedDeepLinkedMoment (copy)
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
		seedDeepLinkedMoment(GetDeepLinkStoreModule(), MomentId, if DeepLinkRequest == nil then nil else DeepLinkRequest.targetIdType, if FFlagMomentsCommentDeepLinks and DeepLinkRequest ~= nil then DeepLinkRequest.commentsTarget else nil)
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
		-- upvalues: Current (copy), UseResult (copy), UseResult2 (copy), UseResult1 (copy), RoactNavigationModule (upval), FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (upval), UseRefResult (copy), getDeepLinkRequest (upval), UseRefResult4 (copy), GetDeepLinkStoreModule (upval), FFlagMomentsCommentDeepLinks (upval), RobloxAppEventsModule (upval), AppPage (upval), seedDeepLinkedMoment (upval)
		local Navigation = Current.navigation
		
		if Navigation and Navigation.addListener then
			UseResult()
			UseResult2()
			local AddListenerResult = Navigation.addListener(RoactNavigationModule.Events.DidFocus, function()
				-- upvalues: FFlagMomentsFixDeepLinkRefocusStaleNavigationModule (upval), UseRefResult (upval), Navigation (copy), getDeepLinkRequest (upval), UseRefResult4 (upval), GetDeepLinkStoreModule (upval), FFlagMomentsCommentDeepLinks (upval), RobloxAppEventsModule (upval), AppPage (upval), UseResult (upval), UseResult2 (upval), seedDeepLinkedMoment (upval)
				local DeepLinkRequest = getDeepLinkRequest(if FFlagMomentsFixDeepLinkRefocusStaleNavigationModule then UseRefResult.current.navigation else Navigation)
				local IsCurrentMatch: boolean = DeepLinkRequest ~= nil and UseRefResult4.current == DeepLinkRequest.key
				
				if DeepLinkRequest ~= nil and not IsCurrentMatch then
					seedDeepLinkedMoment(GetDeepLinkStoreModule(), DeepLinkRequest.momentId, DeepLinkRequest.targetIdType, if FFlagMomentsCommentDeepLinks then DeepLinkRequest.commentsTarget else nil)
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
			openProfile = if OpenProfileFunction then function(p1)
				-- upvalues: GetImmersiveChromeStoreModule (upval), OpenProfileFunction (copy)
				GetImmersiveChromeStoreModule(false).setOverlayCovering(true)
				OpenProfileFunction(p1)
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
	
	if CanRenderNativeMomentsFunction((UseMomentsGatingFunction())) then
		return ReactModule.createElement(MomentsHostShellModule, {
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
		}) else ReactModule.createElement(InnerNavigatorModule, { navigation = Current.navigation }))
	else
		return nil
	end
end

local MomentsTabEntryScreen = ReactModule.Component:extend("MomentsTabEntryScreen")

function MomentsTabEntryScreen.render(p1)
	-- upvalues: ReactModule (copy), MomentsTabEntry (copy)
	return ReactModule.createElement(MomentsTabEntry, p1.props)
end

MomentsTabEntryScreen.router = InnerNavigatorModule.router

return MomentsTabEntryScreen