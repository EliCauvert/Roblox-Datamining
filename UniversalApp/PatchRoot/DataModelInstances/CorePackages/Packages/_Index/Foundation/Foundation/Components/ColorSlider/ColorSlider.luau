local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ImageModule = require(Foundation.Components.Image)
local InternalSliderModule = require(Foundation.Components.InternalSlider)
local KnobModule = require(Foundation.Components.Knob)
local ViewModule = require(Foundation.Components.View)
local ColorSliderTypeModule = require(Foundation.Enums.ColorSliderType)
local InputSizeModule = require(Foundation.Enums.InputSize)
local VisibilityModule = require(Foundation.Enums.Visibility)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ColorSequence1 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
	ColorSequenceKeypoint.new(0.16666666666666666, Color3.new(1, 1, 0)),
	ColorSequenceKeypoint.new(0.3333333333333333, Color3.new(0, 1, 0)),
	ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 1)),
	ColorSequenceKeypoint.new(0.6666666666666666, Color3.new(0, 0, 1)),
	ColorSequenceKeypoint.new(0.8333333333333334, Color3.new(1, 0, 1)),
	ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0))
})
local NumberSequence1 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(1, 0)
})

local function createAlphaGradient(p1): ColorSequence
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, p1),
		ColorSequenceKeypoint.new(1, p1)
	})
end

local config = {
	isDisabled = false,
	testId = "--foundation-color-slider",
	type = ColorSliderTypeModule.Hue,
	baseColor = ReactModule.createBinding(Color3.new(1, 1, 1))
}
local UIGradients = {
	{ Transparency = 0, Color3 = Color3.new(1, 1, 1) },
	{
		tag = "size-full",
		ZIndex = 2,
		backgroundStyle = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
		cornerRadius = UDim.new(1, 0)
	},
	{ "Color", plainKeys = true },
	false,
	false
}

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseBindableModule (copy), ColorSliderTypeModule (copy), ReactModule (copy), KnobModule (copy), InputSizeModule (copy), ImageModule (copy), createAlphaGradient (copy), NumberSequence1 (copy), UIGradients (copy), ViewModule (copy), ColorSequence1 (copy), VisibilityModule (copy), WithCommonPropsModule (copy), InternalSliderModule (copy)
	local WithDefaultsModuleResult1 = nil
	local UseTokensModuleResult1 = nil
	local UseBindableModuleResult = nil
	local IsTypeMatch = nil
	local UseMemoResult = nil
	local CResult = ReactCompilerRuntimeModule.c(15)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	UseBindableModuleResult = UseBindableModule(WithDefaultsModuleResult1.value)
	IsTypeMatch = WithDefaultsModuleResult1.type == ColorSliderTypeModule.Alpha
	UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsTypeMatch (ref), ReactModule (upval), WithDefaultsModuleResult1 (ref), UseBindableModuleResult (ref)
		return if IsTypeMatch then ReactModule.joinBindings({
			baseColor = WithDefaultsModuleResult1.baseColor,
			value = UseBindableModuleResult
		}):map(function(p2)
			return { Color3 = p2.baseColor, Transparency = 1 - p2.value }
		end) else UseBindableModuleResult:map(function(Hue)
			return { Transparency = 0, Color3 = Color3.fromHSV(Hue, 1, 1) }
		end)
	end, {
		IsTypeMatch,
		UseBindableModuleResult,
		WithDefaultsModuleResult1.baseColor
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseBindableModuleResult (ref), WithDefaultsModuleResult1 (ref)
		return {
			{
				value = UseBindableModuleResult:map(function(Value: number): number
					return (math.clamp(Value, 0, 1))
				end),
				testId = `{WithDefaultsModuleResult1.testId}--thumb`
			}
		}
	end, {
		UseBindableModuleResult,
		WithDefaultsModuleResult1.testId
	})
	local UseResult = ReactModule.useCallback(function(_, p2)
		-- upvalues: WithDefaultsModuleResult1 (ref)
		if WithDefaultsModuleResult1.onValueChanged then
			WithDefaultsModuleResult1.onValueChanged(p2)
		end
	end, { WithDefaultsModuleResult1.onValueChanged })
	local UseResult1 = ReactModule.useCallback(function(_, _)
		-- upvalues: ReactModule (upval), KnobModule (upval), InputSizeModule (upval), UseMemoResult (ref), UseTokensModuleResult1 (ref), WithDefaultsModuleResult1 (ref)
		return ReactModule.createElement(KnobModule, {
			hasShadow = true,
			size = InputSizeModule.Medium,
			style = UseMemoResult,
			stroke = {
				Color = UseTokensModuleResult1.Color.System.Contrast.Color3,
				Thickness = UseTokensModuleResult1.Stroke.Thicker,
				Transparency = UseTokensModuleResult1.Color.System.Contrast.Transparency
			},
			testId = `{WithDefaultsModuleResult1.testId}--knob`
		})
	end, {
		UseMemoResult,
		WithDefaultsModuleResult1.testId,
		UseTokensModuleResult1
	})
	local Track = nil
	
	if IsTypeMatch then
		local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--track"
		local _UDim2 = UDim2.fromOffset(UseTokensModuleResult1.Size.Size_400, UseTokensModuleResult1.Size.Size_400)
		local CResultEntry = CResult[5]
		
		if CResult[4] ~= _UDim2 then
			CResultEntry = ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = "component_assets/checkerboard_12",
				tag = "size-full",
				ZIndex = 1,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = _UDim2,
				cornerRadius = UDim.new(1, 0)
			})
			CResult[4] = _UDim2
			CResult[5] = CResultEntry
		end
		local BaseColor = WithDefaultsModuleResult1.baseColor
		local BaseColor1 = WithDefaultsModuleResult.baseColor
		local _ = CResult[7]
		local CResultEntry1 = CResult[8]
		
		if CResult[6] ~= BaseColor1 then
			local UIGradient1 = ReactCompilerRuntimeModule.el("UIGradient", {
				Color = BaseColor.map(BaseColor, createAlphaGradient),
				Transparency = NumberSequence1
			}, nil, UIGradients[3])
			CResultEntry1 = ReactModule.createElement(ViewModule, UIGradients[2], { Gradient = UIGradient1 })
			CResult[6] = BaseColor1
			CResult[7] = UIGradient1
			CResult[8] = CResultEntry1
		end
		local CResultEntry2 = CResult[12]
		
		if CResult[9] ~= Text or CResult[10] ~= CResultEntry or CResult[11] ~= CResultEntry1 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full-400 position-center-center anchor-center-center radius-circle",
				ClipsDescendants = true,
				testId = Text
			}, {
				Checkerboard = CResultEntry,
				GradientOverlay = CResultEntry1
			})
			CResult[9] = Text
			CResult[10] = CResultEntry
			CResult[11] = CResultEntry1
			CResult[12] = CResultEntry2
		end
		Track = CResultEntry2
	else
		local White100 = UseTokensModuleResult1.Color.Extended.White.White_100
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--track"
		local UIGradient = UIGradients[5]
		
		if UIGradients[4] == false then
			local UIGradient2 = ReactCompilerRuntimeModule.el("UIGradient", { Color = ColorSequence1 })
			UIGradient = { Gradient = UIGradient2 }
			UIGradients[4] = UIGradient2
			UIGradients[5] = UIGradient
		end
		local White1001 = UseTokensModuleResult.Color.Extended.White.White_100
		local JsxResult = CResult[3]
		
		if CResult[1] ~= White1001 or CResult[2] ~= Text1 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full-400 position-center-center anchor-center-center radius-circle",
				backgroundStyle = White100,
				testId = Text1
			}, UIGradient)
			CResult[1] = White1001
			CResult[2] = Text1
			CResult[3] = JsxResult
		end
		Track = JsxResult
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		thumbs = UseMemoResult1,
		onValueChanged = UseResult,
		renderThumb = UseResult1,
		size = InputSizeModule.Medium,
		isDisabled = WithDefaultsModuleResult1.isDisabled,
		isContained = true,
		knobVisibility = VisibilityModule.Always,
		onDragStarted = WithDefaultsModuleResult1.onDragStarted,
		onDragEnded = WithDefaultsModuleResult1.onDragEnded
	})
	local Element = CResult[15]
	
	if CResult[13] ~= Track or CResult[14] ~= WithCommonPropsModuleResult then
		Element = ReactModule.createElement(InternalSliderModule, WithCommonPropsModuleResult, { Track = Track })
		CResult[13] = Track
		CResult[14] = WithCommonPropsModuleResult
		CResult[15] = Element
	end
	return Element
end