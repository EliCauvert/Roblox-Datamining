-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(script.Parent.constants)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetTestIdTagModule = require(Foundation.Utility.getTestIdTag)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UsePreferencesModule = require(Foundation.Providers.Preferences.usePreferences)
local UseProgressBindingModule = require(script.Parent.useProgressBinding)
local UseProgressVariantsModule = require(script.Parent.useProgressVariants)
local UsePulseBindingModule = require(Foundation.Utility.usePulseBinding)
local UseRotationModule = require(Foundation.Utility.useRotation)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.ProgressShape)
local ProgressSizeModule = require(Foundation.Enums.ProgressSize)

local function getFillSizeFromProgress(p1): UDim2
	return UDim2.fromScale(p1 or 0, 1)
end

local function getIndeterminateShimmerTransparency(Keypoints, ReducedMotion, EmphasisTransparency): NumberSequence
	if ReducedMotion then
		return NumberSequence.new(Keypoints)
	else
		return NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.2, 1),
			NumberSequenceKeypoint.new(0.5, EmphasisTransparency),
			NumberSequenceKeypoint.new(0.8, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
	end
end

local function getIndeterminateShimmerOffset(Scale, ReducedMotion): Vector2
	-- upvalues: ConstantsModule (copy)
	if ReducedMotion then
		return Vector2.new(0, 0)
	else
		return Vector2.new(Scale * ConstantsModule.INDETERMINATE_SHIMMER_SPEED % 360 / 360 * 2 - 1, 0)
	end
end

local function ProgressBarIndeterminateGradient(p1)
	-- upvalues: UseRotationModule (copy), UsePulseBindingModule (copy), ConstantsModule (copy), ReactModule (copy), getIndeterminateShimmerTransparency (copy), getIndeterminateShimmerOffset (copy), GetTestIdTagModule (copy)
	return ReactModule.createElement("UIGradient", {
		Color = ColorSequence.new(p1.emphasisColor3),
		Transparency = UsePulseBindingModule(1 / ConstantsModule.INDETERMINATE_SHIMMER_SPEED):map(function(p2)
			-- upvalues: getIndeterminateShimmerTransparency (upval), p1 (copy)
			return getIndeterminateShimmerTransparency(p2, p1.reducedMotion, p1.emphasisTransparency)
		end),
		Offset = UseRotationModule(1):map(function(p2)
			-- upvalues: getIndeterminateShimmerOffset (upval), p1 (copy)
			return getIndeterminateShimmerOffset(p2, p1.reducedMotion)
		end),
		[ReactModule.Tag] = GetTestIdTagModule(p1.testId)
	})
end

local Data = {
	showLabel = false,
	minValueLabel = "0",
	maxValueLabel = "100",
	size = ProgressSizeModule.Medium,
	width = UDim.new(1, 0)
}

return function(p1)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePreferencesModule (copy), UseProgressVariantsModule (copy), ProgressSizeModule (copy), UseProgressBindingModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), MapBindableModule (copy), getFillSizeFromProgress (copy), ProgressBarIndeterminateGradient (copy), TextModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local UseProgressVariantsModuleResult = UseProgressVariantsModule(UseTokensModuleResult, if WithDefaultsModuleResult.size == ProgressSizeModule.Small then ProgressSizeModule.Small else ProgressSizeModule.Medium)
	local UseProgressBindingModuleResult, UseProgressBindingModuleResult2 = UseProgressBindingModule(WithDefaultsModuleResult.value)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "col gap-xsmall size-full-0 auto-y",
		Size = UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)),
		ref = WithDefaultsModuleResult.ref
	}), {
		Track = ReactModule.createElement(ViewModule, {
			tag = "size-full-0 clip bg-shift-400",
			LayoutOrder = 1,
			Size = UDim2.new(UDim.new(1, 0), UDim.new(0, UseProgressVariantsModuleResult.bar.height)),
			cornerRadius = UDim.new(0, UseTokensModuleResult.Radius.Circle),
			testId = `{WithDefaultsModuleResult.testId}--track`
		}, {
			Fill = ReactModule.createElement(ViewModule, {
				backgroundStyle = UseTokensModuleResult.Color.Content.Emphasis,
				cornerRadius = UDim.new(0, UseTokensModuleResult.Radius.Circle),
				Size = if UseProgressBindingModuleResult2 then UDim2.fromScale(1, 1) else MapBindableModule(UseProgressBindingModuleResult, getFillSizeFromProgress),
				tag = if UseProgressBindingModuleResult2 then "size-full" else nil,
				testId = `{WithDefaultsModuleResult.testId}--fill`
			}, if UseProgressBindingModuleResult2 then {
				Gradient = ReactModule.createElement(ProgressBarIndeterminateGradient, {
					emphasisColor3 = UseTokensModuleResult.Color.Content.Emphasis.Color3,
					emphasisTransparency = UseTokensModuleResult.Color.Content.Emphasis.Transparency,
					reducedMotion = UsePreferencesModuleResult.reducedMotion,
					testId = `{WithDefaultsModuleResult.testId}--fill--gradient`
				})
			} else nil)
		}),
		Labels = if WithDefaultsModuleResult.showLabel and not UseProgressBindingModuleResult2 then ReactModule.createElement(ViewModule, {
			tag = "row size-full-0 auto-y",
			LayoutOrder = 2,
			testId = `{WithDefaultsModuleResult.testId}--labels`
		}, {
			MinValue = ReactModule.createElement(TextModule, {
				tag = "fill auto-xy text-label-medium text-align-x-left content-default",
				LayoutOrder = 1,
				Text = WithDefaultsModuleResult.minValueLabel,
				testId = `{WithDefaultsModuleResult.testId}--label-min`
			}),
			MaxValue = ReactModule.createElement(TextModule, {
				tag = "fill auto-xy text-label-medium text-align-x-right content-default",
				LayoutOrder = 2,
				Text = WithDefaultsModuleResult.maxValueLabel,
				testId = `{WithDefaultsModuleResult.testId}--label-max`
			})
		}) else nil
	})
end