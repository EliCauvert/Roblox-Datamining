local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local ControlStateModule = require(Foundation.Enums.ControlState)
local FlagsModule = require(Foundation.Utility.Flags)
local ScrimModule = require(script.Parent.Scrim)
local ScrollViewModule = require(Foundation.Components.ScrollView)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local VisibilityModule = require(Foundation.Enums.Visibility)
local UseClippingRectModule = require(script.Parent.useClippingRect)
local UsePreferredInputModule = require(Foundation.Utility.usePreferredInput)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	scrimBottomInset = 0,
	testId = "--foundation-overflow-scroll-container",
	size = require(Foundation.Enums.InputSize).Medium
}
local Layouts = {
	false,
	false,
	false,
	false,
	function(p1): UDim2
		-- upvalues: FlagsModule (copy)
		return UDim2.fromOffset(if FlagsModule.FoundationScrimLayerPixelSnap then math.floor(p1.Min.X) else p1.Min.X, 0)
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ReactModule (copy), UsePreferredInputModule (copy), UseClippingRectModule (copy), ReactOtterModule (copy), OtterModule (copy), ControlStateModule (copy), WithCommonPropsModule (copy), Layouts (copy), StateLayerAffordanceModule (copy), VisibilityModule (copy), ScrollViewModule (copy), FlagsModule (copy), ScrimModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult = nil
	local Callback1 = nil
	local Callback2 = nil
	local Callback3 = nil
	local Callback4 = nil
	local Callback5 = nil
	local UseRefResult = nil
	local Callback = nil
	local UseMotorResult = nil
	local Callback6 = nil
	local UseResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(39)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	UseTokensModuleResult = UseTokensModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback1 = UseStateResult2
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	Callback2 = UseStateResult2_1
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	Callback3 = UseStateResult2_2
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(false)
	Callback4 = UseStateResult2_3
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(false)
	Callback5 = UseStateResult2_4
	local ForceHovered = WithDefaultsModuleResult1.forceHovered or UseStateResult3 or UseStateResult4 or UseStateResult5
	local UsePreferredInputModuleResult = UsePreferredInputModule()
	local ForcePreferredInput = WithDefaultsModuleResult1.forcePreferredInput or UsePreferredInputModuleResult
	UseRefResult = ReactModule.useRef(nil)
	local UseClippingRectModuleResult, UseClippingRectModuleResult2 = UseClippingRectModule(UseRefResult)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback = UseBindingResult2
	UseMotorResult = ReactOtterModule.useMotor(0, function(X)
		-- upvalues: UseRefResult (ref)
		local Current = UseRefResult.current
		
		if Current then
			Current.CanvasPosition = Vector2.new(X, 0)
			
			return
		end
	end)
	local UseResult = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: Callback (ref), Callback2 (ref), Callback1 (ref)
		Callback(ScrollFrame.AbsoluteWindowSize.Y)
		
		if ScrollFrame.AbsoluteWindowSize.X ~= 0 then
			Callback2(ScrollFrame.CanvasPosition.X > 0)
			Callback1(ScrollFrame.AbsoluteWindowSize.X + ScrollFrame.CanvasPosition.X < ScrollFrame.AbsoluteCanvasSize.X - 1)
			
			return
		end
	end, {})
	Callback6 = UseResult
	UseResult1 = ReactModule.useCallback(function(p2: number)
		-- upvalues: UseRefResult (ref), UseMotorResult (ref), OtterModule (upval), UseTokensModuleResult (ref)
		local Current = UseRefResult.current
		
		if not Current then return end
		local Largest = math.max(Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X, 0)
		local ScaledX = Current.AbsoluteWindowSize.X * 0.19999999999999996
		local NewX = Current.CanvasPosition.X + p2 * (Current.AbsoluteWindowSize.X * 0.8)
		
		if p2 > 0 and Largest - NewX <= ScaledX then
			NewX = Largest
		elseif p2 < 0 and NewX <= ScaledX then
			NewX = 0
		end
		UseMotorResult(OtterModule.ease(math.clamp(NewX, 0, Largest), {
			duration = UseTokensModuleResult.Time.Time_200,
			easingStyle = Enum.EasingStyle.Quad,
			startingValue = Current.CanvasPosition.X
		}))
	end, { UseTokensModuleResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseResult1 (ref)
		UseResult1(-1)
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseResult1 (ref)
		UseResult1(1)
	end, { UseResult1 })
	local UseResult4 = ReactModule.useCallback(function(Hover)
		-- upvalues: Callback3 (ref), ControlStateModule (upval)
		Callback3(Hover == ControlStateModule.Hover or Hover == ControlStateModule.Pressed)
	end, {})
	local UseResult5 = ReactModule.useCallback(function(Hover)
		-- upvalues: Callback4 (ref), ControlStateModule (upval)
		Callback4(Hover == ControlStateModule.Hover or Hover == ControlStateModule.Pressed)
	end, {})
	local UseResult6 = ReactModule.useCallback(function(Hover)
		-- upvalues: Callback5 (ref), ControlStateModule (upval)
		Callback5(Hover == ControlStateModule.Hover or Hover == ControlStateModule.Pressed)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (ref), Callback6 (ref)
		if UseRefResult.current then
			Callback6(UseRefResult.current)
		end
	end, {})
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult1, { tag = "size-full-0 auto-y", ref = Ref })
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = CResultEntry
	end
	local NoUseClippingRectModuleResult2 = not UseClippingRectModuleResult2
	local Layout = Layouts[1]
	
	if Layout == false then
		Layout = { affordance = StateLayerAffordanceModule.None }
		Layouts[1] = Layout
	end
	local Layout1 = Layouts[2]
	local Layout2 = Layouts[3]
	
	if Layout1 == false then
		Layout1 = { Selectable = false }
		Layout2 = { FillDirection = Enum.FillDirection.Horizontal }
		Layouts[2] = Layout1
		Layouts[3] = Layout2
	end
	local Layout3 = Layouts[4]
	
	if Layout3 == false then
		Layout3 = {
			AutomaticSize = Enum.AutomaticSize.Y,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.fromScale(0, 1),
			ScrollingDirection = Enum.ScrollingDirection.X,
			scrollBarVisibility = VisibilityModule.None
		}
		Layouts[4] = Layout3
	end
	local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--scroll"
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local CResultEntry1 = CResult[9]
	
	if CResult[4] ~= Children1 or CResult[5] ~= UseResult or CResult[6] ~= UseResult4 or CResult[7] ~= NoUseClippingRectModuleResult2 or CResult[8] ~= Text then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(ScrollViewModule, {
			tag = "size-full-0 auto-y",
			ClipsDescendants = NoUseClippingRectModuleResult2,
			onStateChanged = UseResult4,
			stateLayer = Layout,
			onCanvasPositionChanged = Callback6,
			onAbsoluteCanvasSizeChanged = Callback6,
			onAbsoluteWindowSizeChanged = Callback6,
			scrollingFrameRef = UseRefResult,
			selection = Layout1,
			layout = Layout2,
			scroll = Layout3,
			testId = Text
		}, Children)
		CResult[4] = Children1
		CResult[5] = UseResult
		CResult[6] = UseResult4
		CResult[7] = NoUseClippingRectModuleResult2
		CResult[8] = Text
		CResult[9] = CResultEntry1
	end
	local MapResult = UseClippingRectModuleResult.map(UseClippingRectModuleResult, Layouts[5])
	local MapFunction = UseClippingRectModuleResult.map
	local ScrimBottomInset = WithDefaultsModuleResult.scrimBottomInset
	local CResultEntry2: (any) -> UDim2 = CResult[11]
	
	if CResult[10] ~= ScrimBottomInset then
		CResultEntry2 = function(p2): UDim2
			-- upvalues: FlagsModule (upval), WithDefaultsModuleResult1 (ref)
			return UDim2.new(0, if FlagsModule.FoundationScrimLayerPixelSnap then math.ceil(p2.Max.X) - math.floor(p2.Min.X) else p2.Max.X - p2.Min.X, 1, -WithDefaultsModuleResult1.scrimBottomInset)
		end
		
		CResult[10] = ScrimBottomInset
		CResult[11] = CResultEntry2
	end
	local MapResult1 = MapFunction(UseClippingRectModuleResult, CResultEntry2)
	local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--scrim-layer"
	local CResultEntry3 = CResult[15]
	
	if CResult[12] ~= MapResult or CResult[13] ~= MapResult1 or CResult[14] ~= Text1 then
		CResultEntry3 = {
			tag = "row flex-between",
			ZIndex = 2,
			Position = MapResult,
			Size = MapResult1,
			testId = Text1
		}
		CResult[12] = MapResult
		CResult[13] = MapResult1
		CResult[14] = Text1
		CResult[15] = CResultEntry3
	end
	local Size = WithDefaultsModuleResult1.size
	local Left = Enum.HorizontalAlignment.Left
	local ForceScrimsVisible = WithDefaultsModuleResult1.forceScrimsVisible or UseStateResult1
	local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--scrim-start"
	local Size1 = WithDefaultsModuleResult.size
	local CResultEntry4 = CResult[23]
	
	if CResult[16] ~= Size1 or CResult[17] ~= ForceHovered or CResult[18] ~= ForcePreferredInput or CResult[19] ~= UseResult2 or CResult[20] ~= UseResult5 or CResult[21] ~= ForceScrimsVisible or CResult[22] ~= Text2 then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(ScrimModule, {
			LayoutOrder = 1,
			size = Size,
			rowHeight = UseBindingResult,
			alignment = Left,
			isHovered = ForceHovered,
			preferredInput = ForcePreferredInput,
			isVisible = ForceScrimsVisible,
			onActivated = UseResult2,
			onStateChanged = UseResult5,
			testId = Text2
		})
		CResult[16] = Size1
		CResult[17] = ForceHovered
		CResult[18] = ForcePreferredInput
		CResult[19] = UseResult2
		CResult[20] = UseResult5
		CResult[21] = ForceScrimsVisible
		CResult[22] = Text2
		CResult[23] = CResultEntry4
	end
	local Size2 = WithDefaultsModuleResult1.size
	local Right = Enum.HorizontalAlignment.Right
	local ForceScrimsVisible1 = WithDefaultsModuleResult1.forceScrimsVisible or UseStateResult
	local Text3 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--scrim-end"
	local Size21 = WithDefaultsModuleResult.size
	local JsxResult = CResult[31]
	
	if CResult[24] ~= Size21 or CResult[25] ~= ForceHovered or CResult[26] ~= ForcePreferredInput or CResult[27] ~= UseResult3 or (CResult[28] ~= UseResult6 or CResult[29] ~= ForceScrimsVisible1 or CResult[30] ~= Text3) then
		JsxResult = ReactCompilerRuntimeModule.jsx(ScrimModule, {
			LayoutOrder = 2,
			size = Size2,
			rowHeight = UseBindingResult,
			alignment = Right,
			isHovered = ForceHovered,
			preferredInput = ForcePreferredInput,
			isVisible = ForceScrimsVisible1,
			onActivated = UseResult3,
			onStateChanged = UseResult6,
			testId = Text3
		})
		CResult[24] = Size21
		CResult[25] = ForceHovered
		CResult[26] = ForcePreferredInput
		CResult[27] = UseResult3
		CResult[28] = UseResult6
		CResult[29] = ForceScrimsVisible1
		CResult[30] = Text3
		CResult[31] = JsxResult
	end
	local CResultEntry5 = CResult[35]
	
	if CResult[32] ~= CResultEntry3 or CResult[33] ~= CResultEntry4 or CResult[34] ~= JsxResult then
		CResultEntry5 = ReactModule.createElement(ViewModule, CResultEntry3, { ScrimStart = CResultEntry4, ScrimEnd = JsxResult })
		CResult[32] = CResultEntry3
		CResult[33] = CResultEntry4
		CResult[34] = JsxResult
		CResult[35] = CResultEntry5
	end
	local CResultEntry6 = CResult[39]
	
	if CResult[36] ~= CResultEntry or CResult[37] ~= CResultEntry1 or CResult[38] ~= CResultEntry5 then
		CResultEntry6 = ReactModule.createElement(ViewModule, CResultEntry, { Scroll = CResultEntry1, ScrimLayer = CResultEntry5 })
		CResult[36] = CResultEntry
		CResult[37] = CResultEntry1
		CResult[38] = CResultEntry5
		CResult[39] = CResultEntry6
	end
	return CResultEntry6
end))