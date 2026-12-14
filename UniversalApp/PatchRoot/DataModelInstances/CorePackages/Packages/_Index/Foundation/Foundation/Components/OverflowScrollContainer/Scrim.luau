local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Enums.InputSize)
local TokensModule = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseBackgroundStyleFunction = require(Foundation.Providers.Style.BackgroundStyleContext).useBackgroundStyle
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local UseScrimVariantsModule = require(script.Parent.useScrimVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local config = {
	easingStyle = TokensModule.defaultTokens.Ease.StandardOut,
	duration = TokensModule.defaultTokens.Time.Time_200
}

local function lerpNumberSequence(Gradient, HoverGradient, p1): NumberSequence
	local Keypoints = HoverGradient.Keypoints
	local NumberSequenceKeypoints = {}
	
	for i, keypoint in Gradient.Keypoints do
		local Keypoint = Keypoints[i]
		NumberSequenceKeypoints[i] = NumberSequenceKeypoint.new(keypoint.Time + (Keypoint.Time - keypoint.Time) * p1, keypoint.Value + (Keypoint.Value - keypoint.Value) * p1)
	end
	return NumberSequence.new(NumberSequenceKeypoints)
end

local StateLayers = {
	false,
	{ Selectable = false },
	{
		AspectRatio = 1,
		AspectType = Enum.AspectType.ScaleWithParentSize,
		DominantAxis = Enum.DominantAxis.Height
	}
}

return function(p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UseBackgroundStyleFunction (copy), UseScrimVariantsModule (copy), ReactOtterModule (copy), ReactModule (copy), config (copy), lerpNumberSequence (copy), WithCommonPropsModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), IconModule (copy), ViewModule (copy)
	local UseScrimVariantsModuleResult1 = nil
	local IsAlignmentMatch1 = nil
	local IsPreferredInputMatch1 = nil
	local Callback1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(38)
	local UseTokensModuleResult = UseTokensModule()
	local UseBackgroundStyleResult = UseBackgroundStyleFunction()
	local UseScrimVariantsModuleResult = UseScrimVariantsModule(UseTokensModuleResult, p2.alignment, p2.preferredInput)
	UseScrimVariantsModuleResult1 = UseScrimVariantsModuleResult
	local IsAlignmentMatch = p2.alignment == Enum.HorizontalAlignment.Right
	IsAlignmentMatch1 = IsAlignmentMatch
	local IsPreferredInputMatch: boolean = p2.preferredInput == Enum.PreferredInput.Touch or p2.preferredInput == Enum.PreferredInput.Gamepad
	IsPreferredInputMatch1 = IsPreferredInputMatch
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if p2.isHovered then 1 else 0)
	Callback1 = UseAnimatedBindingResult2
	ReactModule.useEffect(function()
		-- upvalues: Callback1 (ref), ReactOtterModule (upval), p2 (copy), config (upval)
		Callback1(ReactOtterModule.ease(if p2.isHovered then 1 else 0, config))
	end, { p2.isHovered })
	local MapFunction = UseAnimatedBindingResult.map
	local CResultEntry: (number) -> UDim2 = CResult[3]
	
	if CResult[1] ~= IsAlignmentMatch or CResult[2] ~= IsPreferredInputMatch then
		CResultEntry = function(p3: number): UDim2
			-- upvalues: IsPreferredInputMatch1 (ref), IsAlignmentMatch1 (ref)
			return if IsPreferredInputMatch1 then UDim2.fromScale(0.5, 0.5) else UDim2.fromScale(0.5 + (if IsAlignmentMatch1 then 1 else -1) * (1 - p3), 0.5)
		end
		
		CResult[1] = IsAlignmentMatch
		CResult[2] = IsPreferredInputMatch
		CResult[3] = CResultEntry
	end
	local MapResult = MapFunction(UseAnimatedBindingResult, CResultEntry)
	local RowHeight = p2.rowHeight
	local CResultEntry1 = CResult[6]
	
	if CResult[4] ~= p2.rowHeight or CResult[5] ~= UseScrimVariantsModuleResult then
		local MapFunction1 = RowHeight.map
		local CResultEntry11: (any) -> UDim2 = CResult[8]
		
		if CResult[7] ~= UseScrimVariantsModuleResult then
			CResultEntry11 = function(p3): UDim2
				-- upvalues: UseScrimVariantsModuleResult1 (ref)
				return UDim2.new(0, p3 + UseScrimVariantsModuleResult1.fade, 1, 0)
			end
			
			CResult[7] = UseScrimVariantsModuleResult
			CResult[8] = CResultEntry11
		end
		CResultEntry1 = MapFunction1(RowHeight, CResultEntry11)
		CResult[4] = p2.rowHeight
		CResult[5] = UseScrimVariantsModuleResult
		CResult[6] = CResultEntry1
	end
	local CResultEntry2 = CResult[12]
	
	if CResult[9] ~= UseScrimVariantsModuleResult or CResult[10] ~= IsPreferredInputMatch or CResult[11] ~= UseAnimatedBindingResult then
		local MapFunction2 = UseAnimatedBindingResult.map
		local CResultEntry3: (any) -> any = CResult[15]
		
		if CResult[13] ~= UseScrimVariantsModuleResult or CResult[14] ~= IsPreferredInputMatch then
			CResultEntry3 = function(p3)
				-- upvalues: IsPreferredInputMatch1 (ref), UseScrimVariantsModuleResult1 (ref), lerpNumberSequence (upval)
				return if IsPreferredInputMatch1 then UseScrimVariantsModuleResult1.hoverGradient else lerpNumberSequence(UseScrimVariantsModuleResult1.gradient, UseScrimVariantsModuleResult1.hoverGradient, p3)
			end
			
			CResult[13] = UseScrimVariantsModuleResult
			CResult[14] = IsPreferredInputMatch
			CResult[15] = CResultEntry3
		end
		CResultEntry2 = MapFunction2(UseAnimatedBindingResult, CResultEntry3)
		CResult[9] = UseScrimVariantsModuleResult
		CResult[10] = IsPreferredInputMatch
		CResult[11] = UseAnimatedBindingResult
		CResult[12] = CResultEntry2
	end
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(if p2.isVisible then 0 else 1)
	Callback = UseAnimatedBindingResult2_1
	ReactModule.useEffect(function()
		-- upvalues: Callback (ref), ReactOtterModule (upval), p2 (copy), config (upval)
		Callback(ReactOtterModule.ease(if p2.isVisible then 0 else 1, config))
	end, { p2.isVisible })
	local CResultEntry4 = CResult[19]
	
	if CResult[16] ~= p2 or CResult[17] ~= CResultEntry1 or CResult[18] ~= UseAnimatedBindingResult1 then
		CResultEntry4 = WithCommonPropsModule(p2, {
			Size = CResultEntry1,
			GroupTransparency = UseAnimatedBindingResult1
		})
		CResult[16] = p2
		CResult[17] = CResultEntry1
		CResult[18] = UseAnimatedBindingResult1
		CResult[19] = CResultEntry4
	end
	local OnActivated = p2.onActivated
	local StateLayer = StateLayers[1]
	
	if StateLayer == false then
		StateLayer = { affordance = StateLayerAffordanceModule.None }
		StateLayers[1] = StateLayer
	end
	local OnStateChanged = p2.onStateChanged
	local NoIsVisible = not p2.isVisible
	local Text = ("" .. tostring(p2.testId)) .. "--button"
	local CResultEntry5 = CResult[21]
	
	if CResult[20] ~= CResultEntry2 then
		CResultEntry5 = ReactCompilerRuntimeModule.el("UIGradient", { Transparency = CResultEntry2 }, nil, ReactCompilerRuntimeModule.PK)
		CResult[20] = CResultEntry2
		CResult[21] = CResultEntry5
	end
	local IconAlignmentTag = UseScrimVariantsModuleResult1.iconAlignmentTag
	local Size = p2.size
	local DirectionIcon = UseScrimVariantsModuleResult1.directionIcon
	local Text1 = ("" .. tostring(p2.testId)) .. "--direction-indicator"
	local DirectionIcon1 = UseScrimVariantsModuleResult.directionIcon
	local IconAlignmentTag1 = UseScrimVariantsModuleResult.iconAlignmentTag
	local _ = CResult[27]
	local JsxResult1 = CResult[28]
	
	if CResult[22] ~= p2.size or CResult[23] ~= DirectionIcon1 or CResult[24] ~= IconAlignmentTag1 or (CResult[25] ~= MapResult or CResult[26] ~= Text1) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = MapResult,
			size = Size,
			name = DirectionIcon,
			testId = Text1
		})
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 2,
			tag = IconAlignmentTag,
			Size = UDim2.fromScale(0, 1),
			aspectRatio = StateLayers[3]
		}, { Icon = JsxResult })
		CResult[22] = p2.size
		CResult[23] = DirectionIcon1
		CResult[24] = IconAlignmentTag1
		CResult[25] = MapResult
		CResult[26] = Text1
		CResult[27] = JsxResult
		CResult[28] = JsxResult1
	end
	local _ = CResult[37]
	local Element = CResult[38]
	
	if CResult[29] ~= p2.onActivated or CResult[30] ~= p2.onStateChanged or (CResult[31] ~= UseBackgroundStyleResult or CResult[32] ~= CResultEntry4 or CResult[33] ~= NoIsVisible or CResult[34] ~= Text or CResult[35] ~= CResultEntry5 or CResult[36] ~= JsxResult1) then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "size-full",
			backgroundStyle = UseBackgroundStyleResult,
			onActivated = OnActivated,
			stateLayer = StateLayer,
			onStateChanged = OnStateChanged,
			isDisabled = NoIsVisible,
			selection = StateLayers[2],
			testId = Text
		}, { Gradient = CResultEntry5, DirectionIcon = JsxResult1 })
		Element = ReactModule.createElement(ViewModule, CResultEntry4, { Scrim = JsxResult })
		local OnStateChanged1 = p2.onStateChanged
		CResult[29] = p2.onActivated
		CResult[30] = OnStateChanged1
		CResult[31] = UseBackgroundStyleResult
		CResult[32] = CResultEntry4
		CResult[33] = NoIsVisible
		CResult[34] = Text
		CResult[35] = CResultEntry5
		CResult[36] = JsxResult1
		CResult[37] = JsxResult
		CResult[38] = Element
	end
	return Element
end