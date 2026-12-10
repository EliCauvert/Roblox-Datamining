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
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens
local SduiFeedContextModule = require(SduiSharedContent.Components.SduiFeedContext)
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
	-- upvalues: ReactModule (copy), GetSduiComponentWrapperFunction (copy)
	local Index: number = p1.index
	local RegisterPageFunction = p1.registerPage
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		SelectionGroup = true,
		ref = ReactModule.useCallback(function(p2)
			-- upvalues: RegisterPageFunction (copy), Index (copy)
			RegisterPageFunction(Index, p2)
		end, { Index, RegisterPageFunction }),
		Size = UDim2.new(1, 0, 0, p1.pageHeight),
		Position = UDim2.fromOffset(0, (Index - 1) * (p1.pageHeight + p1.gap))
	}, {
		Item = ReactModule.createElement(GetSduiComponentWrapperFunction(p1.config), {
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
	-- upvalues: Frozen (copy), UseTokensFunction (copy), ReactModule (copy), AppCommonLibModule (copy), ResponsiveModule (copy), UsePreferencesFunction (copy), FFlagSnapScrollOnSnapStart (copy), UseSnappingFeedImpressionsModule (copy), UseSnapScrollFunction (copy), Frozen2 (copy), GuiService (copy), FindAnalyticsFieldFunction (copy), Frozen1 (copy), SduiBuilder (copy), SduiErrors (copy), SnappingFeedPage (copy), SduiFeedContextModule (copy)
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
	local ScrollToIndexFunction = UseSnapScrollFunction({
		scrollingFrame = UseStateResult,
		count = CountFeedItems,
		distanceBetweenItemStarts = if UseStateResult1 > 0 then UseStateResult1 + Largest else 0,
		initialIndex = p1.initialIndex,
		nativeScrollEnabled = IsUsePreferredInputResultMatch,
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
	}).scrollToIndex
	local UseRefResult2 = ReactModule.useRef({})
	local UseResult3 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: UseRefResult2 (copy)
		if p3 then
			UseRefResult2.current[p2] = p3
			
			return
		else
			UseRefResult2.current[p2] = nil
		end
	end, {})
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
	local Elements = {}
	
	if UseStateResult1 > 0 then
		for Index, feedItem in FeedItems do
			local ComponentType = FindAnalyticsFieldFunction("componentType", feedItem.analyticsData or Frozen1) or SduiBuilder.getComponentType(feedItem, SduiContext)
			
			if ComponentType then
				Elements[`Page_{Index}_{ComponentType}`] = ReactModule.createElement(SnappingFeedPage, {
					config = feedItem,
					componentType = ComponentType,
					index = Index,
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
	
	return ReactModule.createElement(SduiFeedContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: Current (copy), UseRefResult (copy)
			return {
				scrollViewPositionChangedSignal = Current,
				verticalScrollingFrameRef = UseRefResult
			}
		end, { Current })
	}, {
		Scroll = ReactModule.createElement("ScrollingFrame", {
			ref = UseResult,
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