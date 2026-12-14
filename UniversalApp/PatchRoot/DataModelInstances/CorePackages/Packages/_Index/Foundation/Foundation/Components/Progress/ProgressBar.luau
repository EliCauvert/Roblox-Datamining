local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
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

local function getIndeterminateShimmerTransparency(p1, ReducedMotion, EmphasisTransparency): NumberSequence
	return if ReducedMotion then NumberSequence.new(p1) else NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 1),
		NumberSequenceKeypoint.new(0.5, EmphasisTransparency),
		NumberSequenceKeypoint.new(0.8, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
end

local function getIndeterminateShimmerOffset(p1, ReducedMotion): Vector2
	-- upvalues: ConstantsModule (copy)
	return if ReducedMotion then Vector2.new(0, 0) else Vector2.new(p1 * ConstantsModule.INDETERMINATE_SHIMMER_SPEED % 360 / 360 * 2 - 1, 0)
end

local function ProgressBarIndeterminateGradient(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ProgressBarIndeterminateGradient (copy), UseRotationModule (copy), UsePulseBindingModule (copy), ConstantsModule (copy), getIndeterminateShimmerTransparency (copy), getIndeterminateShimmerOffset (copy), ReactModule (copy), GetTestIdTagModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(21, ProgressBarIndeterminateGradient)
	local UseRotationModuleResult = UseRotationModule(1)
	local UsePulseBindingModuleResult = UsePulseBindingModule(1 / ConstantsModule.INDETERMINATE_SHIMMER_SPEED)
	local CgResultEntry = CgResult[7]
	
	if CgResult[1] ~= p1.emphasisColor3 or CgResult[2] ~= p1.emphasisTransparency or CgResult[3] ~= p1.reducedMotion or CgResult[4] ~= p1.testId or CgResult[5] ~= UseRotationModuleResult or CgResult[6] ~= UsePulseBindingModuleResult then
		local CgResultEntry1 = CgResult[9]
		
		if CgResult[8] ~= p1.emphasisColor3 then
			CgResultEntry1 = ColorSequence.new(p1.emphasisColor3)
			CgResult[8] = p1.emphasisColor3
			CgResult[9] = CgResultEntry1
		end
		local CgResultEntry2 = CgResult[13]
		
		if CgResult[10] ~= p1.emphasisTransparency or CgResult[11] ~= p1.reducedMotion or CgResult[12] ~= UsePulseBindingModuleResult then
			local MapFunction = UsePulseBindingModuleResult.map
			local CgResultEntry3: (any) -> any = CgResult[16]
			
			if CgResult[14] ~= p1.emphasisTransparency or CgResult[15] ~= p1.reducedMotion then
				CgResultEntry3 = function(p2)
					-- upvalues: getIndeterminateShimmerTransparency (upval), p1 (copy)
					return getIndeterminateShimmerTransparency(p2, p1.reducedMotion, p1.emphasisTransparency)
				end
				
				local ReducedMotion = p1.reducedMotion
				CgResult[14] = p1.emphasisTransparency
				CgResult[15] = ReducedMotion
				CgResult[16] = CgResultEntry3
			end
			CgResultEntry2 = MapFunction(UsePulseBindingModuleResult, CgResultEntry3)
			local ReducedMotion = p1.reducedMotion
			CgResult[10] = p1.emphasisTransparency
			CgResult[11] = ReducedMotion
			CgResult[12] = UsePulseBindingModuleResult
			CgResult[13] = CgResultEntry2
		end
		local CgResultEntry4 = CgResult[19]
		
		if CgResult[17] ~= p1.reducedMotion or CgResult[18] ~= UseRotationModuleResult then
			local MapFunction1 = UseRotationModuleResult.map
			local CgResultEntry5: (any) -> any = CgResult[21]
			
			if CgResult[20] ~= p1.reducedMotion then
				CgResultEntry5 = function(p2)
					-- upvalues: getIndeterminateShimmerOffset (upval), p1 (copy)
					return getIndeterminateShimmerOffset(p2, p1.reducedMotion)
				end
				
				CgResult[20] = p1.reducedMotion
				CgResult[21] = CgResultEntry5
			end
			CgResultEntry4 = MapFunction1(UseRotationModuleResult, CgResultEntry5)
			CgResult[17] = p1.reducedMotion
			CgResult[18] = UseRotationModuleResult
			CgResult[19] = CgResultEntry4
		end
		CgResultEntry = ReactCompilerRuntimeModule.jsx("UIGradient", {
			Color = CgResultEntry1,
			Transparency = CgResultEntry2,
			Offset = CgResultEntry4,
			[ReactModule.Tag] = GetTestIdTagModule(p1.testId)
		})
		local EmphasisTransparency = p1.emphasisTransparency
		local ReducedMotion = p1.reducedMotion
		local TestId = p1.testId
		CgResult[1] = p1.emphasisColor3
		CgResult[2] = EmphasisTransparency
		CgResult[3] = ReducedMotion
		CgResult[4] = TestId
		CgResult[5] = UseRotationModuleResult
		CgResult[6] = UsePulseBindingModuleResult
		CgResult[7] = CgResultEntry
	end
	return CgResultEntry
end

local config = {
	showLabel = false,
	minValueLabel = "0",
	maxValueLabel = "100",
	size = ProgressSizeModule.Medium,
	width = UDim.new(1, 0)
}

local function ProgressBar(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ProgressBar (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePreferencesModule (copy), ProgressSizeModule (copy), UseProgressVariantsModule (copy), UseProgressBindingModule (copy), WithCommonPropsModule (copy), MapBindableModule (copy), getFillSizeFromProgress (copy), ProgressBarIndeterminateGradient (copy), ViewModule (copy), TextModule (copy), ReactModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(31, ProgressBar)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local UseProgressVariantsModuleResult = UseProgressVariantsModule(UseTokensModuleResult, if WithDefaultsModuleResult.size == ProgressSizeModule.Small then ProgressSizeModule.Small else ProgressSizeModule.Medium)
	local UseProgressBindingModuleResult, UseProgressBindingModuleResult2 = UseProgressBindingModule(WithDefaultsModuleResult.value)
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "col gap-xsmall size-full-0 auto-y",
		Size = UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)),
		ref = WithDefaultsModuleResult.ref
	})
	local _UDim2 = UDim2.new(UDim.new(1, 0), UDim.new(0, UseProgressVariantsModuleResult.bar.height))
	local _UDim = UDim.new(0, UseTokensModuleResult.Radius.Circle)
	local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--track"
	local Emphasis = UseTokensModuleResult.Color.Content.Emphasis
	local _UDim1 = UDim.new(0, UseTokensModuleResult.Radius.Circle)
	local _UDim2_1 = if UseProgressBindingModuleResult2 then UDim2.fromScale(1, 1) else MapBindableModule(UseProgressBindingModuleResult, getFillSizeFromProgress)
	local SizeFull = if UseProgressBindingModuleResult2 then "size-full" else nil
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--fill"
	local v1 = nil
	
	if UseProgressBindingModuleResult2 then
		local EmphasisColor3 = UseTokensModuleResult.Color.Content.Emphasis.Color3
		local Transparency = UseTokensModuleResult.Color.Content.Emphasis.Transparency
		local ReducedMotion = UsePreferencesModuleResult.reducedMotion
		local Text2 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--fill--gradient"
		local _ = CgResult[5]
		local CgResultEntry = CgResult[6]
		
		if CgResult[1] ~= EmphasisColor3 or CgResult[2] ~= Transparency or CgResult[3] ~= ReducedMotion or CgResult[4] ~= Text2 then
			local JsxResult2 = ReactCompilerRuntimeModule.jsx(ProgressBarIndeterminateGradient, {
				emphasisColor3 = EmphasisColor3,
				emphasisTransparency = Transparency,
				reducedMotion = ReducedMotion,
				testId = Text2
			})
			CgResultEntry = { Gradient = JsxResult2 }
			CgResult[1] = EmphasisColor3
			CgResult[2] = Transparency
			CgResult[3] = ReducedMotion
			CgResult[4] = Text2
			CgResult[5] = JsxResult2
			CgResult[6] = CgResultEntry
		end
		v1 = CgResultEntry
	else
		v1 = nil
	end
	local _ = CgResult[16]
	local JsxResult4 = CgResult[17]
	
	if CgResult[7] ~= Emphasis or CgResult[8] ~= _UDim2 or CgResult[9] ~= _UDim or CgResult[10] ~= Text or CgResult[11] ~= _UDim1 or CgResult[12] ~= _UDim2_1 or (CgResult[13] ~= SizeFull or CgResult[14] ~= Text1 or CgResult[15] ~= v1) then
		local JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			backgroundStyle = Emphasis,
			cornerRadius = _UDim1,
			Size = _UDim2_1,
			tag = SizeFull,
			testId = Text1
		}, v1)
		JsxResult4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "size-full-0 clip bg-shift-400",
			LayoutOrder = 1,
			Size = _UDim2,
			cornerRadius = _UDim,
			testId = Text
		}, { Fill = JsxResult3 })
		CgResult[7] = Emphasis
		CgResult[8] = _UDim2
		CgResult[9] = _UDim
		CgResult[10] = Text
		CgResult[11] = _UDim1
		CgResult[12] = _UDim2_1
		CgResult[13] = SizeFull
		CgResult[14] = Text1
		CgResult[15] = v1
		CgResult[16] = JsxResult3
		CgResult[17] = JsxResult4
	end
	local Labels = nil
	if WithDefaultsModuleResult.showLabel and not UseProgressBindingModuleResult2 then
		local Text3 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--labels"
		local MinValueLabel = WithDefaultsModuleResult.minValueLabel
		local Text4 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--label-min"
		local JsxResult5 = CgResult[20]
		
		if CgResult[18] ~= MinValueLabel or CgResult[19] ~= Text4 then
			JsxResult5 = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "fill auto-xy text-label-medium text-align-x-left content-default",
				LayoutOrder = 1,
				Text = MinValueLabel,
				testId = Text4
			})
			CgResult[18] = MinValueLabel
			CgResult[19] = Text4
			CgResult[20] = JsxResult5
		end
		local MaxValueLabel = WithDefaultsModuleResult.maxValueLabel
		local Text31 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--label-max"
		local JsxResult = CgResult[23]
		
		if CgResult[21] ~= MaxValueLabel or CgResult[22] ~= Text31 then
			JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "fill auto-xy text-label-medium text-align-x-right content-default",
				LayoutOrder = 2,
				Text = MaxValueLabel,
				testId = Text31
			})
			CgResult[21] = MaxValueLabel
			CgResult[22] = Text31
			CgResult[23] = JsxResult
		end
		local JsxResult1 = CgResult[27]
		
		if CgResult[24] ~= Text3 or (CgResult[25] ~= JsxResult5 or CgResult[26] ~= JsxResult) then
			JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row size-full-0 auto-y",
				LayoutOrder = 2,
				testId = Text3
			}, { MinValue = JsxResult5, MaxValue = JsxResult })
			CgResult[24] = Text3
			CgResult[25] = JsxResult5
			CgResult[26] = JsxResult
			CgResult[27] = JsxResult1
		end
		Labels = JsxResult1
	else
		Labels = nil
	end
	local Element = CgResult[31]
	
	if CgResult[28] ~= WithCommonPropsModuleResult or CgResult[29] ~= JsxResult4 or CgResult[30] ~= Labels then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Track = JsxResult4, Labels = Labels })
		CgResult[28] = WithCommonPropsModuleResult
		CgResult[29] = JsxResult4
		CgResult[30] = Labels
		CgResult[31] = Element
	end
	return Element
end

return ProgressBar