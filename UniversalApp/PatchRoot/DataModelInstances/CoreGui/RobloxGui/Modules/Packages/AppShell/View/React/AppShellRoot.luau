local Parent = script:FindFirstAncestor("AppShell").Parent
local CompositionStyleSheetModule = require(Parent.AppComposition.View.React.CompositionStyleSheet)
local AppFocusProviderModule = require(Parent.AppFocus.View.React.AppFocusProvider)
local PageErrorBoundaryModule = require(Parent.ErrorRecovery.View.React.PageErrorBoundary)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local DrawerEntryModule = require(script.Parent.DrawerEntry)
local NotificationEntryModule = require(script.Parent.NotificationEntry)
local SnackbarEntryModule = require(script.Parent.SnackbarEntry)
local SplitPaneLayoutModule = require(script.Parent.SplitPaneLayout)
local TransientLayerModule = require(script.Parent.TransientLayer)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)
local UseOverlayFunction = TypedFoundationHooksReactModule.useOverlay

local function defaultRenderEntry(Entry, p1, p2)
	-- upvalues: TypedReactModule (copy)
	local LoadFunction = p1.load
	
	if LoadFunction == nil then
		return nil
	end
	local LoadResult = LoadFunction()
	
	if p2 == nil then
		return TypedReactModule.createElement(LoadResult.react(), { entry = Entry })
	end
	local Slots = LoadResult.slots
	local Slot = if Slots then Slots[p2] else nil
	local React = if Slot then Slot.react else nil
	
	if React == nil then
		error(`{p1.name} declares slot {p2} but its page module has no React loader for it`)
	end
	return TypedReactModule.createElement(React(), { entry = Entry })
end

local function _(ZIndex, p3)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = ZIndex
	}, p3)
end

local function EntryRender(p3)
	return p3.render()
end

return function(p3)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), UseOverlayFunction (copy), defaultRenderEntry (copy), PageErrorBoundaryModule (copy), EntryRender (copy), UseFocusFrameRefModule (copy), CompositionStyleSheetModule (copy), SplitPaneLayoutModule (copy), TransientLayerModule (copy), DrawerEntryModule (copy), NotificationEntryModule (copy), SnackbarEntryModule (copy), AppFocusProviderModule (copy)
	local Layout = p3.layout
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.isResolved)
	local Shell = Layout.shell
	TypedReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), Shell (copy)
		if UseSignalStateResult then
			Shell.reportReadyToRender()
		end
	end, { Shell, UseSignalStateResult })
	local UseOverlayResult = UseOverlayFunction()
	local TransientPresentation = Layout.transientPresentation
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseOverlayResult (copy), TransientPresentation (copy)
		return if UseOverlayResult == nil then nil else TransientPresentation.setOverlay(UseOverlayResult)
	end, { TransientPresentation, UseOverlayResult })
	local RenderEntry = p3.renderEntry or defaultRenderEntry
	local UseResult = TypedReactModule.useCallback(function(p4, p5, p6)
		-- upvalues: TypedReactModule (upval), PageErrorBoundaryModule (upval), EntryRender (upval), RenderEntry (copy)
		return TypedReactModule.createElement(PageErrorBoundaryModule, { route = p5.name }, TypedReactModule.createElement(EntryRender, {
			render = function()
				-- upvalues: RenderEntry (upval), p4 (copy), p5 (copy), p6 (copy)
				return RenderEntry(p4, p5, p6)
			end
		}))
	end, { RenderEntry })
	local FocusFrames = Layout.focusFrames
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p4)
		-- upvalues: FocusFrames (copy)
		FocusFrames.setRoot(p4)
		
		return function()
			-- upvalues: FocusFrames (upval)
			FocusFrames.setRoot(nil)
		end
	end, { FocusFrames }))
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout.appArea)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult (copy)
		return UseSignalBindingResult:map(function(Vector): UDim2
			return UDim2.fromOffset(Vector.x, Vector.y)
		end)
	end, { UseSignalBindingResult })
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(Layout.guiSize)
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy)
		return TypedReactModule.joinBindings({
			area = UseSignalBindingResult,
			gui = UseSignalBindingResult1
		}):map(function(p4): UDim2
			return UDim2.new(1, p4.area.width - p4.gui.X, 1, p4.area.height - p4.gui.Y)
		end)
	end, { UseSignalBindingResult, UseSignalBindingResult1 })
	
	return if UseSignalStateResult then TypedReactModule.createElement(AppFocusProviderModule, nil, {
		Shell = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ref = UseFocusFrameRefModuleResult,
			Size = UDim2.fromScale(1, 1)
		}, {
			BackgroundLayer = if p3.backgroundLayer == nil then nil else TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ZIndex = 0,
				Size = UDim2.fromScale(1, 1)
			}, { Layer = p3.backgroundLayer }),
			AppArea = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Position = UseMemoResult,
				Size = UseMemoResult1,
				[TypedReactModule.Tag] = "data-testid=AppArea"
			}, {
				Panes = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 1,
					Size = UDim2.fromScale(1, 1)
				}, {
					CompositionStyleSheet = TypedReactModule.createElement(CompositionStyleSheetModule),
					SplitPaneLayout = TypedReactModule.createElement(SplitPaneLayoutModule, {
						layout = Layout,
						renderEntry = UseResult,
						renderHeader = p3.renderHeader,
						isResizable = p3.isResizable
					})
				}),
				AffixedLayer = if p3.affixedLayer == nil then nil else TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					ZIndex = 2,
					Size = UDim2.fromScale(1, 1)
				}, { Layer = p3.affixedLayer }),
				TransientLayer = TypedReactModule.createElement(TransientLayerModule, {
					layer = "context",
					layout = Layout,
					renderEntry = UseResult,
					spotlightField = p3.spotlightField
				}),
				AppTransientLayer = TypedReactModule.createElement(TransientLayerModule, {
					layer = "app",
					layout = Layout,
					renderEntry = UseResult,
					spotlightField = p3.spotlightField
				}),
				Drawer = TypedReactModule.createElement(DrawerEntryModule, { layout = Layout, renderEntry = UseResult }),
				Notification = TypedReactModule.createElement(NotificationEntryModule, { layout = Layout }),
				Snackbar = TypedReactModule.createElement(SnackbarEntryModule, { layout = Layout })
			})
		})
	}) else nil
end