-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.7ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagAXVirtualizedFeedVerticalPadding = require(Parent.SharedFlags).FFlagAXVirtualizedFeedVerticalPadding
local FFlagAXSduiFeedBackToTopAndNavClearance = require(Parent.AvatarExperienceFlags).FFlagAXSduiFeedBackToTopAndNavClearance
local FFlagAXSduiFeedSkipScrollWithoutContent = require(Parent.AvatarExperienceFlags).FFlagAXSduiFeedSkipScrollWithoutContent
local FFlagAXFixVirtualizedFeedUpdateDepthModule = require(script.Parent.FFlagAXFixVirtualizedFeedUpdateDepth)
local FoundationModule = require(Parent.Foundation)
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local View = FoundationModule.View
local Loading = FoundationModule.Loading
local IconSize = FoundationModule.Enums.IconSize
local VirtualizedListModule = require(Parent.VirtualizedList)
local FlatList = VirtualizedListModule.FlatList
local ScrollView = VirtualizedListModule.ScrollView
local IsFeedContentScrollableModule = require(script.Parent.isFeedContentScrollable)
local FFlagAXScrollTelemetryIntegration2 = require(Parent.SharedFlags).FFlagAXScrollTelemetryIntegration2
local UseFlatListScrollPerformanceTrackerModule = require(script.Parent.useFlatListScrollPerformanceTracker)
local Properties = { BackgroundTransparency = 1, BorderSizePixel = 0 }
local Style = {
	Selectable = false,
	BackgroundTransparency = 1,
	ScrollBarThickness = 0,
	BorderSizePixel = 0,
	ClipsDescendants = false,
	ElasticBehavior = Enum.ElasticBehavior.Always,
	AutomaticCanvasSize = Enum.AutomaticSize.Y
}
local Config = { backToTop = "Feature.GamePage.Action.BackToTop" }

local function getNativeScrollingFrameRef(p1)
	if p1.current ~= nil then
		local NativeScrollRef = p1.current:getNativeScrollRef()
		
		if NativeScrollRef ~= nil then
			return NativeScrollRef._nativeRef
		end
	end
	return nil
end

local function renderScrollViewSkippingScrollsWithoutContent(Tbl)
	-- upvalues: ReactModule (copy), ScrollView (copy)
	local OnScrollFunction = Tbl.onScroll
	local Copy = table.clone(Tbl)
	
	function Copy.onScroll(Y)
		-- upvalues: OnScrollFunction (copy)
		if OnScrollFunction ~= nil and Y:GetChildren()[1] ~= nil then
			OnScrollFunction(Y)
		end
	end
	
	return ReactModule.createElement(ScrollView, Copy)
end

local function VirtualizedFeedBackToTopButton(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), Button (copy), ButtonVariant (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	return ReactModule.createElement(Button, {
		text = p1.text or UseLocalizationResult.backToTop,
		variant = ButtonVariant.Link,
		onActivated = p1.onActivated
	})
end

local RowAlignXCenterAlignYCenterSizeFull0AutoYPaddingXlarge: string = if FFlagAXSduiFeedBackToTopAndNavClearance then "row align-x-center align-y-center size-full-0 auto-y padding-xlarge" else "row align-y-center align-x-center padding-xlarge"

local function VirtualizedFeedFooterLayout(p1)
	-- upvalues: ReactModule (copy), View (copy), RowAlignXCenterAlignYCenterSizeFull0AutoYPaddingXlarge (copy)
	return ReactModule.createElement(View, {
		tag = RowAlignXCenterAlignYCenterSizeFull0AutoYPaddingXlarge
	}, p1.children)
end

local function createFooterComponent(p1) --[[ Line: 168 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: ReactModule (copy), VirtualizedFeedFooterLayout (copy)
	return if p1.shouldWrap then ReactModule.createElement(VirtualizedFeedFooterLayout, {}, p1.footerContent) else p1.footerContent
end

return ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: FFlagAXVirtualizedFeedVerticalPadding (copy), ReactModule (copy), FFlagAXScrollTelemetryIntegration2 (copy), UseFlatListScrollPerformanceTrackerModule (copy), FFlagAXSduiFeedBackToTopAndNavClearance (copy), FFlagAXFixVirtualizedFeedUpdateDepthModule (copy), IsFeedContentScrollableModule (copy), UserGameSettings (copy), VirtualizedFeedBackToTopButton (copy), Loading (copy), IconSize (copy), View (copy), VirtualizedFeedFooterLayout (copy), FlatList (copy), Properties (copy), Style (copy), FFlagAXSduiFeedSkipScrollWithoutContent (copy), renderScrollViewSkippingScrollsWithoutContent (copy), createFooterComponent (copy)
	local HorizontalPadding = Frame.horizontalPadding or 0
	local VerticalPadding = FFlagAXVirtualizedFeedVerticalPadding and Frame.verticalPadding or 0
	local IsShouldWrapFooter = Frame.shouldWrapFooter ~= false
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), Frame (copy)
		UseRefResult.current = Current
		local FlatListRefFunction: (any) -> () = Frame.flatListRef
		
		if FlatListRefFunction then
			if typeof(FlatListRefFunction) == "function" then
				FlatListRefFunction(Current)
				
				return
			end
			if typeof(FlatListRefFunction) == "table" then
				FlatListRefFunction.current = Current
			end
		end
	end, { Frame.flatListRef })
	
	if FFlagAXScrollTelemetryIntegration2 then
		UseFlatListScrollPerformanceTrackerModule(Frame.scrollPerformanceIntervalName, UseRefResult)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local v1 = nil
	local UseStateResult2_1 = nil
	local v2 = nil
	local Callback = nil
	local UseResult1 = nil
	local Callback1 = nil
	
	if FFlagAXSduiFeedBackToTopAndNavClearance and not FFlagAXFixVirtualizedFeedUpdateDepthModule then
		v1, UseStateResult2_1 = ReactModule.useState(0)
		v2, Callback = ReactModule.useState(0)
		UseResult1 = ReactModule.useCallback(function(_, p1)
			-- upvalues: UseStateResult2_1 (ref)
			UseStateResult2_1(p1)
		end, {})
	end
	if FFlagAXSduiFeedBackToTopAndNavClearance and FFlagAXFixVirtualizedFeedUpdateDepthModule then
		local UseRefResult1 = ReactModule.useRef(0)
		local UseRefResult2 = ReactModule.useRef(0)
		local UseResult3 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy), IsFeedContentScrollableModule (upval), UseRefResult1 (copy), UseRefResult2 (copy), VerticalPadding (copy)
			UseStateResult2(IsFeedContentScrollableModule(UseRefResult1.current, UseRefResult2.current, VerticalPadding))
		end, { VerticalPadding })
		UseResult1 = ReactModule.useCallback(function(_, Current)
			-- upvalues: UseRefResult1 (copy), UseResult3 (copy)
			UseRefResult1.current = Current
			UseResult3()
		end, { UseResult3 })
		Callback1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult2 (copy), UseResult3 (copy)
			UseRefResult2.current = Current
			UseResult3()
		end, { UseResult3 })
	end
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UserGameSettings (upval)
		if UseRefResult.current then
			UseRefResult.current:scrollToOffset({
				offset = 0,
				animated = not UserGameSettings.ReducedMotion
			})
		end
	end, {})
	
	if not FFlagAXSduiFeedBackToTopAndNavClearance then
		local Flag = false
		local NativeRef = nil
		
		if UseRefResult.current == nil then
			Flag = true
		else
			local NativeScrollRef = UseRefResult.current:getNativeScrollRef()
			
			if NativeScrollRef == nil then
				Flag = true
			else
				NativeRef = NativeScrollRef._nativeRef
			end
		end
		if Flag then
			NativeRef = nil
		end
		ReactModule.useEffect(function()
			-- upvalues: NativeRef (copy), UseStateResult2 (copy)
			local Connections = {}
			
			local function sizeChangeHandler() --[[ Line: 259 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: NativeRef (upval), UseStateResult2 (upval)
				if NativeRef ~= nil and NativeRef.current ~= nil then
					local Current = NativeRef.current
					UseStateResult2(Current.AbsoluteWindowSize.Y < Current.AbsoluteCanvasSize.Y)
				end
			end
			
			if NativeRef and NativeRef.current then
				table.insert(Connections, NativeRef.current:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(sizeChangeHandler))
				table.insert(Connections, NativeRef.current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(sizeChangeHandler))
				sizeChangeHandler()
			end
			return function()
				-- upvalues: Connections (copy)
				for _, Connection in Connections do
					Connection:Disconnect()
				end
			end
		end, { NativeRef })
	end
	local ListFooterComponent = nil
	
	if FFlagAXSduiFeedBackToTopAndNavClearance then
		local IsIsEndOfList: boolean = (if FFlagAXFixVirtualizedFeedUpdateDepthModule then UseStateResult else IsFeedContentScrollableModule(v1 or 0, v2 or 0, VerticalPadding)) and Frame.isEndOfList == true
		local ListFooterComponent1 = if Frame.ListFooterComponent then Frame.ListFooterComponent elseif IsIsEndOfList then ReactModule.createElement(VirtualizedFeedBackToTopButton, { text = Frame.scrollToTopLabel, onActivated = UseResult2 }) elseif Frame.isLoading then ReactModule.createElement(Loading, { size = IconSize.Medium }) else nil
		local EndOfListBottomPadding = Frame.endOfListBottomPadding or 0
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: EndOfListBottomPadding (copy)
			return if EndOfListBottomPadding <= 0 then nil else { bottom = UDim.new(0, EndOfListBottomPadding) }
		end, { EndOfListBottomPadding })
		
		if UseMemoResult then
			local CreateElementFunction = ReactModule.createElement
			local Data = { tag = "size-full-0 auto-y", padding = UseMemoResult }
			local T = {}
			local FooterComponent = nil
			
			if ListFooterComponent1 then
				local Data1 = {
					footerContent = ListFooterComponent1,
					shouldWrap = IsShouldWrapFooter
				}
				FooterComponent = createFooterComponent(Data1)
			else
				FooterComponent = nil
			end
			T.FooterContent = FooterComponent
			ListFooterComponent = CreateElementFunction(View, Data, T)
		elseif ListFooterComponent1 then
			local Data = {
				footerContent = ListFooterComponent1,
				shouldWrap = IsShouldWrapFooter
			}
			ListFooterComponent = createFooterComponent(Data)
		end
	else
		local ListFooterComponent2 = if Frame.ListFooterComponent then Frame.ListFooterComponent elseif Frame.isEndOfList and UseStateResult then ReactModule.createElement(VirtualizedFeedBackToTopButton, { text = Frame.scrollToTopLabel, onActivated = UseResult2 }) elseif Frame.isLoading then ReactModule.createElement(Loading, { size = IconSize.Medium }) else nil
		
		if ListFooterComponent2 then
			local Data = {
				footerContent = ListFooterComponent2,
				shouldWrap = IsShouldWrapFooter
			}
			ListFooterComponent = createFooterComponent(Data)
		else
			ListFooterComponent = nil
		end
	end
	local UseResult4 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: Frame (copy)
		if Frame.onScroll then
			Frame.onScroll(ScrollFrame.CanvasPosition.Y)
		end
	end, { Frame.onScroll })
	local UseResult5 = ReactModule.useCallback(function(Frame1: Frame)
		-- upvalues: Frame (copy), FFlagAXSduiFeedBackToTopAndNavClearance (upval), Callback (ref), FFlagAXFixVirtualizedFeedUpdateDepthModule (upval), Callback1 (ref)
		if Frame.onContainerWidthChanged then
			Frame.onContainerWidthChanged(Frame1.AbsoluteSize.X)
		end
		if FFlagAXSduiFeedBackToTopAndNavClearance and Callback then
			Callback(Frame1.AbsoluteSize.Y)
		end
		if FFlagAXFixVirtualizedFeedUpdateDepthModule and Callback1 then
			Callback1(Frame1.AbsoluteSize.Y)
		end
	end, { Frame.onContainerWidthChanged, Callback1 })
	
	return ReactModule.createElement("Frame", {
		BackgroundColor3 = Frame.backgroundColor,
		BackgroundTransparency = if Frame.backgroundTransparency == nil then if Frame.backgroundColor then 0 else 1 else Frame.backgroundTransparency,
		BorderSizePixel = 0,
		Size = Frame.Size or UDim2.new(1, 0, 1, 0),
		ClipsDescendants = Frame.clipsDescendants == nil or Frame.clipsDescendants,
		LayoutOrder = Frame.LayoutOrder,
		[ReactModule.Change.AbsoluteSize] = UseResult5,
		ref = Ref
	}, {
		UIPadding = if HorizontalPadding > 0 or VerticalPadding > 0 then ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, HorizontalPadding),
			PaddingRight = UDim.new(0, HorizontalPadding),
			PaddingTop = UDim.new(0, VerticalPadding),
			PaddingBottom = UDim.new(0, VerticalPadding)
		}) else nil,
		FeedFlatList = ReactModule.createElement(FlatList, {
			UNSTABLE_forceSiblingLayoutUpdate = true,
			showDefaultLoadingIndicators = true,
			data = Frame.data,
			renderItem = Frame.renderItem,
			windowSize = Frame.windowSize or 21,
			initialNumToRender = Frame.initialNumToRender or 8,
			maxToRenderPerBatch = Frame.maxToRenderPerBatch or 1,
			updateCellsBatchingPeriod = Frame.updateCellsBatchingPeriod or 30,
			scrollEventThrottle = Frame.scrollEventThrottle or 0,
			ref = UseResult,
			contentContainerStyle = Properties,
			style = Style,
			onScroll = UseResult4,
			onContentSizeChange = if FFlagAXSduiFeedBackToTopAndNavClearance then UseResult1 else nil,
			onEndReachedThreshold = Frame.onEndReachedThreshold,
			onEndReached = Frame.onEndReached,
			ListHeaderComponent = Frame.ListHeaderComponent,
			ListFooterComponent = ListFooterComponent,
			scrollEnabled = Frame.scrollEnabled,
			renderScrollComponent = if FFlagAXSduiFeedSkipScrollWithoutContent and Frame.skipScrollWithoutContent then renderScrollViewSkippingScrollsWithoutContent else nil
		})
	})
end)