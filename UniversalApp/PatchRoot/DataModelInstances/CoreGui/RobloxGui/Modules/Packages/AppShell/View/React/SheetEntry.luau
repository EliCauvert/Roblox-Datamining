local Parent = script:FindFirstAncestor("AppShell").Parent
local ShouldUseDeviceSafeInsetsModule = require(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local TransientBodyModule = require(script.Parent.TransientBody)
local LayerSurfacesModule = require(script.Parent.layerSurfaces)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)

local function resolveSheetSnapPoints(p1)
	if p1.fullScreen or p1.overlayHeight <= 0 then
		return p1.routeSnapPoints
	end
	local Largest = math.max(2, p1.overlayHeight - math.max(0, p1.headerBarHeight))
	local RouteSnapPoints = p1.routeSnapPoints
	
	if not RouteSnapPoints then
		local ContentHeight = p1.contentHeight
		
		return if ContentHeight and Largest < ContentHeight then { Largest } else nil
	end
	local Smallests = {}
	
	for i, routeSnapPoint in RouteSnapPoints do
		Smallests[i] = math.min(if routeSnapPoint <= 1 then routeSnapPoint * p1.screenHeight else routeSnapPoint, Largest)
	end
	return Smallests
end

return function(p2)
	-- upvalues: SignalsReactModule (copy), UseFocusFrameRefModule (copy), TypedReactModule (copy), UseMeasureBeforeShowModule (copy), ShouldUseDeviceSafeInsetsModule (copy), resolveSheetSnapPoints (copy), LayerSurfacesModule (copy), FoundationModule (copy), TransientBodyModule (copy)
	local Layout = p2.layout
	local Entry = p2.surface.entry
	local Key = Entry.key
	local IsClosing = p2.isClosing
	local TransientPresentation = Layout.transientPresentation
	local SheetResult = TransientPresentation.sheet(Key)
	local UseSignalStateResult = SignalsReactModule.useSignalState(SheetResult.scrollingFrame)
	local FocusFrames = Layout.focusFrames
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p3)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setEntry(Key, p3)
	end, { FocusFrames, Key }))
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(SheetResult.reveal)
	local FoundationRootRefFunction = UseMeasureBeforeShowModuleResult.foundationRootRef
	local RefFunction = UseMeasureBeforeShowModuleResult.ref
	local UseFocusFrameRefModuleResult1 = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p3)
		-- upvalues: FocusFrames (copy), Key (copy)
		return FocusFrames.setDefault(Key, p3)
	end, { FocusFrames, Key }))
	local UseResult = TypedReactModule.useCallback(function(p3)
		-- upvalues: UseFocusFrameRefModuleResult1 (copy), RefFunction (copy)
		UseFocusFrameRefModuleResult1(p3)
		RefFunction(p3)
	end, { UseFocusFrameRefModuleResult1, RefFunction })
	local Copy = table.clone(p2.surface.props)
	Copy.ref = TypedReactModule.useCallback(function(p3)
		-- upvalues: UseFocusFrameRefModuleResult (copy), FoundationRootRefFunction (copy)
		UseFocusFrameRefModuleResult(p3)
		FoundationRootRefFunction(p3)
	end, { UseFocusFrameRefModuleResult, FoundationRootRefFunction })
	Copy.isOpen = not IsClosing
	local PromotesTo = p2.surface.promotesTo
	local SnapPoints = p2.surface.props.snapPoints
	local FullScreen = p2.surface.fullScreen
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(TransientPresentation.overlayHeight)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(TransientPresentation.screenHeight)
	local ActiveChromeLayoutFunction = Layout.activeChromeLayout
	local SafeAreaFunction = Layout.safeArea
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p3)
		-- upvalues: ActiveChromeLayoutFunction (copy), ShouldUseDeviceSafeInsetsModule (copy), SafeAreaFunction (copy)
		local ActiveChromeLayoutResult = ActiveChromeLayoutFunction(p3)
		local HeightDelta = ActiveChromeLayoutResult.getHeight(p3) - ActiveChromeLayoutResult.getContentBleed().top
		
		return if ShouldUseDeviceSafeInsetsModule then HeightDelta else HeightDelta - SafeAreaFunction(p3).top
	end, { ActiveChromeLayoutFunction, SafeAreaFunction }))
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(SheetResult.contentHeight)
	local SetContentHeightFunction = SheetResult.setContentHeight
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: resolveSheetSnapPoints (upval), SnapPoints (copy), FullScreen (copy), UseSignalStateResult1 (copy), UseSignalStateResult2 (copy), UseSignalStateResult3 (copy), UseSignalStateResult4 (copy)
		return (resolveSheetSnapPoints({
			routeSnapPoints = SnapPoints,
			fullScreen = FullScreen,
			overlayHeight = UseSignalStateResult1,
			screenHeight = UseSignalStateResult2,
			headerBarHeight = UseSignalStateResult3,
			contentHeight = UseSignalStateResult4
		}))
	end, {
		SnapPoints, FullScreen, UseSignalStateResult1, UseSignalStateResult2,
		UseSignalStateResult3, UseSignalStateResult4
	})
	local NoUseMemoResult: boolean = SnapPoints == nil and UseMemoResult == nil
	local HasUseMemoResult: boolean = SnapPoints == nil and UseMemoResult ~= nil
	Copy.snapPoints = UseMemoResult
	TypedReactModule.useEffect(function()
		-- upvalues: HasUseMemoResult (copy), UseSignalStateResult (copy), SetContentHeightFunction (copy)
		if HasUseMemoResult and UseSignalStateResult ~= nil then
			local function check()
				-- upvalues: UseSignalStateResult (copy), SetContentHeightFunction (upval)
				if UseSignalStateResult.AbsoluteCanvasSize.Y < UseSignalStateResult.AbsoluteWindowSize.Y then
					SetContentHeightFunction(nil)
				end
			end
			
			local Connection = UseSignalStateResult:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(check)
			local Connection1 = UseSignalStateResult:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(check)
			
			return function()
				-- upvalues: Connection (copy), Connection1 (copy)
				Connection:Disconnect()
				Connection1:Disconnect()
			end
		else
			return nil
		end
	end, {
		HasUseMemoResult,
		UseSignalStateResult,
		SetContentHeightFunction
	})
	local UseRefResult = TypedReactModule.useRef(0)
	local CountSnapPoints = if PromotesTo == nil or SnapPoints == nil or SnapPoints[#SnapPoints] ~= 1 then nil else #SnapPoints
	
	function Copy.onSnapPointChanged(p3, Current)
		-- upvalues: NoUseMemoResult (copy), SetContentHeightFunction (copy), CountSnapPoints (copy), p2 (copy), UseRefResult (copy), IsClosing (copy), LayerSurfacesModule (upval), Layout (copy), Key (copy), PromotesTo (copy)
		if NoUseMemoResult then
			SetContentHeightFunction(p3)
		end
		if CountSnapPoints == nil then return end
		local DefaultSnapPointIndex = p2.surface.props.defaultSnapPointIndex or 1
		local Current1 = UseRefResult.current
		UseRefResult.current = Current
		
		if Current ~= CountSnapPoints or CountSnapPoints <= Current1 or Current == DefaultSnapPointIndex or IsClosing then return end
		local LayerSurfacesResult = LayerSurfacesModule.layerSurfaces(Layout.surfaces(false), p2.layer)
		local LayerSurfacesResultEntry = LayerSurfacesResult[#LayerSurfacesResult]
		
		if LayerSurfacesResultEntry and LayerSurfacesResultEntry.entry.key == Key and PromotesTo then
			Layout.shell.commands.navigate(PromotesTo)
		end
	end
	
	function Copy.onClose()
		-- upvalues: IsClosing (copy), TransientPresentation (copy), Key (copy), Layout (copy)
		if IsClosing then
			TransientPresentation.sheetClosed(Key)
			
			return
		else
			TransientPresentation.markSelfClosed(Key)
			Layout.shell.commands.dismissByUser(Key)
		end
	end
	
	local TitleKey = p2.surface.titleKey
	
	return TypedReactModule.createElement(FoundationModule.Sheet.Root, Copy, {
		Header = if TitleKey then TypedReactModule.createElement(FoundationModule.Sheet.Header, nil, {
			Title = TypedReactModule.createElement(TransientBodyModule.TitleText, { titleKey = TitleKey })
		}) else nil,
		Content = TypedReactModule.createElement(FoundationModule.Sheet.Content, { scrollingFrameRef = SheetResult.setScrollingFrame }, {
			Screen = TypedReactModule.createElement(TransientBodyModule.TransientBody, {
				container = "Sheet",
				layout = Layout,
				renderEntry = p2.renderEntry,
				entry = Entry,
				scrollingFrame = UseSignalStateResult,
				bodyRef = UseResult
			})
		})
	})
end