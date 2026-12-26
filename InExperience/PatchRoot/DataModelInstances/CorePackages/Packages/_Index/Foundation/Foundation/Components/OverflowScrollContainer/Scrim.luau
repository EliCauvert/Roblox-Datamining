-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local BackgroundStyleContextModule = require(Foundation.Providers.Style.BackgroundStyleContext)
local IconModule = require(Foundation.Components.Icon)
local _ = require(Foundation.Enums.InputSize)
local TokensModule = require(Foundation.Providers.Style.Tokens)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseBackgroundStyleFunction = BackgroundStyleContextModule.useBackgroundStyle
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local UseScrimVariantsModule = require(script.Parent.useScrimVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local Data = {
	easingStyle = TokensModule.defaultTokens.Ease.StandardOut,
	duration = TokensModule.defaultTokens.Time.Time_200
}

local function lerpNumberSequence(Sequence, Sequence1, Alpha): NumberSequence
	local Keypoints = Sequence1.Keypoints
	local Keypoints1 = {}
	
	for i, Keypoint in Sequence.Keypoints do
		local Keypoint1 = Keypoints[i]
		Keypoints1[i] = NumberSequenceKeypoint.new(Keypoint.Time + (Keypoint1.Time - Keypoint.Time) * Alpha, Keypoint.Value + (Keypoint1.Value - Keypoint.Value) * Alpha)
	end
	return NumberSequence.new(Keypoints1)
end

return function(p1)
	-- upvalues: UseTokensModule (copy), UseBackgroundStyleFunction (copy), UseScrimVariantsModule (copy), ReactOtterModule (copy), ReactModule (copy), Data (copy), lerpNumberSequence (copy), ViewModule (copy), WithCommonPropsModule (copy), StateLayerAffordanceModule (copy), IconModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local UseBackgroundStyleResult = UseBackgroundStyleFunction()
	local UseScrimVariantsModuleResult = UseScrimVariantsModule(UseTokensModuleResult, p1.alignment, p1.preferredInput)
	local IsAlignmentMatch = p1.alignment == Enum.HorizontalAlignment.Right
	local IsPreferredInputMatch: boolean = p1.preferredInput == Enum.PreferredInput.Touch or p1.preferredInput == Enum.PreferredInput.Gamepad
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(if p1.isHovered then 1 else 0)
	ReactModule.useEffect(function()
		-- upvalues: UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), p1 (copy), Data (upval)
		UseAnimatedBindingResult2(ReactOtterModule.ease(if p1.isHovered then 1 else 0, Data))
	end, { p1.isHovered })
	local MapResult = UseAnimatedBindingResult:map(function(A: number): UDim2
		-- upvalues: IsPreferredInputMatch (copy), IsAlignmentMatch (copy)
		if IsPreferredInputMatch then
			return UDim2.fromScale(0.5, 0.5)
		else
			return UDim2.fromScale(0.5 + (if IsAlignmentMatch then 1 else -1) * (1 - A), 0.5)
		end
	end)
	local MapResult1 = p1.rowHeight:map(function(p2): UDim2
		-- upvalues: UseScrimVariantsModuleResult (copy)
		return UDim2.new(0, p2 + UseScrimVariantsModuleResult.fade, 1, 0)
	end)
	local MapResult2 = UseAnimatedBindingResult:map(function(p2)
		-- upvalues: IsPreferredInputMatch (copy), UseScrimVariantsModuleResult (copy), lerpNumberSequence (upval)
		if IsPreferredInputMatch then
			return UseScrimVariantsModuleResult.hoverGradient
		else
			return lerpNumberSequence(UseScrimVariantsModuleResult.gradient, UseScrimVariantsModuleResult.hoverGradient, p2)
		end
	end)
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(if p1.isVisible then 0 else 1)
	ReactModule.useEffect(function()
		-- upvalues: UseAnimatedBindingResult2_1 (copy), ReactOtterModule (upval), p1 (copy), Data (upval)
		UseAnimatedBindingResult2_1(ReactOtterModule.ease(if p1.isVisible then 0 else 1, Data))
	end, { p1.isVisible })
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(p1, {
		Size = MapResult1,
		GroupTransparency = UseAnimatedBindingResult1
	}), {
		Scrim = ReactModule.createElement(ViewModule, {
			tag = "size-full",
			backgroundStyle = UseBackgroundStyleResult,
			onActivated = p1.onActivated,
			stateLayer = { affordance = StateLayerAffordanceModule.None },
			onStateChanged = p1.onStateChanged,
			isDisabled = not p1.isVisible,
			selection = { Selectable = false },
			testId = `{p1.testId}--button`
		}, {
			Gradient = ReactModule.createElement("UIGradient", { Transparency = MapResult2 }),
			DirectionIcon = ReactModule.createElement(ViewModule, {
				ZIndex = 2,
				tag = UseScrimVariantsModuleResult.iconAlignmentTag,
				Size = UDim2.fromScale(0, 1),
				aspectRatio = {
					AspectRatio = 1,
					AspectType = Enum.AspectType.ScaleWithParentSize,
					DominantAxis = Enum.DominantAxis.Height
				}
			}, {
				Icon = ReactModule.createElement(IconModule, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = MapResult,
					size = p1.size,
					name = UseScrimVariantsModuleResult.directionIcon,
					testId = `{p1.testId}--direction-indicator`
				})
			})
		})
	})
end