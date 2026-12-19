local Parent = script:FindFirstAncestor("AppShell").Parent
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local IsOpaqueModule = require(Parent.AppShell.isOpaque)
local OverSplitRectModule = require(Parent.AppShell.overSplitRect)
local SupportEdgeModule = require(Parent.AppShell.supportEdge)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local UseEntryHandleModule = require(script.Parent.useEntryHandle)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)
local UsePageMotionModule = require(script.Parent.usePageMotion)
local UseSplitPaneFocusBridgeModule = require(script.Parent.useSplitPaneFocusBridge)
local Body = {
	top = 0,
	position = UDim2.new(),
	size = UDim2.fromScale(1, 1)
}
local config = { x = 0, y = 0, width = 0, height = 0 }

local function _(p1: number): number
	return p1 * 1000
end

local _ = function()
	return require(script.Parent.PaneResizer)
end

local _ = function()
	return require(script.Parent.SupportPaneControls)
end

local function rectPosition(Vector): UDim2
	return UDim2.fromOffset(Vector.x, Vector.y)
end

local function rectSize(Vector): UDim2
	return UDim2.fromOffset(Vector.width, Vector.height)
end

local _ = function(Position, Size, p1, ZIndex)
	-- upvalues: TypedReactModule (copy)
	return {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = Position,
		Size = Size,
		ZIndex = ZIndex,
		[TypedReactModule.Tag] = `data-testid={p1}`
	}
end

local function surfaceOf(SurfacesResult, Key)
	for _, value in { SurfacesResult.main, SurfacesResult.support } do
		for _, value1 in value do
			if value1.entry.key == Key then
				return value1
			end
		end
	end
	return nil
end

local _ = function(p1, p2)
	-- upvalues: surfaceOf (copy)
	local SurfaceOfResult = surfaceOf(p1, p2)
	
	return SurfaceOfResult ~= nil and SurfaceOfResult.isShown
end

local _ = function(p1, p2)
	-- upvalues: surfaceOf (copy)
	local SurfaceOfResult = surfaceOf(p1, p2)
	
	return SurfaceOfResult ~= nil and (SurfaceOfResult.isShown or SurfaceOfResult.isOutgoing)
end

local _ = function(p1, p2): boolean
	-- upvalues: surfaceOf (copy)
	local SurfaceOfResult = surfaceOf(p1, p2)
	
	return SurfaceOfResult ~= nil and (SurfaceOfResult.isCurrent and not SurfaceOfResult.isShown)
end

local function headerState(SurfacesResult, HeaderKey)
	local v1 = false
	local v2 = false
	local v3 = false
	
	for _, value in { SurfacesResult.main, SurfacesResult.support } do
		for _, value1 in value do
			if value1.headerKey == HeaderKey then
				v1 = v1 or value1.visible
				v2 = v2 or value1.visible and not value1.isOutgoing
				v3 = v3 or value1.isUnderOverlay
			end
		end
	end
	return v1, v2, v3
end

local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: UseFocusFrameRefModule (copy), TypedReactModule (copy), UseMeasureBeforeShowModule (copy), surfaceOf (copy), SignalsReactModule (copy), UseEntryHandleModule (copy)
	local Layout = p1.layout
	local Entry = p1.entry
	local Key = Entry.key
	local FocusFrames = Layout.focusFrames
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p2)
	end, { FocusFrames, Key }))
	local RefFunction = UseMeasureBeforeShowModule(Layout.reveal(Entry)).ref
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseFocusFrameRefModuleResult (copy), RefFunction (copy)
		UseFocusFrameRefModuleResult(p2)
		RefFunction(p2)
	end, { UseFocusFrameRefModuleResult, RefFunction })
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2)
		-- upvalues: Layout (copy), Key (copy), surfaceOf (upval)
		local SurfaceOfResult = surfaceOf(Layout.surfaces(p2), Key)
		
		return SurfaceOfResult ~= nil and SurfaceOfResult.isShown
	end, { Layout, Key })))
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2)
		-- upvalues: Layout (copy), Key (copy), surfaceOf (upval)
		local SurfaceOfResult = surfaceOf(Layout.surfaces(p2), Key)
		
		return SurfaceOfResult ~= nil and (SurfaceOfResult.isShown or SurfaceOfResult.isOutgoing)
	end, { Layout, Key })))
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: Layout (copy), Key (copy), surfaceOf (upval)
		local SurfaceOfResult = surfaceOf(Layout.surfaces(p2), Key)
		
		return SurfaceOfResult ~= nil and (SurfaceOfResult.isCurrent and not SurfaceOfResult.isShown)
	end, { Layout, Key })))
	local Motion = p1.motion
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: Motion (copy), Key (copy)
		return Motion.position(Key)
	end, { Motion, Key })
	local Name = Entry.name
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: Layout (copy), Key (copy)
		return Layout.shell.isEntryActive(Key)
	end, { Layout, Key })
	local UseResult1 = TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: UseMemoResult1 (copy), Layout (copy), Name (copy)
		return UseMemoResult1(p2) and Layout.shell.navigation.currentRoute(p2) == Name
	end, { Layout, UseMemoResult1, Name })
	local GetResult = Layout.shell.registry.get(Entry.name)
	local UseRefResult = TypedReactModule.useRef(nil)
	local UseEntryHandleModuleResult = UseEntryHandleModule(Layout, Entry, {
		chromeLayout = Layout.chromeLayoutOf(Key),
		contentBleedTop = p1.contentBleedTop,
		getLoadingHost = TypedReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy)
			return UseRefResult.current
		end, {})
	})
	local RenderEntryResult = if GetResult then p1.renderEntry(UseEntryHandleModuleResult, GetResult) else nil
	
	if RenderEntryResult ~= nil and GetResult ~= nil then
		RenderEntryResult = TypedReactModule.createElement(require(script.Parent.NavigationTtiEntry), {
			route = Layout.shell.analyticsNameOf(Entry.name, Entry.routeParameters),
			isActive = UseResult1
		}, { Screen = RenderEntryResult })
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		LoadingHost = TypedReactModule.createElement("Frame", {
			ref = UseRefResult,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Visible = UseSignalBindingResult2,
			ZIndex = p1.zIndex,
			[TypedReactModule.Tag] = `data-testid=LoadingHost-{Entry.name}`
		}),
		Surface = TypedReactModule.createElement("Frame", {
			ref = UseResult,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Interactable = UseSignalBindingResult,
			Position = UseMemoResult,
			Size = UDim2.fromScale(1, 1),
			Visible = UseSignalBindingResult1,
			ZIndex = p1.zIndex,
			[TypedReactModule.Tag] = `data-testid=Surface-{Entry.name}`
		}, { Screen = RenderEntryResult })
	})
end)
local MemoResult1 = TypedReactModule.memo(function(p1)
	return p1.renderHeader(p1.headerKey)
end)

local _ = function(p1, p2)
	return if p1 and not p1.fillsArea then p2 else 0
end

local MemoResult2 = TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedFoundationHooksReactModule (copy), TypedReactModule (copy)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.layout.openWindowFrame)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	return TypedReactModule.createElement("UICorner", {
		CornerRadius = TypedReactModule.useMemo(function()
			-- upvalues: UseSignalBindingResult (copy), UseTokensResult (copy)
			return UseSignalBindingResult:map(function(p2): UDim
				-- upvalues: UseTokensResult (upval)
				local Medium = UseTokensResult.Radius.Medium
				
				return UDim.new(0, if p2 and not p2.fillsArea then Medium else 0)
			end)
		end, { UseSignalBindingResult, UseTokensResult })
	})
end)
local MemoResult3 = TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), TypedFoundationHooksReactModule (copy), MemoResult1 (copy), MemoResult2 (copy)
	local Layout = p1.layout
	local TopEntryKey = p1.topEntryKey
	local BarHeight = p1.barHeight
	local UseSignalStateResult = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: TopEntryKey (copy), Layout (copy)
		if TopEntryKey == "" then
			Layout.openWindowFrame(p2)
			
			return false
		else
			return Layout.chromeLayoutOf(TopEntryKey).getHeight(p2) > 0
		end
	end, { Layout, TopEntryKey }))
	local Medium = TypedFoundationHooksReactModule.useTokens().Radius.Medium
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout.openWindowFrame)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), BarHeight (copy), UseSignalBindingResult (copy), Medium (copy)
		return TypedReactModule.joinBindings({ height = BarHeight, frame = UseSignalBindingResult }):map(function(Vector): UDim2
			-- upvalues: Medium (upval)
			local Frame = Vector.frame
			
			return UDim2.new(1, 0, 0, Vector.height * 2 + (if Frame and not Frame.fillsArea then Medium else 0))
		end)
	end, { BarHeight, UseSignalBindingResult, Medium })
	
	return TypedReactModule.createElement(if UseSignalStateResult then "CanvasGroup" else "Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = if UseSignalStateResult then UseMemoResult else UDim2.fromScale(1, 1),
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = `data-testid=HeaderBar-{p1.headerKey}`
	}, {
		Bar = TypedReactModule.createElement(MemoResult1, {
			renderHeader = p1.renderHeader,
			headerKey = p1.headerKey
		}),
		WindowCorner = if UseSignalStateResult then TypedReactModule.createElement(MemoResult2, { layout = Layout }) else nil
	})
end)

local function PageScrim(p1)
	-- upvalues: TypedReactModule (copy), SignalsReactModule (copy)
	local Layout = p1.layout
	local HeaderKey = p1.headerKey
	local Backdrop = p1.backdrop
	
	return TypedReactModule.createElement("TextButton", {
		Active = true,
		AutoButtonColor = false,
		BackgroundColor3 = Backdrop.Color3,
		BackgroundTransparency = Backdrop.Transparency,
		BorderSizePixel = 0,
		Position = p1.position,
		Selectable = false,
		Size = p1.size,
		Text = "",
		Visible = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2): boolean
			-- upvalues: Layout (copy), HeaderKey (copy)
			return Layout.surfaces(p2).scrimHeaderKey == HeaderKey
		end, { Layout, HeaderKey }))),
		ZIndex = 0,
		[TypedReactModule.Tag] = `data-testid=PageScrim-{HeaderKey}`
	})
end

local MemoResult4 = TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), headerState (copy), SignalsReactModule (copy), MemoResult (copy), MemoResult2 (copy), PageScrim (copy), MemoResult3 (copy), MemoResult1 (copy)
	local Layout = p1.layout
	local HeaderKey = p1.headerKey
	local IsPaneInteractable = p1.isPaneInteractable
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2): boolean
		-- upvalues: headerState (upval), Layout (copy), HeaderKey (copy), IsPaneInteractable (copy)
		local _, HeaderStateResult2, HeaderStateResult3 = headerState(Layout.surfaces(p2), HeaderKey)
		
		return HeaderStateResult2 and (IsPaneInteractable and not HeaderStateResult3)
	end, { Layout, HeaderKey, IsPaneInteractable })))
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding((TypedReactModule.useCallback(function(p2)
		-- upvalues: headerState (upval), Layout (copy), HeaderKey (copy)
		return (headerState(Layout.surfaces(p2), HeaderKey))
	end, { Layout, HeaderKey })))
	local Motion = p1.motion
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: Motion (copy), HeaderKey (copy)
		return Motion.coverVisible(HeaderKey)
	end, { Motion, HeaderKey })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: Motion (copy), HeaderKey (copy)
		return Motion.clipsToPane(HeaderKey)
	end, { Motion, HeaderKey })
	local UseRefResult = TypedReactModule.useRef(nil)
	local ContentFrames = p1.contentFrames
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), ContentFrames (copy)
		local Current = UseRefResult.current
		
		if ContentFrames == nil or Current == nil then
			return nil
		else
			ContentFrames[Current] = true
			
			return function()
				-- upvalues: ContentFrames (copy), Current (copy)
				ContentFrames[Current] = nil
			end
		end
	end, { ContentFrames })
	local Elements = {}
	local t = {}
	local Largest = 0
	
	for _, surface in p1.surfaces do
		local Surface = surface.surface
		Largest = math.max(Largest, surface.zIndex)
		Elements[Surface.entry.key] = TypedReactModule.createElement(MemoResult, {
			layout = Layout,
			renderEntry = p1.renderEntry,
			entry = Surface.entry,
			zIndex = surface.zIndex,
			motion = Motion,
			contentBleedTop = p1.bodyTop
		})
	end
	local Key = if #p1.surfaces > 0 then p1.surfaces[#p1.surfaces].surface.entry.key else ""
	local HasRenderHeader = p1.renderHeader ~= nil
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(TypedReactModule.useCallback(function(p2)
		-- upvalues: Key (copy), HasRenderHeader (copy), Layout (copy)
		return if Key == "" or not HasRenderHeader then 0 else Layout.chromeLayoutOf(Key).getHeight(p2)
	end, { Layout, Key, HasRenderHeader }))
	local IsWindow = p1.surfaces[1].surface.isWindow
	local MapResult = UseSignalBindingResult2:map(function(YOffset): UDim2
		return UDim2.fromOffset(0, YOffset)
	end)
	local MapResult1 = UseSignalBindingResult2:map(function(p2): UDim2
		return UDim2.new(1, 0, 1, -p2)
	end)
	Elements.Cover = if IsWindow then TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Interactable = false,
		Position = MapResult,
		Size = MapResult1,
		Visible = UseMemoResult,
		ZIndex = Largest + 1,
		[TypedReactModule.Tag] = `data-testid=PageCover-{HeaderKey}`
	}, {
		Fill = TypedReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Interactable = false,
			BackgroundColor3 = Motion.coverColor,
			BackgroundTransparency = Motion.coverTransparency,
			Position = UseSignalBindingResult2:map(function(p2): UDim2
				return UDim2.fromOffset(0, -p2)
			end),
			Size = UseSignalBindingResult2:map(function(YOffset): UDim2
				return UDim2.new(1, 0, 1, YOffset)
			end)
		}, {
			WindowCorner = TypedReactModule.createElement(MemoResult2, { layout = Layout })
		})
	}) else TypedReactModule.createElement("Frame", {
		BackgroundColor3 = Motion.coverColor,
		BackgroundTransparency = Motion.coverTransparency,
		BorderSizePixel = 0,
		Interactable = false,
		Position = MapResult,
		Size = MapResult1,
		Visible = UseMemoResult,
		ZIndex = Largest + 1,
		[TypedReactModule.Tag] = `data-testid=PageCover-{HeaderKey}`
	})
	local Scrim = p1.scrim
	t.Scrim = if Scrim then TypedReactModule.createElement(PageScrim, {
		layout = Layout,
		headerKey = HeaderKey,
		backdrop = Scrim,
		position = p1.bodyPosition,
		size = p1.bodySize
	}) else nil
	local RenderHeader = p1.renderHeader
	
	if RenderHeader == nil or not IsWindow then
		if RenderHeader ~= nil then
			t.Header = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1),
				Visible = UseSignalBindingResult1,
				ZIndex = Largest + 2,
				[TypedReactModule.Tag] = `data-testid=HeaderBar-{HeaderKey}`
			}, {
				Bar = TypedReactModule.createElement(MemoResult1, { renderHeader = RenderHeader, headerKey = HeaderKey })
			})
		end
	else
		t.Header = TypedReactModule.createElement(MemoResult3, {
			layout = Layout,
			renderHeader = RenderHeader,
			headerKey = HeaderKey,
			topEntryKey = Key,
			barHeight = UseSignalBindingResult2,
			visible = UseSignalBindingResult1,
			zIndex = Largest + 2
		})
	end
	t.WindowCorner = if IsWindow then TypedReactModule.createElement(MemoResult2, { layout = Layout }) else nil
	
	if IsWindow then
		for i, element in Elements do
			t[i] = element
		end
	else
		t.Body = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = UseMemoResult1,
			Position = p1.bodyPosition,
			Size = p1.bodySize,
			ZIndex = 1,
			[TypedReactModule.Tag] = `data-testid=PageBody-{HeaderKey}`
		}, Elements)
	end
	return TypedReactModule.createElement("Frame", {
		ref = UseRefResult,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = IsWindow,
		Interactable = UseSignalBindingResult,
		Position = p1.position,
		Size = p1.size,
		Visible = UseSignalBindingResult1,
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = `data-testid=HeaderKey-{HeaderKey}`
	}, t)
end, function(p2, p3): boolean
	-- upvalues: TypedTutilsModule (copy)
	if not TypedTutilsModule.shallowEqual(p2, p3, { surfaces = true }) or #p2.surfaces ~= #p3.surfaces then
		return false
	end
	for i, surface in p2.surfaces do
		local Surface = p3.surfaces[i]
		
		if surface.surface.entry ~= Surface.surface.entry or surface.zIndex ~= Surface.zIndex then
			return false
		end
	end
	return true
end)

local function mount(Elements, Main, p4, Layout, RenderEntry, RenderHeader, p5, Backdrop, p6)
	-- upvalues: IsOpaqueModule (copy), TypedReactModule (copy), MemoResult4 (copy)
	local HeaderKeys = {}
	local t = {}
	
	for ZIndex, Surface in Main do
		local List = t[Surface.headerKey]
		
		if List == nil then
			List = {}
			t[Surface.headerKey] = List
			table.insert(HeaderKeys, Surface.headerKey)
		end
		table.insert(List, { surface = Surface, zIndex = ZIndex })
	end
	for _, headerKey in HeaderKeys do
		local Entry = t[headerKey]
		local v4 = if p5 == nil or not Entry[1].surface.isWindow then if p6 == nil or not Entry[#Entry].surface.isOverSplit then p4 else p6 else p5
		local v5 = false
		
		for _, value in Entry do
			local GetResult = Layout.shell.registry.get(value.surface.entry.name)
			v5 = v5 or GetResult ~= nil and not IsOpaqueModule(GetResult)
		end
		Elements[headerKey] = TypedReactModule.createElement(MemoResult4, {
			layout = Layout,
			renderEntry = RenderEntry,
			renderHeader = RenderHeader,
			headerKey = headerKey,
			surfaces = Entry,
			zIndex = v4.zIndex + Entry[1].zIndex,
			position = v4.position,
			size = v4.size,
			isPaneInteractable = v4.isInteractable,
			contentFrames = v4.contentFrames,
			motion = v4.motion,
			bodyPosition = v4.body.position,
			bodySize = v4.body.size,
			bodyTop = v4.body.top,
			scrim = if Backdrop == nil or not v5 then nil else Backdrop
		})
	end
end

local function useContentBleed(Layout)
	-- upvalues: TypedReactModule (copy)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(Layout.contentBleed.get)
	TypedReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), Layout (copy)
		UseStateResult2(Layout.contentBleed.get())
		
		return Layout.contentBleed.subscribe(UseStateResult2)
	end, { Layout })
	
	return UseStateResult
end

return function(p7)
	-- upvalues: SignalsReactModule (copy), useContentBleed (copy), TypedFoundationHooksReactModule (copy), UsePageMotionModule (copy), TypedReactModule (copy), SignalsModule (copy), UseSplitPaneFocusBridgeModule (copy), config (copy), rectPosition (copy), rectSize (copy), OverSplitRectModule (copy), SupportEdgeModule (copy), Body (copy), mount (copy), FoundationModule (copy)
	local Layout = p7.layout
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout.composition)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Layout.baseComposition)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(Layout.openWindowFrame)
	local UseSignalBindingResult3 = SignalsReactModule.useSignalBinding(Layout.beyondAppArea)
	local UseContentBleedResult = useContentBleed(Layout)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UsePageMotionModuleResult = UsePageMotionModule(Layout, UseTokensResult)
	TypedReactModule.useEffect(function()
		-- upvalues: Layout (copy), SignalsModule (upval)
		local Shell = Layout.shell
		local v6 = 0
		
		return SignalsModule.createEffect(function(p8)
			-- upvalues: Shell (copy), v6 (ref)
			local PanesResult = Shell.panes(p8)
			local CountSupport: number = if PanesResult.mode == "split" then #PanesResult.support else 0
			
			if v6 == 0 and CountSupport > 0 then
				Shell.splitPaneTelemetry.logSupportRouteOpened()
			end
			v6 = CountSupport
		end)
	end, { Layout })
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.supportShape)
	local config1 = {
		support = UseSignalStateResult.hasSupport,
		isSupportEdge = UseSignalStateResult.isSupportEdge,
		supportExpanded = UseSignalStateResult.supportExpanded
	}
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Layout.surfaces)
	local Direction = UseSignalStateResult.direction
	local Current = TypedReactModule.useRef({}).current
	UseSplitPaneFocusBridgeModule(Layout, Current, Direction)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: config (upval), rectPosition (upval), rectSize (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), OverSplitRectModule (upval), TypedReactModule (upval), UseSignalBindingResult3 (copy), SupportEdgeModule (upval)
		local function rect(UseSignalBindingResult, Callback)
			-- upvalues: config (upval), rectPosition (upval), rectSize (upval)
			local function _(p8)
				-- upvalues: Callback (copy), config (upval)
				return Callback(p8) or config
			end
			
			return {
				position = UseSignalBindingResult:map(function(p8)
					-- upvalues: rectPosition (upval), Callback (copy), config (upval)
					return rectPosition(Callback(p8) or config)
				end),
				size = UseSignalBindingResult:map(function(p8)
					-- upvalues: rectSize (upval), Callback (copy), config (upval)
					return rectSize(Callback(p8) or config)
				end)
			}
		end
		
		local function contentOf(p8)
			return p8.regions.content
		end
		
		local function supportOf(p8)
			return p8.regions.support
		end
		
		local JoinBindingsResult = TypedReactModule.joinBindings({
			current = UseSignalBindingResult,
			bleed = UseSignalBindingResult3
		})
		
		local function _(p8)
			return if p8.current.variant == "splitRight" then p8.bleed else { left = 0, top = 0, right = 0, bottom = 0 }
		end
		
		return {
			content = rect(UseSignalBindingResult, contentOf),
			overSplit = rect(UseSignalBindingResult1, OverSplitRectModule),
			support = rect(UseSignalBindingResult, supportOf),
			baseContent = rect(UseSignalBindingResult1, contentOf),
			baseSupport = rect(UseSignalBindingResult1, supportOf),
			supportBackground = {
				position = JoinBindingsResult:map(function(p8): UDim2
					-- upvalues: config (upval)
					local Support = p8.current.regions.support or config
					
					return UDim2.fromOffset(Support.x, Support.y - (if p8.current.variant == "splitRight" then p8.bleed else { left = 0, top = 0, right = 0, bottom = 0 }).top)
				end),
				size = JoinBindingsResult:map(function(p8): UDim2
					-- upvalues: config (upval)
					local Support = p8.current.regions.support or config
					local Bleed = if p8.current.variant == "splitRight" then p8.bleed else { left = 0, top = 0, right = 0, bottom = 0 }
					
					return UDim2.fromOffset(Support.width + Bleed.right, Support.height + Bleed.top + Bleed.bottom)
				end)
			},
			resizer = UseSignalBindingResult:map(function(p8): UDim2
				-- upvalues: config (upval), SupportEdgeModule (upval)
				return UDim2.fromOffset(SupportEdgeModule.x(p8) - 12, (p8.regions.support or config).y)
			end)
		}
	end, { UseSignalBindingResult, UseSignalBindingResult1 })
	local UseResult = TypedReactModule.useCallback(function(p8)
		-- upvalues: Layout (copy), SupportEdgeModule (upval), UseSignalBindingResult (copy)
		Layout.shell.layoutMode.setSupportWidth(SupportEdgeModule.widthAfterDrag(UseSignalBindingResult:getValue(), p8.X))
	end, { Layout, UseSignalBindingResult })
	local v6 = false
	
	for _, value in UseSignalStateResult1.support do
		v6 = v6 or value.visible
	end
	local NoSupportExpanded = not config1.supportExpanded
	local config2 = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseMemoResult.content.position,
		Size = UseMemoResult.content.size,
		ZIndex = 1000,
		[TypedReactModule.Tag] = "data-testid=ContentPane",
		Interactable = NoSupportExpanded
	}
	local v7: number = if config1.supportExpanded then 4 elseif config1.isSupportEdge and not p7.isResizable and not v6 then 3 else 1
	local t = {}
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult2 (copy), config (upval)
		return {
			position = UseSignalBindingResult2:map(function(p8): UDim2
				-- upvalues: config (upval)
				if p8 then
					local _Rect = p8.rect
					
					return (UDim2.fromOffset(_Rect.x, _Rect.y))
				else
					return (UDim2.fromOffset(config.x, config.y))
				end
			end),
			size = UseSignalBindingResult2:map(function(p8): UDim2
				-- upvalues: config (upval)
				if p8 then
					local _Rect = p8.rect
					
					return (UDim2.fromOffset(_Rect.width, _Rect.height))
				else
					return (UDim2.fromOffset(config.width, config.height))
				end
			end)
		}
	end, { UseSignalBindingResult2 })
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: UseContentBleedResult (copy)
		return {
			position = UDim2.new(0, 0, 0, -UseContentBleedResult.top),
			size = UDim2.new(1, 0, 1, UseContentBleedResult.top + UseContentBleedResult.bottom),
			top = UseContentBleedResult.top
		}
	end, { UseContentBleedResult })
	mount(t, UseSignalStateResult1.main, {
		position = UseMemoResult.baseContent.position,
		size = UseMemoResult.baseContent.size,
		zIndex = 1000,
		isInteractable = NoSupportExpanded,
		contentFrames = Current,
		motion = UsePageMotionModuleResult.main,
		body = UseMemoResult2
	}, Layout, p7.renderEntry, p7.renderHeader, {
		position = UseMemoResult1.position,
		size = UseMemoResult1.size,
		zIndex = 1000,
		isInteractable = NoSupportExpanded,
		contentFrames = Current,
		motion = UsePageMotionModuleResult.main,
		body = Body
	}, UseTokensResult.Color.Common.Backdrop, {
		isInteractable = true,
		position = UseMemoResult.overSplit.position,
		size = UseMemoResult.overSplit.size,
		zIndex = 5000,
		contentFrames = Current,
		motion = UsePageMotionModuleResult.main,
		body = UseMemoResult2
	})
	mount(t, UseSignalStateResult1.support, {
		isInteractable = true,
		position = UseMemoResult.baseSupport.position,
		size = UseMemoResult.baseSupport.size,
		zIndex = v7 * 1000,
		motion = UsePageMotionModuleResult.support,
		body = UseMemoResult2
	}, Layout, p7.renderEntry, p7.renderHeader, nil)
	local t1 = {}
	local config3 = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseMemoResult.support.position,
		Size = UseMemoResult.support.size,
		ZIndex = v7 * 1000 + 1000 - 1,
		[TypedReactModule.Tag] = "data-testid=SupportPane",
		Interactable = not UseSignalStateResult1.isSupportUnderOverlay
	}
	
	if config1.support then
		t1.Controls = TypedReactModule.createElement(require(script.Parent.SupportPaneControls), { layout = Layout })
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		ContentPane = TypedReactModule.createElement("Frame", config2),
		Entries = TypedReactModule.createElement(TypedReactModule.Fragment, nil, t),
		SupportBackground = if v6 then TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UseMemoResult.supportBackground.position,
			Size = UseMemoResult.supportBackground.size,
			ZIndex = v7 * 1000,
			[TypedReactModule.Tag] = "data-testid=SupportBackground"
		}, {
			DetailBackground = TypedReactModule.createElement(FoundationModule.View, { tag = "bg-surface-0 size-full" })
		}) else nil,
		SupportPane = if config1.support then TypedReactModule.createElement("Frame", config3, t1) else nil,
		SupportResizer = if config1.support and config1.isSupportEdge then TypedReactModule.createElement(require(script.Parent.PaneResizer), {
			hitWidth = 24,
			position = UseMemoResult.resizer,
			isInteractive = p7.isResizable == true,
			zIndex = (if p7.isResizable or v6 then 3 else 2) * 1000,
			onDrag = if p7.isResizable then UseResult else nil
		}) else nil
	})
end