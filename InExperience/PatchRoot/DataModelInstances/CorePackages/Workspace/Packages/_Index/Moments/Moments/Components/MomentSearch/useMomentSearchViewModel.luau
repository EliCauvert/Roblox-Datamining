local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local MomentsCommonModule = require(Parent.MomentsCommon)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.MomentSearchProvider)
local _ = require(script.Parent.MomentSearchView)
local _ = require(script.Parent.MomentSearchTileView)
local _ = require(Moments.Components.Feed.FeedTypes)
local CreateSnapshotFeedSourceModule = require(Moments.Components.Feed.Sources.createSnapshotFeedSource)
local ToMediaItemModule = require(Moments.Components.Feed.Media.toMediaItem)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local FormFactor = MomentsCommonModule.Enums.FormFactor
local UseFormFactorFunction = MomentsCommonModule.Hooks.useFormFactor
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

return function(p1)
	-- upvalues: FoundationModule (copy), LocalizationModule (copy), config (copy), ReactModule (copy), MomentsCommonModule (copy), UseFormFactorFunction (copy), GetMomentsCapabilitiesFunction (copy), UseSignalStateFunction (copy), initialState (copy), FormFactor (copy), ToMediaItemModule (copy), LocalizationService (copy), CreateSnapshotFeedSourceModule (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), FocusNavigationUtilsModule (copy), InputHandlersModule (copy)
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
	
	local function _(Current)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		UseRefResult.current = Current
		UseStateResult2(Current)
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), p1 (copy), UseRefResult4 (copy), UseRefResult1 (copy)
		UseRefResult2.current = true
		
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
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2 (copy), p1 (copy), UseRefResult2 (copy)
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
				-- upvalues: p1 (upval), Query (copy), Cursor (copy), UseRefResult2 (upval), UseRefResult1 (upval), Current1 (copy), Current (copy), UseRefResult (upval), UseStateResult2 (upval)
				local Success, Result = pcall(p1.provider.searchAsync, Query, Cursor)
				
				if not UseRefResult2.current or UseRefResult1.current ~= Current1 then return end
				if not Success or typeof(Result) ~= "table" or typeof(Result.momentIds) ~= "table" then
					local Current2 = {
						status = "error",
						query = Query,
						ids = Current.ids,
						cursor = Cursor
					}
					UseRefResult.current = Current2
					UseStateResult2(Current2)
					
					return
				end
				local T = if Result.reset then {} else table.clone(Current.ids)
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
				local Current3 = {
					status = "ready",
					query = Query,
					ids = T,
					cursor = Result.nextCursor
				}
				UseRefResult.current = Current3
				UseStateResult2(Current3)
			end)
			
			return
		end
	end
	
	local function submit(Current)
		-- upvalues: UseRefResult1 (copy), UseRefResult3 (copy), UseStateResult2_2 (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult4 (copy), UseRefResult5 (copy), UseStateResult2_1 (copy), request (copy)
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
			request(SS, nil)
		end
	end
	
	local function onChanged(Current)
		-- upvalues: UseRefResult3 (copy), UseRefResult1 (copy), UseStateResult2_2 (copy), UseRefResult (copy), UseStateResult2 (copy)
		if Current ~= UseRefResult3.current then
			UseRefResult1.current += 1
			UseRefResult3.current = Current
			UseStateResult2_2(Current)
			local Current1 = { query = "", cursor = nil, status = "idle", ids = {} }
			UseRefResult.current = Current1
			UseStateResult2(Current1)
			
			return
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
	
	local function makeTiles(Tbl, p2)
		-- upvalues: p1 (copy), ToMediaItemModule (upval), LocalizationModule (upval), LocalizationService (upval), UseRefResult4 (copy), UseStateResult2_4 (copy)
		local List = {}
		
		for _, Id in Tbl do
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
						-- upvalues: UseRefResult4 (upval), p1 (upval), Id (copy), UseStateResult2_4 (upval), Tbl (copy)
						if UseRefResult4.current then
							UseRefResult4.current.releaseFocus()
						end
						if p1.provider.getMoment(Id) ~= nil then
							UseStateResult2_4({ ids = table.clone(Tbl), id = Id })
							
							return
						end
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
	
	local function onNavigateBack()
		-- upvalues: UseStateResult5 (copy), UseStateResult2_4 (copy), UseRefResult (copy), UseRefResult3 (copy), clearToLanding (copy), p1 (copy)
		if UseStateResult5 ~= nil then
			UseStateResult2_4(nil)
			
			return
		end
		if UseRefResult.current.status == "idle" and UseRefResult3.current:match("^%s*$") ~= nil then
			p1.onBack()
			
			return
		else
			clearToLanding()
		end
	end
	
	local ClampedValue = math.clamp(math.floor(UseStateResult4 / 140), 3, 6)
	local Largest = math.max(0, (UseStateResult4 - (ClampedValue - 1) * 2) / ClampedValue)
	local IsFocusable: boolean? = nil
	
	if FFlagMomentsContextualMenuFocusNavigationModule then
		local UseRegistryEntryFunction = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry
		local UseRegistryEntryResult = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
		local UseRegistryEntryResult1 = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp)
		local UseRegistryEntryResult2 = UseRegistryEntryFunction(FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PeekView)
		IsFocusable = UseRegistryEntryResult == nil and UseRegistryEntryResult1 == nil and UseRegistryEntryResult2 == nil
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
		recommendations = makeTiles(UseStateResult6, false),
		results = makeTiles(UseStateResult.ids, UseSignalStateResult2),
		hasMore = UseStateResult.cursor ~= nil,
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
			left = UDim.new(0, UseDeviceInsetsResult.left),
			right = UDim.new(0, UseDeviceInsetsResult.right)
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
		selectedIndex = if UseMemoResult then UseMemoResult.index else 1,
		backEventHandlers = {
			[FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p3)
					-- upvalues: UseStateResult5 (copy), UseStateResult2_4 (copy), UseRefResult (copy), UseRefResult3 (copy), clearToLanding (copy), p1 (copy)
					if UseStateResult5 == nil then
						if UseRefResult.current.status == "idle" and UseRefResult3.current:match("^%s*$") ~= nil then
							p1.onBack()
						else
							clearToLanding()
						end
					else
						UseStateResult2_4(nil)
					end
					p3:cancel()
				end)
			}
		},
		onOpenRecommendations = function()
			-- upvalues: UseStateResult6 (copy), p1 (copy), UseStateResult2_4 (copy)
			local Id = nil
			
			for _, value in UseStateResult6 do
				if p1.provider.getMoment(value) ~= nil then
					Id = value
					break
				end
			end
			if Id ~= nil then
				UseStateResult2_4({ ids = table.clone(UseStateResult6), id = Id })
			end
		end,
		onCloseViewer = function()
			-- upvalues: UseStateResult2_4 (copy)
			UseStateResult2_4(nil)
		end,
		playbackActive = p1.playbackActive ~= false,
		bottomInset = p1.bottomInset or 0,
		isFocusable = IsFocusable
	}
end