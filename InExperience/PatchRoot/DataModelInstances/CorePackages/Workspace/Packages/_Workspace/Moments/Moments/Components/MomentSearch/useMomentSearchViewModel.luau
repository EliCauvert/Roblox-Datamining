local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")
local AppCompositionModule = require(Parent.AppComposition)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local MomentsCommonModule = require(Parent.MomentsCommon)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local SignalsReactModule = require(Parent.SignalsReact)
local UseEventCallbackFunction = require(Parent.ReactUtils).useEventCallback
local MomentSearchBackHandlerModule = require(script.Parent.MomentSearchBackHandler)
local _ = require(script.Parent.MomentSearchProvider)
local _ = require(script.Parent.MomentSearchView)
local _ = require(script.Parent.MomentSearchTileView)
local _ = require(Moments.Components.Feed.FeedTypes)
local CreateSnapshotFeedSourceModule = require(Moments.Components.Feed.Sources.createSnapshotFeedSource)
local ToMediaItemModule = require(Moments.Components.Feed.Media.toMediaItem)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local GetCommentsSheetStoreModule = if FFlagMomentsSearchInterfaceModule then require(Moments.Components.Comments.Sheet.getCommentsSheetStore) else nil
local UseSignalStateFunction = SignalsReactModule.useSignalState
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent
local ReportMomentsSearchActionFunction = MomentsCommonModule.Analytics.reportMomentsSearchAction
local ReportMomentsSearchResultsFunction = MomentsCommonModule.Analytics.reportMomentsSearchResults
local ReportMomentsSearchLatencyFunction = MomentsCommonModule.Analytics.reportMomentsSearchLatency
local EventNames = MomentsCommonModule.Analytics.EventNames
local FormFactor = MomentsCommonModule.Enums.FormFactor
local UseFormFactorFunction = MomentsCommonModule.Hooks.useFormFactor
local UseCompositionLayoutFunction = AppCompositionModule.useCompositionLayout
local config = {
	search = "Feature.Moments.Label.Search",
	empty = "CommonUI.Controls.NoResultsFound",
	error = "Feature.Moments.Label.Error",
	retry = "Feature.Moments.Action.TryAgain",
	more = "Feature.Moments.Action.LoadMore",
	cancel = "Feature.Moments.Action.Cancel",
	recommended = "Feature.Moments.Label.FeedRecommended"
}

local function initialState()
	return { query = "", cursor = nil, status = "idle", ids = {} }
end

return function(p1, Telemetry)
	-- upvalues: FoundationModule (copy), LocalizationModule (copy), config (copy), ReactModule (copy), MomentsCommonModule (copy), UseFormFactorFunction (copy), FFlagMomentsSearchInterfaceModule (copy), UseCompositionLayoutFunction (copy), GetMomentsCapabilitiesFunction (copy), UseSignalStateFunction (copy), initialState (copy), FormFactor (copy), FireAnalyticsEventFunction (copy), EventNames (copy), ReportMomentsSearchActionFunction (copy), ReportMomentsSearchResultsFunction (copy), ReportMomentsSearchLatencyFunction (copy), ToMediaItemModule (copy), LocalizationService (copy), CreateSnapshotFeedSourceModule (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), FocusNavigationUtilsModule (copy), GetCommentsSheetStoreModule (copy), UseEventCallbackFunction (copy), MomentSearchBackHandlerModule (copy), InputHandlersModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseLocalizationResult = LocalizationModule.Hooks.useLocalization(config)
	local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
	local Recommended = UseLocalizationResult.recommended
	
	if UseContextResult ~= nil then
		local Success, Result = pcall(function()
			-- upvalues: UseContextResult (copy)
			return UseContextResult:Format("Feature.Moments.Label.RecommendedMoments")
		end)
		
		if Success and typeof(Result) == "string" and Result ~= "" and Result ~= "Feature.Moments.Label.RecommendedMoments" then
			Recommended = Result
		end
	end
	local UseDeviceInsetsResult = MomentsCommonModule.Hooks.useDeviceInsets()
	local UseStatusBarHeightResult = MomentsCommonModule.Hooks.useStatusBarHeight()
	local UseFormFactorResult = UseFormFactorFunction()
	local Margin = if FFlagMomentsSearchInterfaceModule then UseCompositionLayoutFunction().margin else 0
	local MomentsCapabilities = GetMomentsCapabilitiesFunction(false)
	local UseSignalStateResult = UseSignalStateFunction(MomentsCapabilities.getIsInfiniteScrollEnabled)
	local UseSignalStateResult1 = UseSignalStateFunction(MomentsCapabilities.getMaxMomentsBeforeEndState)
	local UseSignalStateResult2 = UseSignalStateFunction(MomentsCapabilities.getIsEngagementMetricsEnabled)
	local UseStateResult, UseStateResult2 = ReactModule.useState(initialState)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local Popover: string = if UseFormFactorResult == FormFactor.Wide and UseStateResult.status == "idle" and not UseStateResult1 then "popover" else "compact"
	local UseRefResult = ReactModule.useRef(UseStateResult)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(true)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState("")
	local UseRefResult3 = ReactModule.useRef("")
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(0)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(nil)
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState({})
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(false)
	
	local function _(Current)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		UseRefResult.current = Current
		UseStateResult2(Current)
	end
	
	local _ = function(p2, p3)
		-- upvalues: FFlagMomentsSearchInterfaceModule (upval), UseRefResult6 (copy), FireAnalyticsEventFunction (upval)
		if not FFlagMomentsSearchInterfaceModule then return end
		local Current = UseRefResult6.current
		
		if Current ~= nil then
			p3.searchSessionId = Current
			FireAnalyticsEventFunction(p2, p3)
			
			return
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), FFlagMomentsSearchInterfaceModule (upval), UseRefResult6 (copy), UseRefResult7 (copy), EventNames (upval), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), p1 (copy), UseRefResult4 (copy), UseRefResult1 (copy)
		UseRefResult2.current = true
		
		if FFlagMomentsSearchInterfaceModule then
			UseRefResult6.current = game:GetService("HttpService"):GenerateGUID(false)
			UseRefResult7.current = false
			local SearchOpened = EventNames.SearchOpened
			local t = {}
			
			if FFlagMomentsSearchInterfaceModule then
				local Current = UseRefResult6.current
				
				if Current ~= nil then
					t.searchSessionId = Current
					FireAnalyticsEventFunction(SearchOpened, t)
				end
			end
			ReportMomentsSearchActionFunction("opened")
		end
		if p1.autoFocus ~= false and UseRefResult4.current then
			UseRefResult4.current.focus()
		end
		return function()
			-- upvalues: UseRefResult2 (upval), UseRefResult1 (upval), UseRefResult4 (upval)
			UseRefResult2.current = false
			UseRefResult1.current += 1
			
			if UseRefResult4.current then
				UseRefResult4.current.releaseFocus()
			end
		end
	end, { p1.autoFocus })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult2 (copy), UseStateResult2_5 (copy)
		local Flag = false
		task.spawn(function()
			-- upvalues: p1 (upval), Flag (ref), UseRefResult2 (upval), UseStateResult2_5 (upval)
			local Success, Result = pcall(p1.provider.fetchRecommendationsAsync)
			
			if Flag or not UseRefResult2.current then return end
			if Success and typeof(Result) == "table" and typeof(Result.momentIds) == "table" then
				UseStateResult2_5(Result.momentIds)
				
				return
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { p1.provider })
	
	local function request(Query, Cursor)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2 (copy), FFlagMomentsSearchInterfaceModule (upval), p1 (copy), UseRefResult2 (copy), EventNames (upval), UseRefResult6 (copy), FireAnalyticsEventFunction (upval), ReportMomentsSearchResultsFunction (upval), ReportMomentsSearchLatencyFunction (upval)
		if UseRefResult.current.status ~= "loading" then
			local Current = UseRefResult.current
			local Current1 = UseRefResult1.current
			local Current2 = {
				status = "loading",
				query = Query,
				ids = Current.ids,
				cursor = Cursor
			}
			UseRefResult.current = Current2
			UseStateResult2(Current2)
			task.spawn(function()
				-- upvalues: FFlagMomentsSearchInterfaceModule (upval), Cursor (copy), p1 (upval), Query (copy), UseRefResult2 (upval), UseRefResult1 (upval), Current1 (copy), EventNames (upval), Current (copy), UseRefResult6 (upval), FireAnalyticsEventFunction (upval), ReportMomentsSearchResultsFunction (upval), ReportMomentsSearchLatencyFunction (upval), UseRefResult (upval), UseStateResult2 (upval)
				local ClockTime: number = if FFlagMomentsSearchInterfaceModule and Cursor ~= nil then 0 else os.clock()
				local Success, Result = pcall(p1.provider.searchAsync, Query, Cursor)
				
				if not UseRefResult2.current or UseRefResult1.current ~= Current1 then return end
				if Success and typeof(Result) == "table" and typeof(Result.momentIds) == "table" then
					local T = if Result.reset then {} else table.clone(Current.ids)
					local CountT = #T
					local t = {}
					
					for _, value in T do
						t[value] = true
					end
					for _, momentId in Result.momentIds do
						if not t[momentId] then
							t[momentId] = true
							table.insert(T, momentId)
						end
					end
					local NextCursor = Result.nextCursor
					
					if Cursor ~= nil and #T == CountT and NextCursor == Cursor then
						NextCursor = nil
					end
					if FFlagMomentsSearchInterfaceModule and Cursor == nil then
						local Empty: string = if #T == 0 then "empty" else "ready"
						local SearchResultsReady = EventNames.SearchResultsReady
						local config = {
							resultCount = tostring(#T),
							hasMore = tostring(NextCursor ~= nil),
							status = Empty
						}
						
						if FFlagMomentsSearchInterfaceModule then
							local Current5 = UseRefResult6.current
							
							if Current5 ~= nil then
								config.searchSessionId = Current5
								FireAnalyticsEventFunction(SearchResultsReady, config)
							end
						end
						ReportMomentsSearchResultsFunction(Empty)
						ReportMomentsSearchLatencyFunction(Empty, (math.round((os.clock() - ClockTime) * 1000)))
					end
					local Current4 = {
						status = "ready",
						query = Query,
						ids = T,
						cursor = NextCursor
					}
					UseRefResult.current = Current4
					UseStateResult2(Current4)
					
					return
				else
					if FFlagMomentsSearchInterfaceModule and Cursor == nil then
						local SearchResultsFailed = EventNames.SearchResultsFailed
						local config = { hadPreviousResults = tostring(#Current.ids > 0) }
						
						if FFlagMomentsSearchInterfaceModule then
							local Current3 = UseRefResult6.current
							
							if Current3 ~= nil then
								config.searchSessionId = Current3
								FireAnalyticsEventFunction(SearchResultsFailed, config)
							end
						end
						ReportMomentsSearchResultsFunction("failed")
						ReportMomentsSearchLatencyFunction("failed", (math.round((os.clock() - ClockTime) * 1000)))
					end
					local Current2 = {
						status = "error",
						query = Query,
						ids = Current.ids,
						cursor = Cursor
					}
					UseRefResult.current = Current2
					UseStateResult2(Current2)
				end
			end)
			
			return
		end
	end
	
	local function submit(Current)
		-- upvalues: UseRefResult1 (copy), UseRefResult3 (copy), UseStateResult2_2 (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult4 (copy), UseRefResult5 (copy), UseStateResult2_1 (copy), FFlagMomentsSearchInterfaceModule (upval), UseRefResult7 (copy), EventNames (upval), UseRefResult6 (copy), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), request (copy)
		UseRefResult1.current += 1
		UseRefResult3.current = Current
		UseStateResult2_2(Current)
		local Current1 = { query = "", cursor = nil, status = "idle", ids = {} }
		UseRefResult.current = Current1
		UseStateResult2(Current1)
		
		if UseRefResult4.current then
			UseRefResult4.current.releaseFocus()
		end
		if UseRefResult5.current then
			UseRefResult5.current.CanvasPosition = Vector2.zero
		end
		local SS = Current:match("^%s*(.-)%s*$") or ""
		
		if SS ~= "" then
			UseStateResult2_1(true)
			
			if FFlagMomentsSearchInterfaceModule then
				UseRefResult7.current = true
				local SearchSubmitted = EventNames.SearchSubmitted
				local config = { queryLength = tostring(#SS) }
				
				if FFlagMomentsSearchInterfaceModule then
					local Current2 = UseRefResult6.current
					
					if Current2 ~= nil then
						config.searchSessionId = Current2
						FireAnalyticsEventFunction(SearchSubmitted, config)
					end
				end
				ReportMomentsSearchActionFunction("submitted")
			end
			request(SS, nil)
		end
	end
	
	local function clearToLanding()
		-- upvalues: UseRefResult1 (copy), UseRefResult3 (copy), UseStateResult2_2 (copy), UseStateResult2_4 (copy), UseStateResult2_1 (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult4 (copy), UseRefResult5 (copy)
		UseRefResult1.current += 1
		UseRefResult3.current = ""
		UseStateResult2_2("")
		UseStateResult2_4(nil)
		UseStateResult2_1(false)
		local Current = { query = "", cursor = nil, status = "idle", ids = {} }
		UseRefResult.current = Current
		UseStateResult2(Current)
		
		if UseRefResult4.current then
			UseRefResult4.current.releaseFocus()
		end
		if UseRefResult5.current then
			UseRefResult5.current.CanvasPosition = Vector2.zero
		end
	end
	
	local function onChanged(Current)
		-- upvalues: UseRefResult3 (copy), FFlagMomentsSearchInterfaceModule (upval), clearToLanding (copy), UseRefResult1 (copy), UseStateResult2_2 (copy), UseRefResult (copy), UseStateResult2 (copy)
		if Current == UseRefResult3.current then return end
		if FFlagMomentsSearchInterfaceModule and Current:match("^%s*$") ~= nil and UseRefResult3.current:match("^%s*$") == nil then
			clearToLanding()
			
			return
		else
			UseRefResult1.current += 1
			UseRefResult3.current = Current
			UseStateResult2_2(Current)
			local Current1 = { query = "", cursor = nil, status = "idle", ids = {} }
			UseRefResult.current = Current1
			UseStateResult2(Current1)
		end
	end
	
	local function onMore()
		-- upvalues: UseRefResult (copy), request (copy)
		local Current = UseRefResult.current
		
		if Current.status == "ready" and Current.cursor ~= nil then
			request(Current.query, Current.cursor)
		end
	end
	
	local _ = function(ScrollFrame): boolean
		return ScrollFrame.AbsoluteCanvasSize.Y - 200 <= ScrollFrame.CanvasPosition.Y + ScrollFrame.AbsoluteWindowSize.Y
	end
	
	local function onLayoutOrScrollChanged(ScrollFrame)
		-- upvalues: UseSignalStateResult (copy), UseRefResult (copy), request (copy)
		if UseSignalStateResult and ScrollFrame.CanvasPosition.Y + ScrollFrame.AbsoluteWindowSize.Y >= ScrollFrame.AbsoluteCanvasSize.Y - 200 then
			local Current = UseRefResult.current
			
			if Current.status == "ready" and Current.cursor ~= nil then
				request(Current.query, Current.cursor)
			end
		end
	end
	
	if FFlagMomentsSearchInterfaceModule then
		ReactModule.useEffect(function()
			-- upvalues: UseSignalStateResult (copy), UseStateResult (copy), UseRefResult2 (copy), UseRefResult5 (copy), UseRefResult (copy), request (copy)
			if not UseSignalStateResult or UseStateResult.status ~= "ready" or UseStateResult.cursor == nil then return end
			local Flag = false
			task.defer(function()
				-- upvalues: Flag (ref), UseRefResult2 (upval), UseRefResult5 (upval), UseRefResult (upval), request (upval)
				if Flag or not UseRefResult2.current then return end
				local Current = UseRefResult5.current
				
				if Current ~= nil and UseRefResult.current.status == "ready" and Current.CanvasPosition.Y + Current.AbsoluteWindowSize.Y >= Current.AbsoluteCanvasSize.Y - 200 then
					local Current1 = UseRefResult.current
					
					if Current1.status == "ready" and Current1.cursor ~= nil then
						request(Current1.query, Current1.cursor)
					end
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		end, {
			UseStateResult.status,
			#UseStateResult.ids,
			UseStateResult.cursor,
			UseSignalStateResult
		})
	end
	local function makeTiles(Tbl, p2, Recommendation)
		-- upvalues: p1 (copy), ToMediaItemModule (upval), LocalizationModule (upval), LocalizationService (upval), UseRefResult4 (copy), FFlagMomentsSearchInterfaceModule (upval), UseRefResult (copy), EventNames (upval), UseRefResult6 (copy), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), UseStateResult2_4 (copy)
		local List = {}
		
		for i, Id in Tbl do
			local Moment = p1.provider.getMoment(Id)
			local NoMoment = Moment == nil
			local MediaItemModule = nil
			
			if not NoMoment then
				MediaItemModule = ToMediaItemModule({ kind = "moment", moment = Moment })
				NoMoment = MediaItemModule == nil
			end
			if not NoMoment then
				local ReactionCount = if p2 then p1.provider.getReactionCount(Id) else nil
				table.insert(List, {
					id = Id,
					mediaItem = MediaItemModule,
					title = Moment.metadata.experienceName or "",
					universeId = Moment.metadata.universeId,
					reactionText = if ReactionCount == nil then nil else LocalizationModule.abbreviateCount(ReactionCount, LocalizationService.RobloxLocaleId),
					onActivated = function()
						-- upvalues: UseRefResult4 (upval), p1 (upval), Id (copy), FFlagMomentsSearchInterfaceModule (upval), Recommendation (copy), i (copy), UseRefResult (upval), EventNames (upval), UseRefResult6 (upval), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), UseStateResult2_4 (upval), Tbl (copy)
						if UseRefResult4.current then
							UseRefResult4.current.releaseFocus()
						end
						local Moment = p1.provider.getMoment(Id)
						
						if Moment == nil then return end
						if FFlagMomentsSearchInterfaceModule and Recommendation ~= nil then
							local FeedItemId = Moment.recommendationMetadata.feedItemId
							local config = { momentId = Id, itemPosition = tostring(i) }
							
							if FeedItemId ~= nil and FeedItemId ~= "" then
								config.feedItemId = FeedItemId
							end
							if Recommendation == "result" then
								config.queryLength = tostring(#UseRefResult.current.query)
								local SearchResultPressed = EventNames.SearchResultPressed
								
								if FFlagMomentsSearchInterfaceModule then
									local Current = UseRefResult6.current
									
									if Current ~= nil then
										config.searchSessionId = Current
										FireAnalyticsEventFunction(SearchResultPressed, config)
									end
								end
								ReportMomentsSearchActionFunction("result_pressed")
							else
								local SearchRecommendationPressed = EventNames.SearchRecommendationPressed
								
								if FFlagMomentsSearchInterfaceModule then
									local Current = UseRefResult6.current
									
									if Current ~= nil then
										config.searchSessionId = Current
										FireAnalyticsEventFunction(SearchRecommendationPressed, config)
									end
								end
								ReportMomentsSearchActionFunction("recommendation_pressed")
							end
						end
						UseStateResult2_4({ ids = table.clone(Tbl), id = Id })
					end
				})
			end
		end
		return List
	end
	
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult5 (copy), p1 (copy), UseSignalStateResult (copy), UseSignalStateResult1 (copy), CreateSnapshotFeedSourceModule (upval), MomentsCommonModule (upval)
		if UseStateResult5 == nil then
			return nil
		end
		local List = {}
		local Count: number? = nil
		
		for _, id in UseStateResult5.ids do
			local Moment = p1.provider.getMoment(id)
			
			if Moment then
				table.insert(List, { kind = "moment", moment = Moment })
				
				if id == UseStateResult5.id then
					Count = #List
				end
			end
		end
		if Count == nil then
			return nil
		end
		if not UseSignalStateResult then
			local Largest = math.max(1, UseSignalStateResult1)
			local ClampedValue = math.clamp(Count - math.floor((Largest - 1) / 2), 1, (math.max(1, #List - Largest + 1)))
			local List1 = {}
			
			for i = ClampedValue, math.min(#List, ClampedValue + Largest - 1) do
				table.insert(List1, List[i])
			end
			List = List1
			Count -= ClampedValue - 1
		end
		return {
			source = CreateSnapshotFeedSourceModule(List, {
				id = "search",
				recommendationSource = MomentsCommonModule.Analytics.RecommendationSource.Search
			}),
			index = Count
		}
	end, {
		UseStateResult5,
		p1.provider,
		UseSignalStateResult,
		UseSignalStateResult1
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult5 (copy), UseMemoResult (copy), UseStateResult2_4 (copy)
		if UseStateResult5 ~= nil and UseMemoResult == nil then
			UseStateResult2_4(nil)
		end
	end, { UseStateResult5, UseMemoResult, UseStateResult2_4 })
	
	local function onNavigateBack()
		-- upvalues: UseStateResult5 (copy), UseStateResult2_4 (copy), UseRefResult (copy), UseRefResult3 (copy), clearToLanding (copy), FFlagMomentsSearchInterfaceModule (upval), EventNames (upval), UseRefResult7 (copy), UseRefResult6 (copy), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), p1 (copy)
		if UseStateResult5 ~= nil then
			UseStateResult2_4(nil)
			
			return
		end
		if UseRefResult.current.status ~= "idle" or UseRefResult3.current:match("^%s*$") == nil then
			clearToLanding()
			
			return
		end
		if FFlagMomentsSearchInterfaceModule then
			local SearchClosed = EventNames.SearchClosed
			local config = {
				closeReason = "back",
				hadQuery = tostring(UseRefResult7.current)
			}
			
			if FFlagMomentsSearchInterfaceModule then
				local Current = UseRefResult6.current
				
				if Current ~= nil then
					config.searchSessionId = Current
					FireAnalyticsEventFunction(SearchClosed, config)
				end
			end
			ReportMomentsSearchActionFunction("closed")
		end
		p1.onBack()
	end
	
	local ClampedValue = math.clamp(math.floor(UseStateResult4 / 140), 3, 6)
	local Largest = math.max(0, (UseStateResult4 - (ClampedValue - 1) * 2) / ClampedValue)
	local IsFocusable: boolean? = nil
	
	if FFlagMomentsContextualMenuFocusNavigationModule or FFlagMomentsSearchInterfaceModule then
		local UseRegistryEntryFunction = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry
		local UseRegistryEntryResult = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
		local UseRegistryEntryResult1 = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp)
		local UseRegistryEntryResult2 = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PeekView)
		IsFocusable = UseRegistryEntryResult == nil and UseRegistryEntryResult1 == nil and UseRegistryEntryResult2 == nil
	end
	local IsPlaybackActive = p1.playbackActive ~= false
	
	if GetCommentsSheetStoreModule ~= nil then
		local CommentsSheetStoreModule = GetCommentsSheetStoreModule(false)
		local UseEventCallbackResult = UseEventCallbackFunction(function()
			-- upvalues: IsFocusable (ref), CommentsSheetStoreModule (copy), onNavigateBack (copy)
			if IsFocusable and not CommentsSheetStoreModule.getIsOpen(false) then
				onNavigateBack()
			end
		end)
		ReactModule.useEffect(function()
			-- upvalues: IsPlaybackActive (copy), MomentSearchBackHandlerModule (upval), UseEventCallbackResult (copy)
			if not IsPlaybackActive then return end
			local RegisterResult = MomentSearchBackHandlerModule.register(UseEventCallbackResult)
			local InputBeganConnection = game:GetService("UserInputService").InputBegan:Connect(function(Input, GameProcessed)
				-- upvalues: UseEventCallbackResult (upval)
				if not GameProcessed and Input.KeyCode == Enum.KeyCode.Escape then
					UseEventCallbackResult()
				end
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy), RegisterResult (copy)
				InputBeganConnection:Disconnect()
				RegisterResult()
			end
		end, { IsPlaybackActive, UseEventCallbackResult })
	end
	return {
		text = UseStateResult3,
		onChanged = onChanged,
		onSubmit = function()
			-- upvalues: submit (copy), UseRefResult3 (copy)
			submit(UseRefResult3.current)
		end,
		onBack = onNavigateBack,
		inputRef = UseRefResult4,
		scrollRef = UseRefResult5,
		status = UseStateResult.status,
		showLanding = UseStateResult.status == "idle" and UseStateResult3:match("^%s*$") ~= nil,
		recommendations = makeTiles(UseStateResult6, false, if FFlagMomentsSearchInterfaceModule then "recommendation" else nil),
		results = makeTiles(UseStateResult.ids, UseSignalStateResult2, if FFlagMomentsSearchInterfaceModule then "result" else nil),
		hasMore = UseStateResult.cursor ~= nil,
		showLoadMore = if FFlagMomentsSearchInterfaceModule then UseStateResult.cursor ~= nil and not UseSignalStateResult else UseStateResult.cursor ~= nil,
		onMore = onMore,
		onRetry = function()
			-- upvalues: UseRefResult (copy), request (copy)
			local Current = UseRefResult.current
			
			if Current.status == "error" then
				request(Current.query, Current.cursor)
			end
		end,
		cellSize = UDim2.fromOffset(Largest, Largest * 1.5),
		columns = ClampedValue,
		onSizeChanged = function(Frame)
			-- upvalues: UseStateResult2_3 (copy)
			UseStateResult2_3(Frame.AbsoluteSize.X)
		end,
		onScrolled = onLayoutOrScrollChanged,
		onLayoutChanged = onLayoutOrScrollChanged,
		padding = p1.padding or (if Popover == "popover" then {} else {
			top = UDim.new(0, UseStatusBarHeightResult),
			left = UDim.new(0, if FFlagMomentsSearchInterfaceModule then math.max(UseDeviceInsetsResult.left, Margin) else UseDeviceInsetsResult.left),
			right = UDim.new(0, if FFlagMomentsSearchInterfaceModule then math.max(UseDeviceInsetsResult.right, Margin) else UseDeviceInsetsResult.right)
		}),
		gap = UDim.new(0, UseTokensResult.Gap.Small),
		labels = {
			search = UseLocalizationResult.search,
			recommended = Recommended,
			empty = UseLocalizationResult.empty,
			error = UseLocalizationResult.error,
			retry = UseLocalizationResult.retry,
			more = UseLocalizationResult.more,
			cancel = UseLocalizationResult.cancel
		},
		presentation = Popover,
		onCancel = p1.onBack,
		selectedSource = if UseMemoResult then UseMemoResult.source else nil,
		telemetry = Telemetry,
		selectedIndex = if UseMemoResult then UseMemoResult.index else 1,
		backEventHandlers = {
			[FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p3)
					-- upvalues: onNavigateBack (copy)
					onNavigateBack()
					p3:cancel()
				end)
			}
		},
		onOpenRecommendations = function()
			-- upvalues: UseStateResult6 (copy), p1 (copy), FFlagMomentsSearchInterfaceModule (upval), EventNames (upval), UseRefResult6 (copy), FireAnalyticsEventFunction (upval), ReportMomentsSearchActionFunction (upval), UseStateResult2_4 (copy)
			local Moment = nil
			for i, Id in UseStateResult6 do
				Moment = p1.provider.getMoment(Id)
				
				if Moment ~= nil then
					if FFlagMomentsSearchInterfaceModule then
						local config = { momentId = Id, itemPosition = tostring(i) }
						local FeedItemId = Moment.recommendationMetadata.feedItemId
						
						if FeedItemId ~= nil and FeedItemId ~= "" then
							config.feedItemId = FeedItemId
						end
						local SearchRecommendationPressed = EventNames.SearchRecommendationPressed
						
						if FFlagMomentsSearchInterfaceModule then
							local Current = UseRefResult6.current
							
							if Current ~= nil then
								config.searchSessionId = Current
								FireAnalyticsEventFunction(SearchRecommendationPressed, config)
							end
						end
						ReportMomentsSearchActionFunction("recommendation_pressed")
					end
					UseStateResult2_4({ ids = table.clone(UseStateResult6), id = Id })
					break
				end
			end
		end,
		onCloseViewer = function()
			-- upvalues: UseStateResult2_4 (copy)
			UseStateResult2_4(nil)
		end,
		playbackActive = IsPlaybackActive,
		bottomInset = p1.bottomInset or 0,
		isFocusable = IsFocusable
	}
end