local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local BleedBeyondEdgeModule = require(script.Parent.bleedBeyondEdge)
local UseEntryHandleModule = require(script.Parent.useEntryHandle)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)
local config = {
	zIndex = 0,
	isShown = false,
	left = UDim.new(0, 0),
	span = UDim.new(0, 0)
}

local function usePanelPlacement()
	-- upvalues: TypedReactModule (copy), config (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(config)
	local UseRefResult = TypedReactModule.useRef(nil)
	
	return TypedReactModule.useCallback(function(Object)
		-- upvalues: UseRefResult (copy), UseBindingResult2 (copy), config (upval)
		local CurrentFunction: () -> () = UseRefResult.current
		UseRefResult.current = nil
		
		if CurrentFunction ~= nil then
			CurrentFunction()
		end
		if Object == nil then
			UseBindingResult2(config)
			
			return
		end
		local Parent = Object.Parent
		
		local function sync()
			-- upvalues: Parent (copy), UseBindingResult2 (upval), Object (copy)
			local NoParent = Parent == nil or not Parent:IsA("GuiObject") or Parent.Visible
			UseBindingResult2({
				left = Object.Position.X,
				span = Object.Size.X,
				zIndex = if Parent == nil or not Parent:IsA("GuiObject") then 1 else Parent.ZIndex + 1,
				isShown = if Object.Size.X.Offset > 0 then NoParent else Object.Size.X.Scale > 0 and NoParent
			})
		end
		
		local List = {
			Object:GetPropertyChangedSignal("Position"):Connect(sync),
			Object:GetPropertyChangedSignal("Size"):Connect(sync)
		}
		
		if Parent ~= nil and Parent:IsA("GuiObject") then
			table.insert(List, Parent:GetPropertyChangedSignal("Visible"):Connect(sync))
		end
		sync()
		
		function UseRefResult.current()
			-- upvalues: List (copy)
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	end, { UseBindingResult2 }), UseBindingResult
end

local function DrawerPanel(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), UseMeasureBeforeShowModule (copy), TypedFoundationHooksReactModule (copy), UseEntryHandleModule (copy), UseFocusFrameRefModule (copy), usePanelPlacement (copy), BleedBeyondEdgeModule (copy), FoundationModule (copy), ReactRobloxModule (copy)
	local Layout = p1.layout
	local Entry = p1.surface.entry
	local Key = Entry.key
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.drawerOpen)
	local Transient = Layout.shell.registry.getTransient(Entry.name, Entry.element)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(nil)
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(Layout.reveal(Entry))
	local RefFunction = UseMeasureBeforeShowModuleResult.ref
	local FoundationRootRefFunction = UseMeasureBeforeShowModuleResult.foundationRootRef
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), FoundationRootRefFunction (copy), RefFunction (copy)
		local ScrollingFrame = if p2 then p2:FindFirstAncestorWhichIsA("ScrollingFrame") else nil
		UseStateResult2(ScrollingFrame)
		FoundationRootRefFunction(ScrollingFrame)
		RefFunction(ScrollingFrame)
	end, { RefFunction, FoundationRootRefFunction })
	local Drawer = if Transient then Transient.options.drawer else nil
	local IsFullBleed: boolean = Drawer ~= nil and Drawer.layout == "FullBleed"
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local Medium = if IsFullBleed then 0 else UseTokensResult.Padding.Medium
	local UseEntryHandleModuleResult = UseEntryHandleModule(Layout, Entry, {
		sheet = true,
		scrollingFrame = UseStateResult,
		contentInset = if UseStateResult then Medium else nil
	})
	local FocusFrames = Layout.focusFrames
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p2)
	end, { FocusFrames, Key }))
	local UseOverlayResult = TypedFoundationHooksReactModule.useOverlay()
	local UsePanelPlacementResult, UsePanelPlacementResult2 = usePanelPlacement()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout.safeArea)
	local Surface100 = UseTokensResult.Color.Surface.Surface_100
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UsePanelPlacementResult2 (copy), UseSignalBindingResult (copy), BleedBeyondEdgeModule (upval)
		local MapResult = TypedReactModule.joinBindings({
			placement = UsePanelPlacementResult2,
			insets = UseSignalBindingResult
		}):map(function(p2)
			-- upvalues: BleedBeyondEdgeModule (upval)
			local BleedBeyondEdgeModuleResult = BleedBeyondEdgeModule(p2.insets)
			local Left = p2.placement.left
			local Span = p2.placement.span
			local IsShown = p2.placement.isShown
			
			return {
				topVisible = IsShown and BleedBeyondEdgeModuleResult.top > 0,
				bottomVisible = IsShown and BleedBeyondEdgeModuleResult.bottom > 0,
				topPosition = UDim2.new(Left.Scale, Left.Offset, 0, -BleedBeyondEdgeModuleResult.top),
				bottomPosition = UDim2.new(Left.Scale, Left.Offset, 1, 0),
				topSize = UDim2.new(Span.Scale, Span.Offset, 0, BleedBeyondEdgeModuleResult.top),
				bottomSize = UDim2.new(Span.Scale, Span.Offset, 0, BleedBeyondEdgeModuleResult.bottom)
			}
		end)
		
		return {
			topVisible = MapResult:map(function(p2)
				return p2.topVisible
			end),
			bottomVisible = MapResult:map(function(p2)
				return p2.bottomVisible
			end),
			topPosition = MapResult:map(function(p2)
				return p2.topPosition
			end),
			bottomPosition = MapResult:map(function(p2)
				return p2.bottomPosition
			end),
			topSize = MapResult:map(function(p2)
				return p2.topSize
			end),
			bottomSize = MapResult:map(function(p2)
				return p2.bottomSize
			end),
			zIndex = UsePanelPlacementResult2:map(function(p2)
				return p2.zIndex
			end)
		}
	end, { UsePanelPlacementResult2, UseSignalBindingResult })
	
	local function stripProps(p2, p3)
		-- upvalues: Surface100 (copy), UseMemoResult (copy), TypedReactModule (upval)
		return {
			Active = false,
			BackgroundColor3 = Surface100.Color3,
			BackgroundTransparency = Surface100.Transparency,
			BorderSizePixel = 0,
			Selectable = false,
			Visible = if p3 then UseMemoResult.topVisible else UseMemoResult.bottomVisible,
			Position = if p3 then UseMemoResult.topPosition else UseMemoResult.bottomPosition,
			Size = if p3 then UseMemoResult.topSize else UseMemoResult.bottomSize,
			ZIndex = UseMemoResult.zIndex,
			[TypedReactModule.Tag] = `data-testid={p2}`
		}
	end
	
	local PaddingXMedium: string = if IsFullBleed then "" else " padding-x-medium"
	local Element = TypedReactModule.createElement(FoundationModule.NavigationDrawer, {
		testId = "NavigationDrawerPanel",
		isOpen = UseSignalStateResult,
		width = if Drawer then Drawer.width else nil,
		onClose = TypedReactModule.useCallback(function(p2)
			-- upvalues: Layout (copy)
			Layout.closeDrawer(if p2 == "Swipe" then "swipe" else "shield")
		end, { Layout }),
		swipe = FoundationModule.Enums.SwipeBehavior.Dismiss,
		footer = if Transient and Drawer and Drawer.hasFooter then TypedReactModule.createElement(FoundationModule.View, {
			testId = "NavigationDrawerFooter",
			tag = "size-full-0 auto-y" .. PaddingXMedium
		}, {
			Footer = p1.renderEntry(UseEntryHandleModuleResult, Transient, "footer")
		}) else nil,
		ref = TypedReactModule.useCallback(function(p2)
			-- upvalues: UseFocusFrameRefModuleResult (copy), UsePanelPlacementResult (copy)
			UseFocusFrameRefModuleResult(p2)
			UsePanelPlacementResult(p2)
		end, { UseFocusFrameRefModuleResult, UsePanelPlacementResult })
	}, {
		Content = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y" .. PaddingXMedium,
			ref = UseResult
		}, {
			Screen = if Transient then p1.renderEntry(UseEntryHandleModuleResult, Transient) else nil
		})
	})
	
	return if UseOverlayResult == nil then Element else TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		Drawer = Element,
		InsetStrips = ReactRobloxModule.createPortal(TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Top = TypedReactModule.createElement("Frame", (stripProps("NavigationDrawerTopInset", true))),
			Bottom = TypedReactModule.createElement("Frame", (stripProps("NavigationDrawerBottomInset", false)))
		}), UseOverlayResult)
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), DrawerPanel (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.layout.drawer)
	
	return if UseSignalStateResult == nil then nil else TypedReactModule.createElement(DrawerPanel, {
		key = UseSignalStateResult.entry.key,
		layout = p1.layout,
		renderEntry = p1.renderEntry,
		surface = UseSignalStateResult
	})
end)