-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local View = FoundationModule.View
local UseDeviceInsetsFunction = ResponsiveModule.useDeviceInsets
local PageConstantsModule = require(AppPageShell.PageConstants)
local PageContextModule = require(AppPageShell.PageContext)
local PageStickyHeaderModule = require(AppPageShell.PageStickyHeader)
local _ = require(AppPageShell.PageTypes)
local PageWholeContentModule = require(AppPageShell.PageWholeContent)
local PullToRefreshSpinnerModule = require(AppPageShell.PullToRefreshSpinner)
local CreateFeedContextAdapterModule = require(AppPageShell.createFeedContextAdapter)
local CreatePageScrollStoreModule = require(AppPageShell.createPageScrollStore)
local ResolveCompositionTagsModule = require(AppPageShell.resolveCompositionTags)
local ComputeStickyOffsetModule = require(AppPageShell.computeStickyOffset)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAppPageShellScrollTelemetry = SharedFlagsModule.FFlagAppPageShellScrollTelemetry
local FFlagSduiPageListContent = SharedFlagsModule.FFlagSduiPageListContent
local PageContentMode = PageConstantsModule.PageContentMode
local Frozen = table.freeze({
	contentMode = PageContentMode.Scroll,
	content = table.freeze({})
})

local function buildTag(p1, p2)
	return if p2 then `{p1} {p2}` else p1
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: Frozen (copy), UseDeviceInsetsFunction (copy), ReactModule (copy), ComputeStickyOffsetModule (copy), CreatePageScrollStoreModule (copy), FFlagAppPageShellScrollTelemetry (copy), FFlagSduiPageListContent (copy), PageContentMode (copy), SignalsModule (copy), SignalsReactModule (copy), CreateFeedContextAdapterModule (copy), ResolveCompositionTagsModule (copy), AppPageShell (copy), PageWholeContentModule (copy), PullToRefreshSpinnerModule (copy), PageContextModule (copy), View (copy), PageStickyHeaderModule (copy)
	local ContentConfig = p1.contentConfig or Frozen
	local ContentMode = ContentConfig.contentMode
	local OnScrollToEnd = p1.onScrollToEnd
	local OnScrollToEndThreshold = p1.onScrollToEndThreshold
	local Composition = p1.composition
	local Chrome = p1.chrome
	local StickyHeaderSlot = p1.stickyHeaderSlot
	local Height = if Chrome then Chrome.height else 0
	local ScrollAwayHeight = if Chrome then Chrome.scrollAwayHeight or Chrome.height else 0
	local LiveHeightBinding = if Chrome then Chrome.liveHeightBinding else nil
	local UseMemoResult = nil
	local Top = UseDeviceInsetsFunction().top
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: LiveHeightBinding (copy), Height (copy), ComputeStickyOffsetModule (upval), ScrollAwayHeight (copy), Top (copy)
		if LiveHeightBinding == nil or Height <= 0 then
			return nil
		else
			return LiveHeightBinding:map(function(p2): number
				-- upvalues: ComputeStickyOffsetModule (upval), ScrollAwayHeight (upval), Top (upval), Height (upval)
				return (math.clamp(-ComputeStickyOffsetModule(p2, ScrollAwayHeight, Top), 0, Height))
			end)
		end
	end, { LiveHeightBinding, Height, ScrollAwayHeight, Top })
	local UseRefResult = ReactModule.useRef(OnScrollToEnd)
	UseRefResult.current = OnScrollToEnd
	local ScrollPerformanceIntervalName = p1.scrollPerformanceIntervalName
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CreatePageScrollStoreModule (upval), FFlagAppPageShellScrollTelemetry (upval), ScrollPerformanceIntervalName (copy)
		return CreatePageScrollStoreModule(if FFlagAppPageShellScrollTelemetry then ScrollPerformanceIntervalName else nil)
	end, {})
	local UseRefResult1 = ReactModule.useRef(nil)
	local OnRefresh = p1.onRefresh
	local HasOnRefresh = OnRefresh ~= nil
	
	if FFlagSduiPageListContent then
		local HasOnRefresh1 = OnRefresh ~= nil
		local IsContentModeMatch = ContentMode == PageContentMode.List
		HasOnRefresh = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), HasOnRefresh1 (copy), IsContentModeMatch (copy), UseMemoResult1 (copy)
			return SignalsModule.createComputed(function(p2): boolean
				-- upvalues: HasOnRefresh1 (upval), IsContentModeMatch (upval), UseMemoResult1 (upval)
				return HasOnRefresh1 and (not IsContentModeMatch or UseMemoResult1.getScrollingFrame(p2) ~= nil)
			end)
		end, { UseMemoResult1, HasOnRefresh1, IsContentModeMatch })))
	end
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: CreateFeedContextAdapterModule (upval), UseMemoResult1 (copy), UseRefResult1 (copy)
		return CreateFeedContextAdapterModule(UseMemoResult1, UseRefResult1)
	end, { UseMemoResult1, UseRefResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult2 (copy)
		return function()
			-- upvalues: UseMemoResult2 (upval)
			UseMemoResult2.destroy()
		end
	end, { UseMemoResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult1 (copy), OnScrollToEndThreshold (copy)
		UseMemoResult1.setEndReachedThreshold(OnScrollToEndThreshold)
	end, { UseMemoResult1, OnScrollToEndThreshold })
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseMemoResult1 (copy), UseRefResult (copy)
		return SignalsModule.createEffect(function(p2)
			-- upvalues: UseMemoResult1 (upval), UseRefResult (upval)
			if UseMemoResult1.getIsEndReached(p2) and UseRefResult.current ~= nil then
				UseRefResult.current()
			end
		end)
	end, { UseMemoResult1 })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: Height (copy), UseMemoResult (ref)
		if Height <= 0 then
			return nil
		elseif UseMemoResult == nil then
			return table.freeze({ top = UDim.new(0, Height) })
		else
			return table.freeze({
				top = UseMemoResult:map(function(p2): UDim
					-- upvalues: Height (upval)
					return UDim.new(0, Height - p2)
				end)
			})
		end
	end, { Height, UseMemoResult })
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult2 (copy), UseMemoResult1 (copy), ContentMode (copy)
		return {
			scrollViewPositionChangedSignal = UseMemoResult2.scrollViewPositionChangedSignal,
			verticalScrollingFrameRef = UseMemoResult2.verticalScrollingFrameRef,
			scrollStore = UseMemoResult1,
			contentMode = ContentMode
		}
	end, { UseMemoResult1, UseMemoResult2, ContentMode })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: ResolveCompositionTagsModule (upval), Composition (copy)
		return ResolveCompositionTagsModule(Composition)
	end, { Composition })
	local Element1 = nil
	
	if FFlagSduiPageListContent and ContentMode == PageContentMode.List then
		local Content = ContentConfig.content
		Element1 = ReactModule.createElement(require(AppPageShell.PageListContent), {
			layoutOrder = 3,
			zIndex = 1,
			scrollStore = UseMemoResult1,
			scrollingFrameRef = UseRefResult1,
			items = Content.items,
			itemSpacing = Content.itemSpacing,
			sidecarSlot = Content.sidecarSlot,
			contentTopPadding = p1.contentTopPadding,
			contentBottomPadding = p1.contentBottomPadding,
			chromeDisplacement = UseMemoResult,
			tag = UseMemoResult5.body,
			size = UDim2.new(1, 0, 0, 0),
			flexMode = Enum.UIFlexMode.Fill
		})
		
		if Content.wrapper ~= nil then
			Element1 = ReactModule.createElement(Content.wrapper, nil, Element1)
		end
	else
		Element1 = ReactModule.createElement(PageWholeContentModule, {
			layoutOrder = 3,
			zIndex = 1,
			scrollStore = UseMemoResult1,
			scrollingFrameRef = UseRefResult1,
			slots = ContentConfig.content.contentSlot,
			contentTopPadding = p1.contentTopPadding,
			contentBottomPadding = p1.contentBottomPadding,
			chromeDisplacement = UseMemoResult,
			tag = UseMemoResult5.body,
			size = UDim2.new(1, 0, 0, 0),
			flexMode = Enum.UIFlexMode.Fill
		})
	end
	local Element2 = if HasOnRefresh then ReactModule.createElement(PullToRefreshSpinnerModule, {
		LayoutOrder = 2,
		onRefresh = OnRefresh,
		scrollingFrameRef = UseRefResult1,
		appEventName = p1.appEventName
	}) else nil
	local CreateElementFunction2 = ReactModule.createElement
	local Provider = PageContextModule.Provider
	local Data = { value = UseMemoResult4 }
	local T = {}
	local CreateElementFunction1 = ReactModule.createElement
	local Data1 = { tag = "col size-full", padding = UseMemoResult3 }
	local T1 = {}
	local CreateElementFunction = ReactModule.createElement
	local Root = UseMemoResult5.root
	local Data2 = {
		tag = if Root then `col size-full {Root}` else "col size-full",
		ref = Ref
	}
	local T2 = {}
	local Element = nil
	
	if StickyHeaderSlot ~= nil and next(StickyHeaderSlot) ~= nil then
		local Header = UseMemoResult5.header
		Element = ReactModule.createElement(PageStickyHeaderModule, {
			slots = StickyHeaderSlot,
			chromeHeight = ScrollAwayHeight,
			backgroundStyle = p1.stickyBackgroundStyle,
			tag = if Header then `col size-full-0 auto-y {Header}` else "col size-full-0 auto-y",
			topPadding = p1.stickyTopPadding
		})
	else
		Element = nil
	end
	T2.Sticky = Element
	T2.Refresh = Element2
	T2.Content = Element1
	T1.Root = CreateElementFunction(View, Data2, T2)
	T.ChromeInset = CreateElementFunction1(View, Data1, T1)
	
	return CreateElementFunction2(Provider, Data, T)
end))