-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local AppCommonLibModule = require(Parent.AppCommonLib)
local FoundationModule = require(Parent.Foundation)
local ResponsiveModule = require(Parent.Responsive)
local _ = require(Parent.SduiCompat)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SnapScrollModule = require(Parent.SnapScroll)
local FindAnalyticsFieldFunction = SduiCoreSystemModule.findAnalyticsField
local GetSduiComponentWrapperFunction = SduiCoreSystemModule.getSduiComponentWrapper
local SduiBuilder = SduiCoreSystemModule.SduiBuilder
local SduiErrors = SduiCoreSystemModule.SduiErrors
local FFlagSnapScrollOnSnapStart = SnapScrollModule.FFlagSnapScrollOnSnapStart
local UseSnapScrollFunction = SnapScrollModule.useSnapScroll
local FFlagSnapScrollInputModeSwitchFix = SnapScrollModule.FFlagSnapScrollInputModeSwitchFix
local FFlagSnapScrollFocusNavInput = SnapScrollModule.FFlagSnapScrollFocusNavInput
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseSnappingFeedFocusPagingFunction = require(SduiSharedContent.Components.useSnappingFeedFocusPaging).useSnappingFeedFocusPaging
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local UseSnappingFeedImpressionsModule = require(SduiSharedContent.Components.useSnappingFeedImpressions)
local FIntSduiSnappingFeedDragDistancePercentModule: number = require(SduiSharedContent.Flags.FIntSduiSnappingFeedDragDistancePercent)
local FIntSduiSnappingFeedFlickVelocityModule: number = require(SduiSharedContent.Flags.FIntSduiSnappingFeedFlickVelocity)
local Frozen = table.freeze({})
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({
	flickVelocity = math.max(FIntSduiSnappingFeedFlickVelocityModule, 1),
	distanceFraction = math.max(FIntSduiSnappingFeedDragDistancePercentModule, 1) / 100
})

local function SnappingFeedPage(p1)
	-- upvalues: ReactModule (copy), GetSduiComponentWrapperFunction (copy), FFlagSnapScrollFocusNavInput (copy)
	local Index: number = p1.index
	local RegisterPageFunction = p1.registerPage
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: RegisterPageFunction (copy), Index (copy)
		RegisterPageFunction(Index, p2)
	end, { Index, RegisterPageFunction })
	local SduiComponentWrapper = GetSduiComponentWrapperFunction(p1.config)
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		SelectionGroup = true,
		ref = UseResult,
		Size = UDim2.new(1, 0, 0, p1.pageHeight),
		Position = UDim2.fromOffset(0, (Index - 1) * (p1.pageHeight + p1.gap)),
		SelectionBehaviorUp = if FFlagSnapScrollFocusNavInput and p1.stopsFocusAtTop then Enum.SelectionBehavior.Stop else nil,
		SelectionBehaviorDown = if FFlagSnapScrollFocusNavInput and p1.stopsFocusAtBottom then Enum.SelectionBehavior.Stop else nil
	}, {
		Item = ReactModule.createElement(SduiComponentWrapper, {
			debugName = `{p1.debugName}.Page_{Index}`,
			componentConfig = p1.config,
			sduiContext = p1.sduiContext,
			localAnalyticsData = {
				feedItemPosition = Index,
				itemComponentType = p1.componentType,
				componentType = p1.componentType,
				collectionPosition = Index
			},
			extraLocalProps = { index = Index }
		})
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: Frozen (copy), UseTokensFunction (copy), ReactModule (copy), AppCommonLibModule (copy), ResponsiveModule (copy), UsePreferencesFunction (copy), FFlagSnapScrollOnSnapStart (copy), UseSnappingFeedImpressionsModule (copy), UseSnapScrollFunction (copy), FFlagSnapScrollInputModeSwitchFix (copy), Frozen2 (copy), FFlagSnapScrollFocusNavInput (copy), UseSnappingFeedFocusPagingFunction (copy), GuiService (copy), FindAnalyticsFieldFunction (copy), Frozen1 (copy), SduiBuilder (copy), SduiErrors (copy), SnappingFeedPage (copy), SduiFeedContext (copy)
	local SduiContext = p1.sduiContext
	local FeedItems = p1.feedItems or Frozen
	local DebugName = p1.debugName or "SnappingFeed"
	local Largest = math.max(p1.gapBetweenFeedItems or 0, 0)
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseRefResult.current = Current
		UseStateResult2(Current)
		
		if Current then
			UseStateResult2_1(Current.AbsoluteSize.Y)
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize.Y)
	end, {})
	local UseRefResult1 = ReactModule.useRef(nil)
	
	if UseRefResult1.current == nil then
		UseRefResult1.current = AppCommonLibModule.Signal.new()
	end
	local Current = UseRefResult1.current
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Current (copy)
		Current:fire()
	end, { Current })
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Touch
	local OnActiveItemChangedFunction = p1.onActiveItemChanged
	local CountFeedItems = #FeedItems
	local UseSnapScrollResult = UseSnapScrollFunction({
		scrollingFrame = UseStateResult,
		count = CountFeedItems,
		distanceBetweenItemStarts = if UseStateResult1 > 0 then UseStateResult1 + Largest else 0,
		initialIndex = p1.initialIndex,
		nativeScrollEnabled = IsUsePreferredInputResultMatch,
		nativeScrollFollowsTouch = if FFlagSnapScrollInputModeSwitchFix then true else nil,
		animated = not UsePreferencesFunction().reducedMotion,
		releaseConfig = Frozen2,
		onActiveIndexChanged = ReactModule.useCallback(function(ActiveIndex)
			-- upvalues: OnActiveItemChangedFunction (copy)
			if OnActiveItemChangedFunction then
				OnActiveItemChangedFunction(nil, nil, { activeIndex = ActiveIndex })
			end
		end, { OnActiveItemChangedFunction }),
		onSnapStart = if FFlagSnapScrollOnSnapStart then UseSnappingFeedImpressionsModule({
			sduiContext = SduiContext,
			feedItems = FeedItems,
			scrollingFrame = UseStateResult
		}) else nil
	})
	local ScrollToIndexFunction = UseSnapScrollResult.scrollToIndex
	local UseRefResult2 = ReactModule.useRef({})
	local UseResult3 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseRefResult2 (copy)
		if p3 then
			UseRefResult2.current[p2] = p3
		else
			UseRefResult2.current[p2] = nil
		end
	end, {})
	local UseSnappingFeedFocusPagingResult = if FFlagSnapScrollFocusNavInput then UseSnappingFeedFocusPagingFunction({
		pageFramesRef = UseRefResult2,
		getDisplayedIndex = UseSnapScrollResult.getTargetIndex or UseSnapScrollResult.getActiveIndex,
		scrollToIndex = ScrollToIndexFunction,
		scrollingFrameRef = ReactModule.useCallback(function(ScrollingFrame)
			-- upvalues: UseResult (copy)
			UseResult(if ScrollingFrame and ScrollingFrame:IsA("ScrollingFrame") then ScrollingFrame else nil)
		end, { UseResult })
	}) else nil
	
	if not FFlagSnapScrollFocusNavInput then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult2 (copy), ScrollToIndexFunction (copy), GuiService (upval)
			local function onSelectionChanged(SelectedCoreObject)
				-- upvalues: UseRefResult2 (upval), ScrollToIndexFunction (upval)
				if SelectedCoreObject == nil then return end
				for i, Ancestor in UseRefResult2.current do
					if SelectedCoreObject == Ancestor or SelectedCoreObject:IsDescendantOf(Ancestor) then
						ScrollToIndexFunction(i)
						break
					end
				end
			end
			
			local Connection = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function()
				-- upvalues: onSelectionChanged (copy), GuiService (upval)
				onSelectionChanged(GuiService.SelectedObject)
			end)
			local Connection1 = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
				-- upvalues: onSelectionChanged (copy), GuiService (upval)
				onSelectionChanged(GuiService.SelectedCoreObject)
			end)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy)
				Connection:Disconnect()
				Connection1:Disconnect()
			end
		end, { ScrollToIndexFunction })
	end
	local Index1 = nil
	local Index2 = nil
	
	if FFlagSnapScrollFocusNavInput and UseStateResult1 > 0 then
		for i, FeedItem in FeedItems do
			if FindAnalyticsFieldFunction("componentType", FeedItem.analyticsData or Frozen1) or SduiBuilder.getComponentType(FeedItem, SduiContext) then
				Index1 = Index1 or i
				Index2 = i
			end
		end
	end
	local Elements = {}
	
	if UseStateResult1 > 0 then
		for Index, FeedItem1 in FeedItems do
			local ComponentType = FindAnalyticsFieldFunction("componentType", FeedItem1.analyticsData or Frozen1) or SduiBuilder.getComponentType(FeedItem1, SduiContext)
			
			if ComponentType then
				Elements[`Page_{Index}_{ComponentType}`] = ReactModule.createElement(SnappingFeedPage, {
					config = FeedItem1,
					componentType = ComponentType,
					index = Index,
					stopsFocusAtTop = if FFlagSnapScrollFocusNavInput then Index ~= Index1 else nil,
					stopsFocusAtBottom = if FFlagSnapScrollFocusNavInput then Index ~= Index2 else nil,
					pageHeight = UseStateResult1,
					gap = Largest,
					sduiContext = SduiContext,
					debugName = DebugName,
					registerPage = UseResult3
				})
			else
				SduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, {
					componentType = "SnappingFeed",
					name = DebugName,
					message = `Nil componentType in SnappingFeed at index {Index}`
				}, SduiContext.appPage)
			end
		end
	end
	local BackgroundStyle = p1.backgroundStyle or UseTokensResult.Color.Surface.Surface_0
	
	return ReactModule.createElement(SduiFeedContext.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: Current (copy), UseRefResult (copy)
			return {
				scrollViewPositionChangedSignal = Current,
				verticalScrollingFrameRef = UseRefResult
			}
		end, { Current })
	}, {
		Scroll = ReactModule.createElement("ScrollingFrame", {
			ref = if FFlagSnapScrollFocusNavInput then UseSnappingFeedFocusPagingResult else UseResult,
			LayoutOrder = p1.layoutOrder,
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.fromOffset(0, if CountFeedItems > 0 then CountFeedItems * UseStateResult1 + (CountFeedItems - 1) * Largest else 0),
			BackgroundColor3 = BackgroundStyle.Color3,
			BackgroundTransparency = BackgroundStyle.Transparency,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = IsUsePreferredInputResultMatch,
			ElasticBehavior = Enum.ElasticBehavior.Never,
			Selectable = false,
			[ReactModule.Change.AbsoluteSize] = UseResult1,
			[ReactModule.Change.CanvasPosition] = UseResult2
		}, Elements)
	})
end)