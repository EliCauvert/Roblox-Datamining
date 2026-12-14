local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local ImageModule = require(Foundation.Components.Image)
local KnobModule = require(Foundation.Components.Knob)
local SliderModule = require(Foundation.Components.Slider)
local ViewModule = require(Foundation.Components.View)
local ColorSliderTypeModule = require(Foundation.Enums.ColorSliderType)
local InputSizeModule = require(Foundation.Enums.InputSize)
local SliderVariantModule = require(Foundation.Enums.SliderVariant)
local VisibilityModule = require(Foundation.Enums.Visibility)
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

local function createAlphaGradient(p1): ColorSequence
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, p1),
		ColorSequenceKeypoint.new(1, p1)
	})
end

local config = {
	sliderType = ColorSliderTypeModule.Hue,
	baseColor = ReactModule.createBinding(Color3.new(1, 1, 1))
}
local list = {
	function(Hue)
		return { Transparency = 0, Color3 = Color3.fromHSV(Hue, 1, 1) }
	end,
	function(p1)
		return { Color3 = p1.baseColor, Transparency = 1 - p1.value }
	end,
	{
		tag = "size-full stroke-standard stroke-emphasis radius-circle",
		ClipsDescendants = true,
		ZIndex = 1
	},
	{ Transparency = 0, Color3 = Color3.new(1, 1, 1) },
	{
		tag = "size-full",
		ZIndex = 2,
		backgroundStyle = { Transparency = 0, Color3 = Color3.new(1, 1, 1) },
		cornerRadius = UDim.new(1, 0)
	},
	{ tag = "row align-y-center size-full", ZIndex = 2 }
}

local function ColorSlider(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ColorSlider (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ColorSliderTypeModule (copy), ColorSequence1 (copy), createAlphaGradient (copy), list (copy), ReactModule (copy), KnobModule (copy), InputSizeModule (copy), SliderVariantModule (copy), VisibilityModule (copy), SliderModule (copy), WithCommonPropsModule (copy), ImageModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(48, ColorSlider)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local SliderType = CgResultEntry.sliderType
	local Value = CgResultEntry.value
	local OnValueChanged = CgResultEntry.onValueChanged
	local Color = nil
	
	if SliderType == ColorSliderTypeModule.Hue then
		Color = ColorSequence1
	else
		local BaseColor = CgResultEntry.baseColor
		local CgResultEntry1 = CgResult[4]
		
		if CgResult[3] ~= BaseColor then
			CgResultEntry1 = BaseColor.map(BaseColor, createAlphaGradient)
			CgResult[3] = BaseColor
			CgResult[4] = CgResultEntry1
		end
		Color = CgResultEntry1
	end
	local Transparency = nil
	local Style = nil
	if SliderType == ColorSliderTypeModule.Hue then
		local CgResultEntry2 = CgResult[11]
		
		if CgResult[10] ~= Value then
			CgResultEntry2 = Value.map(Value, list[1])
			CgResult[10] = Value
			CgResult[11] = CgResultEntry2
		end
		Style = CgResultEntry2
		Transparency = nil
	elseif SliderType == ColorSliderTypeModule.Alpha then
		local CgResultEntry4 = CgResult[6]
		
		if CgResult[5] ~= true then
			CgResultEntry4 = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0)
			})
			CgResult[5] = true
			CgResult[6] = CgResultEntry4
		end
		local BaseColor = CgResultEntry.baseColor
		local CgResultEntry5 = CgResult[9]
		
		if CgResult[7] ~= BaseColor or CgResult[8] ~= Value then
			local JoinBindingsResult = ReactModule.joinBindings({ baseColor = CgResultEntry.baseColor, value = Value })
			CgResultEntry5 = JoinBindingsResult.map(JoinBindingsResult, list[2])
			CgResult[7] = BaseColor
			CgResult[8] = Value
			CgResult[9] = CgResultEntry5
		end
		Style = CgResultEntry5
		Transparency = CgResultEntry4
	else
		Style = nil
		Transparency = nil
	end
	local IsSliderTypeMatch = SliderType == ColorSliderTypeModule.Alpha
	local OnDragStarted = CgResultEntry.onDragStarted
	local OnDragEnded = CgResultEntry.onDragEnded
	local ContrastColor3 = UseTokensModuleResult.Color.System.Contrast.Color3
	local Thicker = UseTokensModuleResult.Stroke.Thicker
	local Transparency1 = UseTokensModuleResult.Color.System.Contrast.Transparency
	local CgResultEntry3 = CgResult[16]
	
	if CgResult[12] ~= ContrastColor3 or CgResult[13] ~= Transparency1 or CgResult[14] ~= Thicker or CgResult[15] ~= Style then
		CgResultEntry3 = ReactCompilerRuntimeModule.jsx(KnobModule, {
			hasShadow = true,
			size = InputSizeModule.Small,
			style = Style,
			stroke = {
				Color = ContrastColor3,
				Thickness = Thicker,
				Transparency = Transparency1
			}
		})
		CgResult[12] = ContrastColor3
		CgResult[13] = Transparency1
		CgResult[14] = Thicker
		CgResult[15] = Style
		CgResult[16] = CgResultEntry3
	end
	local CgResultEntry6 = CgResult[22]
	
	if CgResult[17] ~= OnDragEnded or CgResult[18] ~= OnDragStarted or CgResult[19] ~= OnValueChanged or CgResult[20] ~= Value or CgResult[21] ~= CgResultEntry3 then
		CgResultEntry6 = ReactCompilerRuntimeModule.jsx(SliderModule, {
			isContained = true,
			value = Value,
			onValueChanged = OnValueChanged,
			onDragStarted = OnDragStarted,
			onDragEnded = OnDragEnded,
			size = InputSizeModule.Medium,
			variant = SliderVariantModule.Utility,
			width = UDim.new(1, 0),
			knobVisibility = VisibilityModule.Always,
			knob = CgResultEntry3
		})
		CgResult[17] = OnDragEnded
		CgResult[18] = OnDragStarted
		CgResult[19] = OnValueChanged
		CgResult[20] = Value
		CgResult[21] = CgResultEntry3
		CgResult[22] = CgResultEntry6
	end
	if IsSliderTypeMatch then
		local CgResultEntry7 = CgResult[33]
		
		if CgResult[32] ~= CgResultEntry then
			CgResultEntry7 = WithCommonPropsModule(CgResultEntry, { tag = "size-full-300" })
			CgResult[32] = CgResultEntry
			CgResult[33] = CgResultEntry7
		end
		local _UDim2 = UDim2.fromOffset(UseTokensModuleResult.Size.Size_300, UseTokensModuleResult.Size.Size_300)
		local CgResultEntry9 = CgResult[35]
		
		if CgResult[34] ~= _UDim2 then
			CgResultEntry9 = ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = "component_assets/checkerboard_12",
				tag = "size-full",
				ZIndex = 1,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = _UDim2,
				cornerRadius = UDim.new(1, 0)
			})
			CgResult[34] = _UDim2
			CgResult[35] = CgResultEntry9
		end
		local _ = CgResult[38]
		local CgResultEntry10 = CgResult[39]
		
		if CgResult[36] ~= Color or CgResult[37] ~= Transparency then
			local UIGradient = ReactCompilerRuntimeModule.el("UIGradient", { Color = Color, Transparency = Transparency }, nil, ReactCompilerRuntimeModule.PK)
			CgResultEntry10 = ReactModule.createElement(ViewModule, list[5], { Gradient = UIGradient })
			CgResult[36] = Color
			CgResult[37] = Transparency
			CgResult[38] = UIGradient
			CgResult[39] = CgResultEntry10
		end
		local CgResultEntry11 = CgResult[42]
		
		if CgResult[40] ~= CgResultEntry9 or CgResult[41] ~= CgResultEntry10 then
			CgResultEntry11 = ReactModule.createElement(ViewModule, list[3], {
				Checkerboard = CgResultEntry9,
				GradientOverlay = CgResultEntry10
			})
			CgResult[40] = CgResultEntry9
			CgResult[41] = CgResultEntry10
			CgResult[42] = CgResultEntry11
		end
		local CgResultEntry12 = CgResult[44]
		
		if CgResult[43] ~= CgResultEntry6 then
			CgResultEntry12 = ReactModule.createElement(ViewModule, list[6], { Slider = CgResultEntry6 })
			CgResult[43] = CgResultEntry6
			CgResult[44] = CgResultEntry12
		end
		local CgResultEntry13 = CgResult[48]
		
		if CgResult[45] ~= CgResultEntry7 or CgResult[46] ~= CgResultEntry11 or CgResult[47] ~= CgResultEntry12 then
			CgResultEntry13 = ReactModule.createElement(ViewModule, CgResultEntry7, {
				Background = CgResultEntry11,
				SliderContainer = CgResultEntry12
			})
			CgResult[45] = CgResultEntry7
			CgResult[46] = CgResultEntry11
			CgResult[47] = CgResultEntry12
			CgResult[48] = CgResultEntry13
		end
		return CgResultEntry13
	else
		local White100 = UseTokensModuleResult.Color.Extended.White.White_100
		local CgResultEntry8 = CgResult[25]
		
		if CgResult[23] ~= CgResultEntry or CgResult[24] ~= White100 then
			CgResultEntry8 = WithCommonPropsModule(CgResultEntry, {
				tag = "row align-y-center size-full-300 stroke-standard stroke-emphasis radius-circle",
				backgroundStyle = UseTokensModuleResult.Color.Extended.White.White_100
			})
			CgResult[23] = CgResultEntry
			CgResult[24] = White100
			CgResult[25] = CgResultEntry8
		end
		local UIGradient = CgResult[27]
		
		if CgResult[26] ~= Color then
			UIGradient = ReactCompilerRuntimeModule.el("UIGradient", { Color = Color }, nil, ReactCompilerRuntimeModule.PK)
			CgResult[26] = Color
			CgResult[27] = UIGradient
		end
		local Element = CgResult[31]
		
		if CgResult[28] ~= CgResultEntry6 or (CgResult[29] ~= CgResultEntry8 or CgResult[30] ~= UIGradient) then
			Element = ReactModule.createElement(ViewModule, CgResultEntry8, { Gradient = UIGradient, Slider = CgResultEntry6 })
			CgResult[28] = CgResultEntry6
			CgResult[29] = CgResultEntry8
			CgResult[30] = UIGradient
			CgResult[31] = Element
		end
		return Element
	end
end

return ColorSlider