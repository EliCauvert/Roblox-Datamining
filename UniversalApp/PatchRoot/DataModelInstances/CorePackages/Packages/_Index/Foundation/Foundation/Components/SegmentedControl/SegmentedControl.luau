local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.ControlState)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local UseAnimatedHighlightModule = require(Foundation.Utility.useAnimatedHighlight)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local SegmentModule = require(script.Parent.Segment)
local UseSegmentedControlVariantsModule = require(script.Parent.useSegmentedControlVariants)
local FlagsModule = require(Foundation.Utility.Flags)
local config = {
	testId = "--foundation-segmented-control",
	ZIndex = 1,
	size = require(Foundation.Enums.InputSize).Medium,
	variant = require(Foundation.Enums.SegmentedControlVariant).Filled,
	fillBehavior = FillBehaviorModule.Fit
}
local list = {
	function(Vector): UDim2
		return UDim2.fromOffset(Vector.X, Vector.Y)
	end,
	function(Vector): UDim2
		return UDim2.fromOffset(Vector.X, Vector.Y)
	end,
	function(Entry): UDim2
		return UDim2.fromOffset(Entry[1], Entry[2])
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), FlagsModule (copy), UseTokensModule (copy), UseSegmentedControlVariantsModule (copy), FillBehaviorModule (copy), ReactModule (copy), UseAnimatedHighlightModule (copy), list (copy), WithCommonPropsModule (copy), SegmentModule (copy), DashModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Variant1 = nil
	local Fill = nil
	local UseRefResult = nil
	local UseRefResult1 = nil
	local UseMemoResult1 = nil
	local Callback = nil
	local UseResult = nil
	local Callback1 = nil
	local CResult = ReactCompilerRuntimeModule.c(50)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local Variant = if FlagsModule.FoundationSegmentedControlBeta then WithDefaultsModuleResult1.variant else nil
	Variant1 = Variant
	local FillBehavior = if FlagsModule.FoundationSegmentedControlBeta then WithDefaultsModuleResult1.fillBehavior else nil
	Fill = FillBehavior
	local UseTokensModuleResult = UseTokensModule()
	local UseSegmentedControlVariantsModuleResult = UseSegmentedControlVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult1.size, if FlagsModule.FoundationSegmentedControlBeta then Variant1 else nil, if FlagsModule.FoundationSegmentedControlBeta then Fill else nil, WithDefaultsModuleResult1.isCircular)
	local IsFillMatch = if FlagsModule.FoundationSegmentedControlBeta then Fill == FillBehaviorModule.Fill else nil
	UseRefResult = ReactModule.useRef(nil)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = {}
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	UseRefResult1 = ReactModule.useRef(CResultEntry)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (ref), WithDefaultsModuleResult1 (ref), ReactModule (upval)
		local Current = UseRefResult1.current
		
		for _, segment in WithDefaultsModuleResult1.segments do
			if segment.ref then
				Current[segment.id] = segment.ref
			elseif not Current[segment.id] then
				Current[segment.id] = ReactModule.createRef()
			end
		end
		return Current
	end, { WithDefaultsModuleResult1.segments })
	UseMemoResult1 = UseMemoResult
	local UseAnimatedHighlightModuleResult = UseAnimatedHighlightModule(WithDefaultsModuleResult1.value, p2 or UseRefResult, UseMemoResult1, if FlagsModule.FoundationSegmentedControlBeta then WithDefaultsModuleResult1.size else nil, if FlagsModule.FoundationSegmentedControlBeta then Fill else nil)
	local ActiveItemHeight = UseAnimatedHighlightModuleResult.activeItemHeight
	local HighlightPosition = UseAnimatedHighlightModuleResult.highlightPosition
	local HighlightWidth = UseAnimatedHighlightModuleResult.highlightWidth
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.new(0, 0))
	Callback = UseBindingResult2
	local Tag = UseSegmentedControlVariantsModuleResult.container.tag
	UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback (ref)
		Callback(Frame.AbsoluteSize)
	end, { Tag })
	local UseResult1 = ReactModule.useCallback(function(p3)
		-- upvalues: WithDefaultsModuleResult1 (ref), UseResult (ref)
		if WithDefaultsModuleResult1.onAbsoluteSizeChanged then
			WithDefaultsModuleResult1.onAbsoluteSizeChanged(p3)
		end
		UseResult(p3)
	end, {
		WithDefaultsModuleResult1.onAbsoluteSizeChanged,
		UseResult
	})
	local UseResult2 = ReactModule.useCallback(function(p3): number
		-- upvalues: UseMemoResult1 (ref), WithDefaultsModuleResult1 (ref)
		local YDelta = 0
		
		if p3.current then
			local Current = UseMemoResult1[WithDefaultsModuleResult1.value].current
			
			if Current then
				YDelta = Current.AbsolutePosition.Y - p3.current.AbsolutePosition.Y
			end
		end
		return YDelta
	end, { WithDefaultsModuleResult1.value })
	Callback1 = UseResult2
	local SizeFull0AutoY = if FlagsModule.FoundationSegmentedControlBeta and IsFillMatch then "size-full-0 auto-y" else nil
	local MapResult = nil
	
	if FlagsModule.FoundationSegmentedControlBeta then
		MapResult = if IsFillMatch then nil else UseBindingResult.map(UseBindingResult, list[1])
	else
		local CResultEntry1 = CResult[10]
		
		if CResult[9] ~= true then
			CResultEntry1 = UseBindingResult.map(UseBindingResult, list[2])
			CResult[9] = true
			CResult[10] = CResultEntry1
		end
		MapResult = CResultEntry1
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = SizeFull0AutoY, Size = MapResult })
	local TestId = WithDefaultsModuleResult.testId
	local Stroke = UseSegmentedControlVariantsModuleResult.container.stroke
	local CResultEntry1 = CResult[16]
	
	if CResult[11] ~= p2 or CResult[12] ~= TestId or CResult[13] ~= Stroke or CResult[14] ~= Tag or CResult[15] ~= UseResult1 then
		CResultEntry1 = WithDefaultsModule({
			tag = UseSegmentedControlVariantsModuleResult.container.tag,
			stroke = if FlagsModule.FoundationSegmentedControlBeta then UseSegmentedControlVariantsModuleResult.container.stroke else nil,
			ref = p2 or UseRefResult,
			testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--segments-container"
		}, { onAbsoluteSizeChanged = UseResult1 })
		CResult[11] = p2
		CResult[12] = TestId
		CResult[13] = Stroke
		CResult[14] = Tag
		CResult[15] = UseResult1
		CResult[16] = CResultEntry1
	end
	local Segments = WithDefaultsModuleResult1.segments
	local IsCircular = WithDefaultsModuleResult.isCircular
	local OnActivated = WithDefaultsModuleResult.onActivated
	local Size = WithDefaultsModuleResult.size
	local TestId1 = WithDefaultsModuleResult.testId
	local Value = WithDefaultsModuleResult.value
	local CResultEntry2: (any, number) -> any = CResult[25]
	
	if CResult[17] ~= IsCircular or CResult[18] ~= OnActivated or CResult[19] ~= Size or CResult[20] ~= TestId1 or CResult[21] ~= Value or CResult[22] ~= Variant or CResult[23] ~= FillBehavior or CResult[24] ~= UseMemoResult then
		CResultEntry2 = function(p3, p4: number)
			-- upvalues: ReactModule (upval), SegmentModule (upval), WithDefaultsModuleResult1 (ref), FlagsModule (upval), Variant1 (ref), Fill (ref), UseMemoResult1 (ref)
			return ReactModule.createElement(ReactModule.Fragment, { key = tostring(p3.id) }, {
				Segment = ReactModule.createElement(SegmentModule, {
					id = p3.id,
					size = WithDefaultsModuleResult1.size,
					variant = if FlagsModule.FoundationSegmentedControlBeta then Variant1 else nil,
					fillBehavior = if FlagsModule.FoundationSegmentedControlBeta then Fill else nil,
					isCircular = WithDefaultsModuleResult1.isCircular,
					text = p3.text,
					icon = p3.icon,
					isActive = p3.id == WithDefaultsModuleResult1.value,
					onActivated = WithDefaultsModuleResult1.onActivated,
					LayoutOrder = (p4 - 1) * 2 + 1,
					testId = `{WithDefaultsModuleResult1.testId}--segment-{p7.id}`,
					ref = UseMemoResult1[p3.id]
				})
			})
		end
		
		CResult[17] = IsCircular
		CResult[18] = OnActivated
		CResult[19] = Size
		CResult[20] = TestId1
		CResult[21] = Value
		CResult[22] = Variant
		CResult[23] = FillBehavior
		CResult[24] = UseMemoResult
		CResult[25] = CResultEntry2
	end
	local Packed = table.pack(DashModule.map(Segments, CResultEntry2))
	local Segments1 = WithDefaultsModuleResult.segments
	local CResultEntry3 = CResult[29]
	
	if CResult[26] ~= Segments1 or CResult[27] ~= CResultEntry1 or CResult[28] ~= CResultEntry2 then
		CResultEntry3 = ReactModule.createElement(ViewModule, CResultEntry1, table.unpack(Packed, 1, Packed.n))
		CResult[26] = Segments1
		CResult[27] = CResultEntry1
		CResult[28] = CResultEntry2
		CResult[29] = CResultEntry3
	end
	local Tag1 = UseSegmentedControlVariantsModuleResult.segment.tag
	local Shift300 = if FlagsModule.FoundationSegmentedControlBeta then UseTokensModuleResult.Color.Shift.Shift_300 else UseTokensModuleResult.Color.Shift.Shift_400
	local CResultEntry4 = CResult[32]
	
	if CResult[30] ~= ActiveItemHeight or CResult[31] ~= HighlightWidth then
		local JoinBindingsResult = ReactModule.joinBindings({ HighlightWidth, ActiveItemHeight })
		CResultEntry4 = JoinBindingsResult.map(JoinBindingsResult, list[3])
		CResult[30] = ActiveItemHeight
		CResult[31] = HighlightWidth
		CResult[32] = CResultEntry4
	end
	local CResultEntry5 = CResult[36]
	
	if CResult[33] ~= p2 or CResult[34] ~= HighlightPosition or CResult[35] ~= UseResult2 then
		local MapFunction = HighlightPosition.map
		local CResultEntry6: (any) -> UDim2 = CResult[39]
		
		if CResult[37] ~= p2 or CResult[38] ~= UseResult2 then
			CResultEntry6 = function(XOffset): UDim2
				-- upvalues: Callback1 (ref), p2 (copy), UseRefResult (ref)
				return UDim2.fromOffset(XOffset, (Callback1(p2 or UseRefResult)))
			end
			
			CResult[37] = p2
			CResult[38] = UseResult2
			CResult[39] = CResultEntry6
		end
		CResultEntry5 = MapFunction(HighlightPosition, CResultEntry6)
		CResult[33] = p2
		CResult[34] = HighlightPosition
		CResult[35] = UseResult2
		CResult[36] = CResultEntry5
	end
	local NewZIndex = WithDefaultsModuleResult1.ZIndex + 1
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--animated-overlay"
	local JsxResult = CResult[46]
	
	if CResult[40] ~= Tag1 or CResult[41] ~= Shift300 or CResult[42] ~= CResultEntry4 or (CResult[43] ~= CResultEntry5 or (CResult[44] ~= NewZIndex or CResult[45] ~= Text)) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag1,
			backgroundStyle = Shift300,
			Size = CResultEntry4,
			Position = CResultEntry5,
			ZIndex = NewZIndex,
			testId = Text
		})
		CResult[40] = Tag1
		CResult[41] = Shift300
		CResult[42] = CResultEntry4
		CResult[43] = CResultEntry5
		CResult[44] = NewZIndex
		CResult[45] = Text
		CResult[46] = JsxResult
	end
	local Element = CResult[50]
	
	if CResult[47] ~= WithCommonPropsModuleResult or CResult[48] ~= CResultEntry3 or CResult[49] ~= JsxResult then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { SegmentsContainer = CResultEntry3, Overlay = JsxResult })
		CResult[47] = WithCommonPropsModuleResult
		CResult[48] = CResultEntry3
		CResult[49] = JsxResult
		CResult[50] = Element
	end
	return Element
end))