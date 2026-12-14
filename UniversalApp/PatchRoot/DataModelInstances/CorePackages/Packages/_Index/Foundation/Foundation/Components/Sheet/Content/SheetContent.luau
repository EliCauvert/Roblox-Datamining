local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ConstantsModule = require(Foundation.Constants)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContextModule = require(Sheet.SheetContext)
local SheetTypeModule = require(Sheet.SheetType)
local FlagsModule = require(Foundation.Utility.Flags)
local ScrollViewModule = require(Foundation.Components.ScrollView)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local DevAssertModule = require(Foundation.Utility.devAssert)
local IsScrollingFrameOverflowingYModule = require(Foundation.Utility.isScrollingFrameOverflowingY)
local UseComposedRefFunction = ReactUtilsModule.useComposedRef

local function _(ScrollFrame): number
	return (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y))
end

local StateLayers = {
	function(YOffset): UDim2
		return UDim2.fromOffset(0, YOffset)
	end,
	function(p1): UDim2
		return UDim2.new(1, 0, 0, (math.max(0, p1.windowSizeY - p1.revealOffset)))
	end,
	function(YOffset): UDim2
		return UDim2.new(1, 0, 0, YOffset)
	end,
	false,
	function(p1: number): UDim2
		return UDim2.new(1, 0, 0, (math.max(0, p1)))
	end,
	function(YOffset): UDim2
		return UDim2.new(1, 0, 0, YOffset)
	end,
	function(p1): UDim2
		return UDim2.fromOffset(0, -p1)
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(Selection, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), SheetContextModule (copy), DevAssertModule (copy), IsScrollingFrameOverflowingYModule (copy), StateLayers (copy), SheetTypeModule (copy), StateLayerAffordanceModule (copy), ViewModule (copy), DashModule (copy), UseComposedRefFunction (copy), FlagsModule (copy), ConstantsModule (copy), ScrollViewModule (copy)
	local UseTokensModuleResult1 = nil
	local SetInnerScrollYFunction = nil
	local SetHasActionsDividerFunction = nil
	local BottomPadding = nil
	local HasFullBleed = nil
	local IsIsReversed1 = nil
	local SetIsContentReversedFunction = nil
	local Callback = nil
	local UseRefResult = nil
	local Callback1 = nil
	local Callback2 = nil
	local IsSheetTypeMatch1 = nil
	local NoSelectable1 = nil
	local CResult = ReactCompilerRuntimeModule.c(88)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseContextResult = ReactModule.useContext(SheetContextModule)
	local InnerScrollingEnabled = UseContextResult.innerScrollingEnabled
	SetInnerScrollYFunction = UseContextResult.setInnerScrollY
	local ActionsHeight = UseContextResult.actionsHeight
	SetHasActionsDividerFunction = UseContextResult.setHasActionsDivider
	BottomPadding = UseContextResult.bottomPadding
	local HasHeader = UseContextResult.hasHeader
	HasFullBleed = UseContextResult.hasFullBleed
	local FullBleedHeight = UseContextResult.fullBleedHeight
	local TestId = UseContextResult.testId
	assert(InnerScrollingEnabled and SetInnerScrollYFunction and ActionsHeight and SetHasActionsDividerFunction and BottomPadding and HasHeader and TestId, "SheetContent must be used within a Sheet")
	local IsIsReversed = Selection.isReversed == true
	IsIsReversed1 = IsIsReversed
	local ContentRevealOffset = if IsIsReversed1 then UseContextResult.contentRevealOffset else nil
	DevAssertModule(not (IsIsReversed1 and HasFullBleed), "Sheet.Content with isReversed=true is unsupported when used with Sheet.FullBleed")
	SetIsContentReversedFunction = UseContextResult.setIsContentReversed
	local CResultEntry: () -> any = CResult[3]
	local CResultEntry1 = CResult[4]
	
	if CResult[1] ~= UseContextResult.setIsContentReversed or CResult[2] ~= IsIsReversed then
		CResultEntry = function()
			-- upvalues: IsIsReversed1 (ref), SetIsContentReversedFunction (ref)
			if IsIsReversed1 and SetIsContentReversedFunction then
				SetIsContentReversedFunction(true)
				
				return function()
					-- upvalues: SetIsContentReversedFunction (upval)
					SetIsContentReversedFunction(false)
				end
			else
				return nil
			end
		end
		
		CResultEntry1 = { IsIsReversed1, SetIsContentReversedFunction }
		CResult[1] = UseContextResult.setIsContentReversed
		CResult[2] = IsIsReversed
		CResult[3] = CResultEntry
		CResult[4] = CResultEntry1
	end
	ReactModule.useLayoutEffect(CResultEntry, CResultEntry1)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	Callback = UseBindingResult2
	UseRefResult = ReactModule.useRef(true)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(0)
	Callback1 = UseBindingResult2_1
	local UseResult = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: IsIsReversed1 (ref), UseRefResult (ref), SetInnerScrollYFunction (ref), IsScrollingFrameOverflowingYModule (upval), Callback1 (ref), SetHasActionsDividerFunction (ref), Callback (ref)
		if IsIsReversed1 and UseRefResult.current then
			ScrollFrame.CanvasPosition = Vector2.new(0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
		end
		SetInnerScrollYFunction(ScrollFrame.CanvasPosition.Y)
		local IsScrollingFrameOverflowingYModule1 = IsScrollingFrameOverflowingYModule(ScrollFrame, 1)
		
		if IsIsReversed1 then
			Callback1(ScrollFrame.AbsoluteWindowSize.Y)
			SetHasActionsDividerFunction(math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y) - ScrollFrame.CanvasPosition.Y > 1)
		else
			SetHasActionsDividerFunction(IsScrollingFrameOverflowingYModule1)
		end
		Callback(IsScrollingFrameOverflowingYModule1)
	end, {
		IsIsReversed1,
		SetHasActionsDividerFunction,
		SetInnerScrollYFunction
	})
	local UseBindingResult3, UseBindingResult2_2 = ReactModule.useBinding(0)
	Callback2 = UseBindingResult2_2
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback2 (ref)
		Callback2(Frame.AbsoluteSize.Y)
	end, {})
	local Position1 = nil
	
	if ContentRevealOffset then
		local CResultEntry2 = CResult[6]
		
		if CResult[5] ~= ContentRevealOffset then
			CResultEntry2 = ContentRevealOffset.map(ContentRevealOffset, StateLayers[1])
			CResult[5] = ContentRevealOffset
			CResult[6] = CResultEntry2
		end
		Position1 = CResultEntry2
	else
		Position1 = nil
	end
	local MapResult = nil
	if ContentRevealOffset then
		local CResultEntry3 = CResult[8]
		
		if CResult[7] ~= ContentRevealOffset then
			local JoinBindingsResult = ReactModule.joinBindings({
				windowSizeY = UseBindingResult1,
				revealOffset = ContentRevealOffset
			})
			CResultEntry3 = JoinBindingsResult.map(JoinBindingsResult, StateLayers[2])
			CResult[7] = ContentRevealOffset
			CResult[8] = CResultEntry3
		end
		MapResult = CResultEntry3
	else
		MapResult = if IsIsReversed1 then UseBindingResult1.map(UseBindingResult1, StateLayers[3]) else nil
	end
	local IsSheetTypeMatch = UseContextResult.sheetType == SheetTypeModule.Bottom
	IsSheetTypeMatch1 = IsSheetTypeMatch
	local _UDim = if Selection.isContentFullBleed then nil else UDim.new(0, UseTokensModuleResult1.Padding.Small)
	local NoIsContentFullBleed: boolean = UseContextResult.sheetType == SheetTypeModule.Side and not Selection.isContentFullBleed
	local NoSelectable = Selection.Selectable == nil or Selection.Selectable
	NoSelectable1 = NoSelectable
	local Selectable = nil
	
	if UseBindingResult then
		local CResultEntry3 = CResult[10]
		
		if CResult[9] ~= NoSelectable then
			CResultEntry3 = UseBindingResult.map(UseBindingResult, function(p1)
				-- upvalues: NoSelectable1 (ref)
				return NoSelectable1 and p1
			end)
			CResult[9] = NoSelectable
			CResult[10] = CResultEntry3
		end
		Selectable = CResultEntry3
	else
		Selectable = nil
	end
	local ContentInteractionSink = nil
	if UseContextResult.isVerticalSheetGesture then
		local Text2 = ("" .. tostring(TestId)) .. "--content--interaction-sink"
		local StateLayer = StateLayers[4]
		
		if StateLayer == false then
			StateLayer = { affordance = StateLayerAffordanceModule.None }
			StateLayers[4] = StateLayer
		end
		local CResultEntry4 = CResult[12]
		
		if CResult[11] ~= Text2 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				Selectable = false,
				ZIndex = 2,
				Size = UDim2.fromScale(1, 1),
				testId = Text2,
				stateLayer = StateLayer,
				onActivated = DashModule.noop
			})
			CResult[11] = Text2
			CResult[12] = CResultEntry4
		end
		ContentInteractionSink = CResultEntry4
	else
		ContentInteractionSink = nil
	end
	local CResultEntry6 = CResult[14]
	
	if CResult[13] ~= ContentInteractionSink then
		CResultEntry6 = ReactModule.createElement("Folder", nil, { ContentInteractionSink = ContentInteractionSink })
		CResult[13] = ContentInteractionSink
		CResult[14] = CResultEntry6
	end
	local UseComposedRefResult = UseComposedRefFunction(UseContextResult.innerScrollingRef, Selection.scrollingFrameRef)
	local Padding = nil
	
	if FlagsModule.FoundationSideSheetInternalDrawer and NoIsContentFullBleed then
		local _UDim1 = UDim.new(0, UseTokensModuleResult1.Padding.Medium)
		local _UDim2 = UDim.new(0, UseTokensModuleResult1.Padding.Medium + UseTokensModuleResult1.Padding.Small)
		local CResultEntry7 = CResult[17]
		
		if CResult[15] ~= _UDim1 or CResult[16] ~= _UDim2 then
			CResultEntry7 = { left = _UDim1, right = _UDim2 }
			CResult[15] = _UDim1
			CResult[16] = _UDim2
			CResult[17] = CResultEntry7
		end
		Padding = CResultEntry7
	else
		Padding = nil
	end
	local Tag = {
		["col align-x-center gap-medium size-full-0 auto-y"] = true,
		["padding-x-medium"] = if FlagsModule.FoundationSideSheetInternalDrawer then not Selection.isContentFullBleed and not NoIsContentFullBleed else not Selection.isContentFullBleed,
		["align-y-bottom"] = IsIsReversed1
	}
	local FullBleedSpacer = nil
	
	if HasFullBleed and FullBleedHeight then
		local MapResult1 = CResult[19]
		
		if CResult[18] ~= FullBleedHeight then
			MapResult1 = FullBleedHeight.map(FullBleedHeight, StateLayers[5])
			CResult[18] = FullBleedHeight
			CResult[19] = MapResult1
		end
		local Text3 = ("" .. tostring(TestId)) .. "--content--full-bleed-spacer"
		local CResultEntry5 = CResult[22]
		
		if CResult[20] ~= MapResult1 or CResult[21] ~= Text3 then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				Size = MapResult1,
				LayoutOrder = ConstantsModule.MIN_LAYOUT_ORDER,
				testId = Text3
			})
			CResult[20] = MapResult1
			CResult[21] = Text3
			CResult[22] = CResultEntry5
		end
		FullBleedSpacer = CResultEntry5
	else
		FullBleedSpacer = nil
	end
	local CResultEntry8 = CResult[24]
	
	if CResult[23] ~= Selection.children then
		CResultEntry8 = ReactModule.createElement(ReactModule.Fragment, nil, Selection.children)
		CResult[23] = Selection.children
		CResult[24] = CResultEntry8
	end
	local JsxResult = CResult[33]
	
	if CResult[25] ~= UseResult1 or (CResult[26] ~= Position1 or CResult[27] ~= MapResult or CResult[28] ~= CResultEntry6 or CResult[29] ~= Padding or CResult[30] ~= Tag or CResult[31] ~= FullBleedSpacer or CResult[32] ~= CResultEntry8) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			onAbsoluteSizeChanged = UseResult1,
			Position = Position1,
			Size = MapResult,
			padding = Padding,
			tag = Tag
		}, {
			FullBleedSpacer = FullBleedSpacer,
			Children = CResultEntry8,
			ContentInteractionSinkContainer = CResultEntry6
		})
		CResult[25] = UseResult1
		CResult[26] = Position1
		CResult[27] = MapResult
		CResult[28] = CResultEntry6
		CResult[29] = Padding
		CResult[30] = Tag
		CResult[31] = FullBleedSpacer
		CResult[32] = CResultEntry8
		CResult[33] = JsxResult
	end
	local Selection1 = CResult[39]
	
	if CResult[34] ~= Selection.NextSelectionDown or CResult[35] ~= Selection.NextSelectionLeft or CResult[36] ~= Selection.NextSelectionRight or CResult[37] ~= Selection.NextSelectionUp or CResult[38] ~= Selectable then
		Selection1 = {
			Selectable = Selectable,
			NextSelectionUp = Selection.NextSelectionUp,
			NextSelectionDown = Selection.NextSelectionDown,
			NextSelectionLeft = Selection.NextSelectionLeft,
			NextSelectionRight = Selection.NextSelectionRight
		}
		local NextSelectionLeft = Selection.NextSelectionLeft
		local NextSelectionRight = Selection.NextSelectionRight
		local NextSelectionUp = Selection.NextSelectionUp
		CResult[34] = Selection.NextSelectionDown
		CResult[35] = NextSelectionLeft
		CResult[36] = NextSelectionRight
		CResult[37] = NextSelectionUp
		CResult[38] = Selectable
		CResult[39] = Selection1
	end
	local Y = Enum.AutomaticSize.Y
	local _UDim2 = nil
	
	if UseContextResult.sheetContentHeight then
		local CResultEntry9 = CResult[41]
		
		if CResult[40] ~= true then
			CResultEntry9 = UseBindingResult3.map(UseBindingResult3, StateLayers[6])
			CResult[40] = true
			CResult[41] = CResultEntry9
		end
		_UDim2 = CResultEntry9
	else
		_UDim2 = UDim2.fromScale(1, 0)
	end
	local CResultEntry10 = CResult[44]
	
	if CResult[42] ~= InnerScrollingEnabled or CResult[43] ~= _UDim2 then
		CResultEntry10 = {
			ScrollingEnabled = InnerScrollingEnabled,
			AutomaticCanvasSize = Y,
			CanvasSize = _UDim2,
			ScrollingDirection = Enum.ScrollingDirection.Y
		}
		CResult[42] = InnerScrollingEnabled
		CResult[43] = _UDim2
		CResult[44] = CResultEntry10
	end
	local _UDim21 = if UseContextResult.sheetContentHeight then UDim2.fromScale(1, 1) else nil
	local Position = nil
	
	if ContentRevealOffset then
		local MapResult2 = CResult[46]
		
		if CResult[45] ~= ContentRevealOffset then
			MapResult2 = ContentRevealOffset.map(ContentRevealOffset, StateLayers[7])
			CResult[45] = ContentRevealOffset
			CResult[46] = MapResult2
		end
		Position = MapResult2
	else
		Position = nil
	end
	local CResultEntry11 = CResult[51]
	
	if CResult[47] ~= UseTokensModuleResult or CResult[48] ~= UseContextResult.hasFullBleed or CResult[49] ~= HasHeader or CResult[50] ~= IsSheetTypeMatch then
		local MapFunction = HasHeader.map
		local v1: (any) -> UDim = CResult[55]
		
		if CResult[52] ~= UseTokensModuleResult or CResult[53] ~= UseContextResult.hasFullBleed or CResult[54] ~= IsSheetTypeMatch then
			v1 = function(p1): UDim
				-- upvalues: HasFullBleed (ref), IsSheetTypeMatch1 (ref), UseTokensModuleResult1 (ref)
				return if p1 or HasFullBleed then UDim.new(0, 0) else UDim.new(0, if IsSheetTypeMatch1 then UseTokensModuleResult1.Padding.Small else UseTokensModuleResult1.Margin.Small)
			end
			
			CResult[52] = UseTokensModuleResult
			CResult[53] = UseContextResult.hasFullBleed
			CResult[54] = IsSheetTypeMatch
			CResult[55] = v1
		end
		CResultEntry11 = MapFunction(HasHeader, v1)
		CResult[47] = UseTokensModuleResult
		CResult[48] = UseContextResult.hasFullBleed
		CResult[49] = HasHeader
		CResult[50] = IsSheetTypeMatch
		CResult[51] = CResultEntry11
	end
	local _UDim3 = nil
	if IsSheetTypeMatch1 then
		local CResultEntry12 = CResult[59]
		
		if CResult[56] ~= UseTokensModuleResult or CResult[57] ~= ActionsHeight or CResult[58] ~= UseContextResult.bottomPadding then
			local MapFunction1 = ActionsHeight.map
			local CResultEntry13: (any) -> UDim = CResult[62]
			
			if CResult[60] ~= UseTokensModuleResult or CResult[61] ~= UseContextResult.bottomPadding then
				CResultEntry13 = function(p1): UDim
					-- upvalues: BottomPadding (ref), UseTokensModuleResult1 (ref)
					return UDim.new(0, p1 + BottomPadding + UseTokensModuleResult1.Margin.Small)
				end
				
				CResult[60] = UseTokensModuleResult
				CResult[61] = UseContextResult.bottomPadding
				CResult[62] = CResultEntry13
			end
			CResultEntry12 = MapFunction1(ActionsHeight, CResultEntry13)
			CResult[56] = UseTokensModuleResult
			CResult[57] = ActionsHeight
			CResult[58] = UseContextResult.bottomPadding
			CResult[59] = CResultEntry12
		end
		_UDim3 = CResultEntry12
	else
		_UDim3 = UDim.new(0, UseTokensModuleResult1.Padding.Small)
	end
	local _UDim4 = if FlagsModule.FoundationSideSheetInternalDrawer and NoIsContentFullBleed then nil else _UDim
	local Padding1 = CResult[67]
	
	if CResult[63] ~= _UDim or CResult[64] ~= CResultEntry11 or CResult[65] ~= _UDim3 or CResult[66] ~= _UDim4 then
		Padding1 = {
			top = CResultEntry11,
			bottom = _UDim3,
			left = _UDim,
			right = _UDim4
		}
		CResult[63] = _UDim
		CResult[64] = CResultEntry11
		CResult[65] = _UDim3
		CResult[66] = _UDim4
		CResult[67] = Padding1
	end
	local NoIsSheetTypeMatch1 = not IsSheetTypeMatch1 or HasHeader
	local OnCanvasPositionChanged: (any) -> () = CResult[71]
	
	if CResult[68] ~= UseContextResult.setHasActionsDivider or (CResult[69] ~= UseContextResult.setInnerScrollY or CResult[70] ~= IsIsReversed) then
		OnCanvasPositionChanged = function(ScrollFrame)
			-- upvalues: IsIsReversed1 (ref), UseRefResult (ref), SetHasActionsDividerFunction (ref), SetInnerScrollYFunction (ref)
			if IsIsReversed1 then
				UseRefResult.current = math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y) - ScrollFrame.CanvasPosition.Y <= 1
				SetHasActionsDividerFunction(not UseRefResult.current)
			end
			SetInnerScrollYFunction(ScrollFrame.CanvasPosition.Y)
		end
		
		local SetInnerScrollY = UseContextResult.setInnerScrollY
		CResult[68] = UseContextResult.setHasActionsDivider
		CResult[69] = SetInnerScrollY
		CResult[70] = IsIsReversed
		CResult[71] = OnCanvasPositionChanged
	end
	local Text = ("" .. tostring(TestId)) .. "--content"
	local SizeFull: string = if ContentRevealOffset then "size-full" else "fill size-full-0 auto-y"
	local CResultEntry2 = CResult[85]
	
	if CResult[72] ~= Ref or CResult[73] ~= UseResult or CResult[74] ~= UseComposedRefResult or CResult[75] ~= JsxResult or (CResult[76] ~= Selection1 or (CResult[77] ~= CResultEntry10 or CResult[78] ~= _UDim21 or CResult[79] ~= Position or CResult[80] ~= Padding1 or CResult[81] ~= NoIsSheetTypeMatch1 or CResult[82] ~= OnCanvasPositionChanged or CResult[83] ~= Text or CResult[84] ~= SizeFull)) then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(ScrollViewModule, {
			ZIndex = 1,
			scrollingFrameRef = UseComposedRefResult,
			selection = Selection1,
			scroll = CResultEntry10,
			Size = _UDim21,
			Position = Position,
			padding = Padding1,
			ClipsDescendants = NoIsSheetTypeMatch1,
			onCanvasPositionChanged = OnCanvasPositionChanged,
			onAbsoluteCanvasSizeChanged = UseResult,
			onAbsoluteWindowSizeChanged = UseResult,
			testId = Text,
			tag = SizeFull,
			ref = Ref
		}, JsxResult)
		CResult[72] = Ref
		CResult[73] = UseResult
		CResult[74] = UseComposedRefResult
		CResult[75] = JsxResult
		CResult[76] = Selection1
		CResult[77] = CResultEntry10
		CResult[78] = _UDim21
		CResult[79] = Position
		CResult[80] = Padding1
		CResult[81] = NoIsSheetTypeMatch1
		CResult[82] = OnCanvasPositionChanged
		CResult[83] = Text
		CResult[84] = SizeFull
		CResult[85] = CResultEntry2
	end
	if not ContentRevealOffset then
		return CResultEntry2
	end
	local Text1 = ("" .. tostring(TestId)) .. "--content--viewport"
	local CResultEntry14 = CResult[88]
	
	if CResult[86] ~= CResultEntry2 or CResult[87] ~= Text1 then
		CResultEntry14 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ClipsDescendants = true,
			ZIndex = 1,
			tag = "fill size-full-0",
			testId = Text1
		}, { ScrollView = CResultEntry2 })
		CResult[86] = CResultEntry2
		CResult[87] = Text1
		CResult[88] = CResultEntry14
	end
	return CResultEntry14
end))