local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local FlagsModule = require(Foundation.Utility.Flags)
local InputSizeModule = require(Foundation.Enums.InputSize)
local OverflowScrollContainerModule = require(Foundation.Components.OverflowScrollContainer)
local TabItemModule = require(script.Parent.TabItem)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseAnimatedHighlightModule = require(Foundation.Utility.useAnimatedHighlight)
local config = {
	testId = "--foundation-tabs",
	ZIndex = 1,
	fillBehavior = FillBehaviorModule.Fill,
	size = InputSizeModule.Medium
}
local list = {
	function(X): Vector2
		return Vector2.new(X, 1e999)
	end,
	function(Entry): UDim2
		return UDim2.fromOffset(Entry[1], Entry[2])
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), WithDefaultsModule (copy), config (copy), DashModule (copy), ReactModule (copy), FlagsModule (copy), FillBehaviorModule (copy), UseAnimatedHighlightModule (copy), list (copy), WithCommonPropsModule (copy), InputSizeModule (copy), TabItemModule (copy), ViewModule (copy), OverflowScrollContainerModule (copy)
	local UseTokensModuleResult1 = nil
	local WithDefaultsModuleResult1 = nil
	local Callback = nil
	local OnActivated = nil
	local Id = nil
	local Callback1 = nil
	local UseRefResult1 = nil
	local UseMemoResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(58)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(WithDefaultsModuleResult1.defaultActiveTabId or DashModule.get(WithDefaultsModuleResult1, { 1, "id" }))
	Callback = UseStateResult2
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: WithDefaultsModuleResult1 (ref), Callback (ref)
		if WithDefaultsModuleResult1.onActivated then
			WithDefaultsModuleResult1.onActivated(p3)
		end
		Callback(p3)
	end, if FlagsModule.FoundationTabsStableOnActivated then { WithDefaultsModuleResult1.onActivated } else nil)
	OnActivated = UseResult
	local IsFillBehaviorMatch = WithDefaultsModuleResult1.fillBehavior == FillBehaviorModule.Fill
	local ActiveTabId = WithDefaultsModuleResult1.activeTabId or UseStateResult
	Id = ActiveTabId
	local FindResult = DashModule.find(WithDefaultsModuleResult1.tabs, function(p3): boolean
		-- upvalues: Id (ref)
		return p3.id == Id
	end)
	local UseRefResult = ReactModule.useRef(nil)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback1 = UseBindingResult2
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback1 (ref)
		Callback1(Frame.AbsoluteSize.X)
	end, {})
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
		
		for _, tab in WithDefaultsModuleResult1.tabs do
			if tab.ref then
				Current[tab.id] = tab.ref
			elseif not Current[tab.id] then
				Current[tab.id] = ReactModule.createRef()
			end
		end
		return Current
	end, { WithDefaultsModuleResult1.tabs })
	UseMemoResult1 = UseMemoResult
	local UseAnimatedHighlightModuleResult = UseAnimatedHighlightModule(Id, p2 or UseRefResult, UseMemoResult1, WithDefaultsModuleResult1.size, WithDefaultsModuleResult1.fillBehavior)
	local HighlightPosition = UseAnimatedHighlightModuleResult.highlightPosition
	local HighlightWidth = UseAnimatedHighlightModuleResult.highlightWidth
	local ActiveItemHeight = UseAnimatedHighlightModuleResult.activeItemHeight
	local Size = WithDefaultsModuleResult1.size
	local CResultEntry1 = CResult[5]
	
	if CResult[3] ~= WithDefaultsModuleResult or CResult[4] ~= IsFillBehaviorMatch then
		local _UDim2 = UDim2.fromScale(1, 0)
		local SizeConstraint = nil
		
		if IsFillBehaviorMatch then
			SizeConstraint = nil
		else
			local CResultEntry11 = CResult[7]
			
			if CResult[6] ~= true then
				CResultEntry11 = {
					MaxSize = UseBindingResult.map(UseBindingResult, list[1])
				}
				CResult[6] = true
				CResult[7] = CResultEntry11
			end
			SizeConstraint = CResultEntry11
		end
		CResultEntry1 = WithCommonPropsModule(WithDefaultsModuleResult1, {
			tag = "auto-y no-clip",
			Size = _UDim2,
			sizeConstraint = SizeConstraint
		})
		CResult[3] = WithDefaultsModuleResult
		CResult[4] = IsFillBehaviorMatch
		CResult[5] = CResultEntry1
	end
	local P1 = p2 or UseRefResult
	local _UDim2_1 = UDim2.fromScale(1, 0)
	local _UDim2_2 = UDim2.fromScale(1, 0)
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--wrapper"
	local Size1 = WithDefaultsModuleResult1.size
	local Thick = UseTokensModuleResult1.Stroke.Thick
	local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--scroll-container"
	local Tag = nil
	
	if FlagsModule.FoundationFixTabsFitGap then
		Tag = "row flex-y-fill auto-xy"
	else
		local NoIsFillBehaviorMatch = not IsFillBehaviorMatch
		Tag = {
			["row flex-y-fill auto-xy"] = true,
			["gap-large"] = if NoIsFillBehaviorMatch then Size == InputSizeModule.Small or Size == InputSizeModule.XSmall else NoIsFillBehaviorMatch
		}
	end
	local _UDim2 = if IsFillBehaviorMatch then UDim2.fromScale(1, 0) else nil
	local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--list"
	local Tabs = WithDefaultsModuleResult1.tabs
	local FillBehavior = WithDefaultsModuleResult.fillBehavior
	local Size2 = WithDefaultsModuleResult.size
	local TestId = WithDefaultsModuleResult.testId
	local CResultEntry2: (any, any) -> any = CResult[14]
	
	if CResult[8] ~= FillBehavior or CResult[9] ~= Size2 or CResult[10] ~= TestId or CResult[11] ~= UseResult or CResult[12] ~= ActiveTabId or CResult[13] ~= UseMemoResult then
		CResultEntry2 = function(p3, LayoutOrder)
			-- upvalues: ReactModule (upval), TabItemModule (upval), Id (ref), OnActivated (ref), WithDefaultsModuleResult1 (ref), UseMemoResult1 (ref)
			return ReactModule.createElement(TabItemModule, {
				id = p3.id,
				text = p3.text,
				indicator = p3.indicator,
				key = tostring(p3.id),
				icon = p3.icon,
				leading = p3.leading,
				trailing = p3.trailing,
				isActive = p3.id == Id,
				onActivated = OnActivated,
				LayoutOrder = LayoutOrder,
				fillBehavior = WithDefaultsModuleResult1.fillBehavior,
				size = WithDefaultsModuleResult1.size,
				isDisabled = p3.isDisabled,
				testId = `{WithDefaultsModuleResult1.testId}--item-{p5.id}`,
				ref = UseMemoResult1[p3.id]
			})
		end
		
		CResult[8] = FillBehavior
		CResult[9] = Size2
		CResult[10] = TestId
		CResult[11] = UseResult
		CResult[12] = ActiveTabId
		CResult[13] = UseMemoResult
		CResult[14] = CResultEntry2
	end
	local Packed = table.pack(DashModule.map(Tabs, CResultEntry2))
	local Thick1 = UseTokensModuleResult.Stroke.Thick
	local Size3 = WithDefaultsModuleResult.size
	local Tabs1 = WithDefaultsModuleResult.tabs
	local _ = CResult[24]
	local CResultEntry3 = CResult[25]
	
	if CResult[15] ~= Thick1 or CResult[16] ~= Size3 or CResult[17] ~= Tabs1 or CResult[18] ~= UseResult1 or CResult[19] ~= Text1 or CResult[20] ~= Tag or CResult[21] ~= _UDim2 or CResult[22] ~= Text2 or CResult[23] ~= CResultEntry2 then
		local JsxResult2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			onAbsoluteSizeChanged = UseResult1,
			tag = Tag,
			Size = _UDim2,
			testId = Text2
		}, table.unpack(Packed, 1, Packed.n))
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(OverflowScrollContainerModule, {
			LayoutOrder = 1,
			size = Size1,
			scrimBottomInset = Thick,
			testId = Text1
		}, { TabList = JsxResult2 })
		CResult[15] = Thick1
		CResult[16] = Size3
		CResult[17] = Tabs1
		CResult[18] = UseResult1
		CResult[19] = Text1
		CResult[20] = Tag
		CResult[21] = _UDim2
		CResult[22] = Text2
		CResult[23] = CResultEntry2
		CResult[24] = JsxResult2
		CResult[25] = CResultEntry3
	end
	local _UDim21 = UDim2.new(1, 0, 0, UseTokensModuleResult1.Stroke.Thick)
	local Default = UseTokensModuleResult1.Color.Stroke.Default
	local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--border"
	local Default1 = UseTokensModuleResult.Color.Stroke.Default
	local JsxResult1 = CResult[29]
	
	if CResult[26] ~= Default1 or (CResult[27] ~= _UDim21 or CResult[28] ~= Text3) then
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 2,
			AnchorPoint = Vector2.new(0, 1),
			Size = _UDim21,
			Position = UDim2.fromScale(0, 1),
			backgroundStyle = Default,
			testId = Text3
		})
		CResult[26] = Default1
		CResult[27] = _UDim21
		CResult[28] = Text3
		CResult[29] = JsxResult1
	end
	local JsxResult = CResult[33]
	
	if CResult[30] ~= Text or CResult[31] ~= CResultEntry3 or CResult[32] ~= JsxResult1 then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = "auto-y",
			Size = _UDim2_2,
			testId = Text
		}, { ScrollContainer = CResultEntry3, Border = JsxResult1 })
		CResult[30] = Text
		CResult[31] = CResultEntry3
		CResult[32] = JsxResult1
		CResult[33] = JsxResult
	end
	local Content = nil
	if FindResult and FindResult.content then
		local Text4 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--content"
		local Content1 = FindResult.content
		local CResultEntry4 = CResult[36]
		
		if CResult[34] ~= Content1 or CResult[35] ~= Text4 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 2,
				tag = "auto-y",
				Size = UDim2.fromScale(1, 0),
				testId = Text4
			}, Content1)
			CResult[34] = Content1
			CResult[35] = Text4
			CResult[36] = CResultEntry4
		end
		Content = CResultEntry4
	else
		Content = nil
	end
	local CResultEntry21 = CResult[40]
	
	if CResult[37] ~= P1 or CResult[38] ~= JsxResult or CResult[39] ~= Content then
		CResultEntry21 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "col auto-y", ref = P1, Size = _UDim2_1 }, { Wrapper = JsxResult, Content = Content })
		CResult[37] = P1
		CResult[38] = JsxResult
		CResult[39] = Content
		CResult[40] = CResultEntry21
	end
	local NewZIndex = WithDefaultsModuleResult1.ZIndex + 1
	local CResultEntry5 = CResult[43]
	
	if CResult[41] ~= UseTokensModuleResult or CResult[42] ~= HighlightWidth then
		local MapFunction = HighlightWidth.map
		local CResultEntry4: (any) -> UDim2 = CResult[45]
		
		if CResult[44] ~= UseTokensModuleResult then
			CResultEntry4 = function(XOffset): UDim2
				-- upvalues: UseTokensModuleResult1 (ref)
				return UDim2.fromOffset(XOffset, UseTokensModuleResult1.Stroke.Thick)
			end
			
			CResult[44] = UseTokensModuleResult
			CResult[45] = CResultEntry4
		end
		CResultEntry5 = MapFunction(HighlightWidth, CResultEntry4)
		CResult[41] = UseTokensModuleResult
		CResult[42] = HighlightWidth
		CResult[43] = CResultEntry5
	end
	local _Vector2 = Vector2.new(0, 1)
	local CResultEntry51 = CResult[48]
	
	if CResult[46] ~= ActiveItemHeight or CResult[47] ~= HighlightPosition then
		local JoinBindingsResult = ReactModule.joinBindings({ HighlightPosition, ActiveItemHeight })
		CResultEntry51 = JoinBindingsResult.map(JoinBindingsResult, list[2])
		CResult[46] = ActiveItemHeight
		CResult[47] = HighlightPosition
		CResult[48] = CResultEntry51
	end
	local Contrast = UseTokensModuleResult1.Color.System.Contrast
	local Text5 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--animated-border"
	local Contrast1 = UseTokensModuleResult.Color.System.Contrast
	local JsxResult3 = CResult[54]
	
	if CResult[49] ~= Contrast1 or CResult[50] ~= NewZIndex or CResult[51] ~= CResultEntry5 or CResult[52] ~= CResultEntry51 or CResult[53] ~= Text5 then
		JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 0,
			ZIndex = NewZIndex,
			Size = CResultEntry5,
			AnchorPoint = _Vector2,
			Position = CResultEntry51,
			backgroundStyle = Contrast,
			testId = Text5
		})
		CResult[49] = Contrast1
		CResult[50] = NewZIndex
		CResult[51] = CResultEntry5
		CResult[52] = CResultEntry51
		CResult[53] = Text5
		CResult[54] = JsxResult3
	end
	local Element = CResult[58]
	
	if CResult[55] ~= CResultEntry1 or CResult[56] ~= CResultEntry21 or CResult[57] ~= JsxResult3 then
		Element = ReactModule.createElement(ViewModule, CResultEntry1, { Tabs = CResultEntry21, AnimatedBorder = JsxResult3 })
		CResult[55] = CResultEntry1
		CResult[56] = CResultEntry21
		CResult[57] = JsxResult3
		CResult[58] = Element
	end
	return Element
end))