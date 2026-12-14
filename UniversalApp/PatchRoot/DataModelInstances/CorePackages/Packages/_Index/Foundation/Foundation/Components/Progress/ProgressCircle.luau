local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(script.Parent.constants)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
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
local config = { size = require(Foundation.Enums.ProgressSize).Medium }

local function _(p1: number, HorizontalAlignment): number
	local MinValue: number = if HorizontalAlignment == Enum.HorizontalAlignment.Left then 180 else 0
	local MaxValue: number = if HorizontalAlignment == Enum.HorizontalAlignment.Left then 360 else 180
	
	return if p1 == nil then 0 else math.clamp(p1 * 360, MinValue, MaxValue)
end

local function getLabelFromProgress(p1: number): string
	return if p1 == nil then "0%" else `{math.floor(p1 * 100)}%`
end

local function getCapAngleFromProgress(p1): number
	return math.clamp(p1 or 0, 0, 1) * 360
end

local function hasVisibleArc(p1): boolean
	return (p1 or 0) > 0
end

local function ArcCap(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ArcCap (copy), UseTokensModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, ArcCap)
	local Emphasis = UseTokensModule().Color.Content.Emphasis
	local _ = CgResult[5]
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= p1.angle or CgResult[2] ~= p1.isVisible or CgResult[3] ~= p1.testId or CgResult[4] ~= Emphasis then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "anchor-center-center radius-circle",
			ZIndex = 2,
			Position = UDim2.fromScale(0.5, 0.04310344827586207),
			Size = UDim2.fromScale(0.08620689655172414, 0.08620689655172414),
			backgroundStyle = Emphasis
		})
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			Rotation = p1.angle,
			Visible = p1.isVisible,
			testId = p1.testId
		}, { Cap = JsxResult })
		local IsVisible = p1.isVisible
		local TestId = p1.testId
		CgResult[1] = p1.angle
		CgResult[2] = IsVisible
		CgResult[3] = TestId
		CgResult[4] = Emphasis
		CgResult[5] = JsxResult
		CgResult[6] = CgResultEntry
	end
	return CgResultEntry
end

local list = { {} }

local function ArcCaps(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ArcCaps (copy), MapBindableModule (copy), hasVisibleArc (copy), ArcCap (copy), getCapAngleFromProgress (copy), ReactModule (copy), list (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(10, ArcCaps)
	local MapBindableModuleResult = MapBindableModule(p1.progress, hasVisibleArc)
	local Text = ("" .. tostring(p1.testId)) .. "--start-cap"
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= MapBindableModuleResult or CgResult[2] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ArcCap, {
			angle = 0,
			isVisible = MapBindableModuleResult,
			testId = Text
		})
		CgResult[1] = MapBindableModuleResult
		CgResult[2] = Text
		CgResult[3] = CgResultEntry
	end
	local MapBindableModuleResult1 = MapBindableModule(p1.progress, getCapAngleFromProgress)
	local Text1 = ("" .. tostring(p1.testId)) .. "--end-cap"
	local CgResultEntry1 = CgResult[7]
	
	if CgResult[4] ~= MapBindableModuleResult or CgResult[5] ~= MapBindableModuleResult1 or CgResult[6] ~= Text1 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ArcCap, {
			angle = MapBindableModuleResult1,
			isVisible = MapBindableModuleResult,
			testId = Text1
		})
		CgResult[4] = MapBindableModuleResult
		CgResult[5] = MapBindableModuleResult1
		CgResult[6] = Text1
		CgResult[7] = CgResultEntry1
	end
	local CgResultEntry2 = CgResult[10]
	
	if CgResult[8] ~= CgResultEntry or CgResult[9] ~= CgResultEntry1 then
		CgResultEntry2 = ReactModule.createElement(ReactModule.Fragment, list[1], { StartCap = CgResultEntry, EndCap = CgResultEntry1 })
		CgResult[8] = CgResultEntry
		CgResult[9] = CgResultEntry1
		CgResult[10] = CgResultEntry2
	end
	return CgResultEntry2
end

local function ProgressGradient(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UsePreferencesModule (copy), MapBindableModule (copy)
	local Side = nil
	local UseTokensModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(21)
	Side = p1.side
	local IsIndeterminate = p1.isIndeterminate
	local Pulse = p1.pulse
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UsePreferencesModuleResult = UsePreferencesModule()
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= p1.isIndeterminate or CResult[2] ~= UseTokensModuleResult then
		local Transparency = UseTokensModuleResult1.Color.Content.Emphasis.Transparency
		local Transparency1 = if IsIndeterminate then 1 else UseTokensModuleResult1.Color.Shift.Shift_200.Transparency
		CResultEntry = NumberSequence.new({
			NumberSequenceKeypoint.new(0, Transparency),
			NumberSequenceKeypoint.new(0.4999, Transparency),
			NumberSequenceKeypoint.new(0.5, Transparency1),
			NumberSequenceKeypoint.new(1, Transparency1)
		})
		CResult[1] = p1.isIndeterminate
		CResult[2] = UseTokensModuleResult
		CResult[3] = CResultEntry
	end
	local CResultEntry1 = CResult[5]
	
	if CResult[4] ~= UseTokensModuleResult then
		CResultEntry1 = ColorSequence.new({
			ColorSequenceKeypoint.new(0, UseTokensModuleResult1.Color.Content.Emphasis.Color3),
			ColorSequenceKeypoint.new(0.4999, UseTokensModuleResult1.Color.Content.Emphasis.Color3),
			ColorSequenceKeypoint.new(0.5, UseTokensModuleResult1.Color.Shift.Shift_200.Color3),
			ColorSequenceKeypoint.new(1, UseTokensModuleResult1.Color.Shift.Shift_200.Color3)
		})
		CResult[4] = UseTokensModuleResult
		CResult[5] = CResultEntry1
	end
	if IsIndeterminate and UsePreferencesModuleResult.reducedMotion and Pulse then
		local CResultEntry2 = CResult[12]
		local CResultEntry3 = CResult[13]
		
		if CResult[10] ~= Pulse or CResult[11] ~= UseTokensModuleResult then
			local MapFunction = Pulse.map
			local CResultEntry4: (number) -> NumberSequence = CResult[15]
			
			if CResult[14] ~= UseTokensModuleResult then
				CResultEntry4 = function(Alpha: number): NumberSequence
					-- upvalues: UseTokensModuleResult1 (ref)
					return NumberSequence.new((math.lerp(UseTokensModuleResult1.Color.Content.Emphasis.Transparency, UseTokensModuleResult1.Color.Shift.Shift_200.Transparency, Alpha)))
				end
				
				CResult[14] = UseTokensModuleResult
				CResult[15] = CResultEntry4
			end
			CResultEntry2 = MapFunction(Pulse, CResultEntry4)
			local MapFunction1 = Pulse.map
			local CResultEntry5: (any) -> ColorSequence = CResult[17]
			
			if CResult[16] ~= UseTokensModuleResult then
				CResultEntry5 = function(Alpha): ColorSequence
					-- upvalues: UseTokensModuleResult1 (ref)
					return ColorSequence.new(UseTokensModuleResult1.Color.Content.Emphasis.Color3:Lerp(UseTokensModuleResult1.Color.Shift.Shift_200.Color3, Alpha))
				end
				
				CResult[16] = UseTokensModuleResult
				CResult[17] = CResultEntry5
			end
			CResultEntry3 = MapFunction1(Pulse, CResultEntry5)
			CResult[10] = Pulse
			CResult[11] = UseTokensModuleResult
			CResult[12] = CResultEntry2
			CResult[13] = CResultEntry3
		end
		local Rotation: number = if Side == Enum.HorizontalAlignment.Left then 0 else 180
		local CResultEntry4 = CResult[21]
		
		if CResult[18] ~= CResultEntry2 or CResult[19] ~= CResultEntry3 or CResult[20] ~= Rotation then
			CResultEntry4 = ReactCompilerRuntimeModule.el("UIGradient", {
				Transparency = CResultEntry2,
				Color = CResultEntry3,
				Rotation = Rotation
			}, nil, ReactCompilerRuntimeModule.PK)
			CResult[18] = CResultEntry2
			CResult[19] = CResultEntry3
			CResult[20] = Rotation
			CResult[21] = CResultEntry4
		end
		return CResultEntry4
	else
		local MapBindableModuleResult = MapBindableModule(p1.progress, function(p2: number): number
			-- upvalues: Side (ref)
			local HorizontalAlignment = Side
			local MinValue: number = if HorizontalAlignment == Enum.HorizontalAlignment.Left then 180 else 0
			local MaxValue: number = if HorizontalAlignment == Enum.HorizontalAlignment.Left then 360 else 180
			
			return if p2 == nil then 0 else math.clamp(p2 * 360, MinValue, MaxValue)
		end)
		local UIGradient = CResult[9]
		
		if CResult[6] ~= CResultEntry or (CResult[7] ~= CResultEntry1 or CResult[8] ~= MapBindableModuleResult) then
			UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
				Transparency = CResultEntry,
				Color = CResultEntry1,
				Rotation = MapBindableModuleResult
			}, nil, ReactCompilerRuntimeModule.PK)
			CResult[6] = CResultEntry
			CResult[7] = CResultEntry1
			CResult[8] = MapBindableModuleResult
			CResult[9] = UIGradient
		end
		return UIGradient
	end
end

local list1 = { {}, false, false }

local function ProgressRing(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ProgressRing (copy), list1 (copy), ProgressGradient (copy), ReactModule (copy), ImageModule (copy), ViewModule (copy), ArcCaps (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(18, ProgressRing)
	local Text = ("" .. tostring(p1.testId)) .. "--left-gradient"
	local Entry = list1[2]
	
	if Entry == false then
		Entry = {
			Image = "rbxasset://textures/ui/Controls/RadialFill.png",
			tag = "position-top-left content-emphasis",
			Size = UDim2.fromScale(2, 1)
		}
		list1[2] = Entry
	end
	local IsNotCgResultEntryMatch = CgResult[1] ~= p1.isIndeterminate
	local IsNotCgResultEntryMatch1 = CgResult[2] ~= p1.progress
	local IsNotCgResultEntryMatch2 = CgResult[3] ~= p1.pulse
	local _ = CgResult[5]
	local _ = CgResult[6]
	local CgResultEntry = CgResult[7]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or IsNotCgResultEntryMatch2 or CgResult[4] ~= Text then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ProgressGradient, {
			side = Enum.HorizontalAlignment.Left,
			isIndeterminate = p1.isIndeterminate,
			progress = p1.progress,
			pulse = p1.pulse
		})
		local Element = ReactModule.createElement(ImageModule, Entry, { Gradient = JsxResult })
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "position-top-left clip",
			Size = UDim2.fromScale(0.5, 1),
			testId = Text
		}, { Image = Element })
		CgResult[4] = Text
		CgResult[5] = JsxResult
		CgResult[6] = Element
		CgResult[7] = CgResultEntry
	end
	local Text1 = ("" .. tostring(p1.testId)) .. "--right-gradient"
	local Entry1 = list1[3]
	
	if Entry1 == false then
		Entry1 = {
			Image = "rbxasset://textures/ui/Controls/RadialFill.png",
			tag = "content-emphasis",
			Size = UDim2.fromScale(2, 1),
			Position = UDim2.fromScale(-1, 0)
		}
		list1[3] = Entry1
	end
	local _ = CgResult[9]
	local _ = CgResult[10]
	local CgResultEntry2 = CgResult[11]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or IsNotCgResultEntryMatch2 or CgResult[8] ~= Text1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ProgressGradient, {
			side = Enum.HorizontalAlignment.Right,
			isIndeterminate = p1.isIndeterminate,
			progress = p1.progress,
			pulse = p1.pulse
		})
		local Element = ReactModule.createElement(ImageModule, Entry1, { Gradient = JsxResult })
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "position-top-center clip",
			Size = UDim2.fromScale(0.5, 1),
			testId = Text1
		}, { Image = Element })
		CgResult[8] = Text1
		CgResult[9] = JsxResult
		CgResult[10] = Element
		CgResult[11] = CgResultEntry2
	end
	if IsNotCgResultEntryMatch then
		CgResult[1] = p1.isIndeterminate
	end
	if IsNotCgResultEntryMatch1 then
		CgResult[2] = p1.progress
	end
	if IsNotCgResultEntryMatch2 then
		CgResult[3] = p1.pulse
	end
	local Caps = nil
	if p1.hasCaps then
		local CgResultEntry1 = CgResult[14]
		
		if CgResult[12] ~= p1.progress or CgResult[13] ~= p1.testId then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ArcCaps, { progress = p1.progress, testId = p1.testId })
			local TestId = p1.testId
			CgResult[12] = p1.progress
			CgResult[13] = TestId
			CgResult[14] = CgResultEntry1
		end
		Caps = CgResultEntry1
	else
		Caps = nil
	end
	local CgResultEntry3 = CgResult[18]
	
	if CgResult[15] ~= CgResultEntry or CgResult[16] ~= CgResultEntry2 or CgResult[17] ~= Caps then
		CgResultEntry3 = ReactModule.createElement(ReactModule.Fragment, list1[1], {
			LeftGradient = CgResultEntry,
			RightGradient = CgResultEntry2,
			Caps = Caps
		})
		CgResult[15] = CgResultEntry
		CgResult[16] = CgResultEntry2
		CgResult[17] = Caps
		CgResult[18] = CgResultEntry3
	end
	return CgResultEntry3
end

ReactCompilerRuntimeModule.am(ProgressRing, {
	"hasCaps",
	"isIndeterminate",
	"progress",
	"pulse",
	"testId"
})

local function SpinningRing(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), SpinningRing (copy), ProgressRing (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(7, SpinningRing)
	local Text = ("" .. tostring(p1.testId)) .. "--indeterminate-container"
	local _ = CgResult[6]
	local CgResultEntry = CgResult[7]
	
	if CgResult[1] ~= p1.hasCaps or CgResult[2] ~= p1.rotation or CgResult[3] ~= p1.size or CgResult[4] ~= p1.testId or CgResult[5] ~= Text then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ProgressRing, {
			progress = 0.8,
			isIndeterminate = true,
			hasCaps = p1.hasCaps,
			testId = p1.testId
		})
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, { Size = p1.size, Rotation = p1.rotation, testId = Text }, { Ring = JsxResult })
		local Rotation = p1.rotation
		local Size = p1.size
		local TestId = p1.testId
		CgResult[1] = p1.hasCaps
		CgResult[2] = Rotation
		CgResult[3] = Size
		CgResult[4] = TestId
		CgResult[5] = Text
		CgResult[6] = JsxResult
		CgResult[7] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(SpinningRing, { "hasCaps", "rotation", "size", "testId" })

local function ProgressCircle(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ProgressCircle (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePreferencesModule (copy), UseProgressVariantsModule (copy), UseProgressBindingModule (copy), UseRotationModule (copy), UsePulseBindingModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), SpinningRing (copy), ReactModule (copy), ViewModule (copy), ProgressRing (copy), MapBindableModule (copy), getLabelFromProgress (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(9, ProgressCircle)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UsePreferencesModuleResult = UsePreferencesModule()
	local UseProgressVariantsModuleResult = UseProgressVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size)
	local UseProgressBindingModuleResult, UseProgressBindingModuleResult2 = UseProgressBindingModule(WithDefaultsModuleResult.value)
	local UseRotationModuleResult = UseRotationModule(1)
	local UsePulseBindingModuleResult = UsePulseBindingModule(1 / ConstantsModule.INDETERMINATE_SHIMMER_SPEED)
	local _UDim2 = UDim2.fromOffset(UseProgressVariantsModuleResult.circle.size, UseProgressVariantsModuleResult.circle.size)
	
	if UseProgressBindingModuleResult2 and not UsePreferencesModuleResult.reducedMotion then
		local _ = CgResult[8]
		local CgResultEntry = CgResult[9]
		
		if CgResult[5] ~= WithDefaultsModuleResult or CgResult[6] ~= UseRotationModuleResult or CgResult[7] ~= _UDim2 then
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(SpinningRing, {
				hasCaps = true,
				size = _UDim2,
				rotation = UseRotationModuleResult,
				testId = WithDefaultsModuleResult.testId
			})
			CgResultEntry = ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, { tag = "auto-xy", ref = WithDefaultsModuleResult.ref }), { IndeterminateContainer = JsxResult1 })
			CgResult[5] = WithDefaultsModuleResult
			CgResult[6] = UseRotationModuleResult
			CgResult[7] = _UDim2
			CgResult[8] = JsxResult1
			CgResult[9] = CgResultEntry
		end
		return CgResultEntry
	else
		local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, { Size = _UDim2, ref = WithDefaultsModuleResult.ref })
		local JsxResult = ReactCompilerRuntimeModule.jsx(ProgressRing, {
			progress = UseProgressBindingModuleResult,
			isIndeterminate = UseProgressBindingModuleResult2,
			pulse = UsePulseBindingModuleResult,
			hasCaps = not UseProgressBindingModuleResult2,
			testId = WithDefaultsModuleResult.testId
		})
		local ProgressLabel = nil
		
		if UseProgressVariantsModuleResult.circle.labelFont and not UseProgressBindingModuleResult2 then
			local MapBindableModuleResult = MapBindableModule(UseProgressBindingModuleResult, getLabelFromProgress)
			local LabelFont = UseProgressVariantsModuleResult.circle.labelFont
			local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--label"
			local CgResultEntry = CgResult[4]
			
			if CgResult[1] ~= LabelFont or CgResult[2] ~= MapBindableModuleResult or CgResult[3] ~= Text then
				CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
					tag = "position-center-center anchor-center-center",
					Text = MapBindableModuleResult,
					fontStyle = LabelFont,
					testId = Text
				})
				CgResult[1] = LabelFont
				CgResult[2] = MapBindableModuleResult
				CgResult[3] = Text
				CgResult[4] = CgResultEntry
			end
			ProgressLabel = CgResultEntry
		else
			ProgressLabel = nil
		end
		return ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Ring = JsxResult, ProgressLabel = ProgressLabel })
	end
end

return ProgressCircle