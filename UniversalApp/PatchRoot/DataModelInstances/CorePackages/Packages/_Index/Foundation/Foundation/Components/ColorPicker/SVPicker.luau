local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local InputSizeModule = require(Foundation.Enums.InputSize)
local KnobModule = require(Foundation.Components.Knob)
local ViewModule = require(Foundation.Components.View)
local ColorUtilsModule = require(Foundation.Components.ColorPicker.colorUtils)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Components.Types)
local config = { showSelectionKnob = true }
local list = {
	function(Hue): Color3
		return Color3.fromHSV(Hue, 1, 1)
	end,
	{ "BackgroundColor3", plainKeys = true },
	{ "BackgroundColor3", plainKeys = true },
	{ "Transparency", plain = true },
	{ "BackgroundColor3", plainKeys = true },
	function(Entry): UDim2
		return UDim2.fromScale(Entry[1], 1 - Entry[2])
	end,
	function(Entry)
		return {
			Transparency = 0,
			Color3 = Color3.fromHSV(Entry[1], Entry[2], Entry[3])
		}
	end
}

return function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), list (copy), ReactModule (copy), ColorUtilsModule (copy), WithCommonPropsModule (copy), KnobModule (copy), InputSizeModule (copy), ViewModule (copy)
	local OnChangedFunction = nil
	local OnDragStartedFunction = nil
	local UseRefResult = nil
	local UseResult = nil
	local CResult = ReactCompilerRuntimeModule.c(42)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	local Hue = CResultEntry.hue
	local Saturation = CResultEntry.saturation
	local Value = CResultEntry.value
	OnChangedFunction = CResultEntry.onChanged
	OnDragStartedFunction = CResultEntry.onDragStarted
	local OnDragEnded = CResultEntry.onDragEnded
	local UseTokensModuleResult = UseTokensModule()
	local CResultEntry1 = CResult[4]
	
	if CResult[3] ~= Hue then
		CResultEntry1 = Hue.map(Hue, list[1])
		CResult[3] = Hue
		CResult[4] = CResultEntry1
	end
	UseRefResult = ReactModule.useRef(nil)
	UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (ref), ColorUtilsModule (upval), OnChangedFunction (ref)
		local Current = UseRefResult.current
		
		if Current then
			local SVFromPosition, SVFromPosition2 = ColorUtilsModule.calculateSVFromPosition(p2, Current.AbsolutePosition, Current.AbsoluteSize)
			OnChangedFunction(SVFromPosition, SVFromPosition2)
			
			return
		end
	end, { OnChangedFunction })
	local UseResult1 = ReactModule.useCallback(function(_, p2)
		-- upvalues: OnDragStartedFunction (ref), UseResult (ref)
		if OnDragStartedFunction then
			OnDragStartedFunction()
		end
		UseResult(p2)
	end, { UseResult, OnDragStartedFunction })
	local UseResult2 = ReactModule.useCallback(function(_, p2)
		-- upvalues: UseResult (ref)
		UseResult(p2)
	end, { UseResult })
	local CResultEntry2 = CResult[6]
	
	if CResult[5] ~= CResultEntry then
		CResultEntry2 = WithCommonPropsModule(CResultEntry, {
			tag = "size-full radius-small",
			ClipsDescendants = true,
			ref = UseRefResult
		})
		CResult[5] = CResultEntry
		CResult[6] = CResultEntry2
	end
	local CResultEntry3 = CResult[10]
	
	if CResult[7] ~= OnDragEnded or CResult[8] ~= UseResult1 or CResult[9] ~= UseResult2 then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[ReactModule.Event.DragStart] = UseResult1,
			[ReactModule.Event.DragContinue] = UseResult2,
			[ReactModule.Event.DragEnd] = OnDragEnded
		})
		CResult[7] = OnDragEnded
		CResult[8] = UseResult1
		CResult[9] = UseResult2
		CResult[10] = CResultEntry3
	end
	local WhiteColor3 = UseTokensModuleResult.Color.Extended.White.White_100.Color3
	local CResultEntry4 = CResult[12]
	
	if CResult[11] ~= WhiteColor3 then
		CResultEntry4 = ReactCompilerRuntimeModule.el("Frame", {
			ZIndex = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = WhiteColor3
		}, nil, list[2])
		CResult[11] = WhiteColor3
		CResult[12] = CResultEntry4
	end
	local _ = CResult[14]
	local CResultEntry5 = CResult[15]
	
	if CResult[13] ~= true then
		local UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0)
			})
		}, nil, ReactCompilerRuntimeModule.P)
		CResultEntry5 = { Gradient = UIGradient }
		CResult[13] = true
		CResult[14] = UIGradient
		CResult[15] = CResultEntry5
	end
	local CResultEntry6 = CResult[17]
	
	if CResult[16] ~= CResultEntry1 then
		CResultEntry6 = ReactCompilerRuntimeModule.el("Frame", {
			ZIndex = 2,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = CResultEntry1
		}, CResultEntry5, list[3])
		CResult[16] = CResultEntry1
		CResult[17] = CResultEntry6
	end
	local BlackColor3 = UseTokensModuleResult.Color.Extended.Black.Black_100.Color3
	local _ = CResult[19]
	local CResultEntry7 = CResult[20]
	
	if CResult[18] ~= true then
		local UIGradient = ReactCompilerRuntimeModule.el("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(1, 0)
			})
		}, nil, list[4])
		CResultEntry7 = { Gradient = UIGradient }
		CResult[18] = true
		CResult[19] = UIGradient
		CResult[20] = CResultEntry7
	end
	local CResultEntry8 = CResult[22]
	
	if CResult[21] ~= BlackColor3 then
		CResultEntry8 = ReactCompilerRuntimeModule.el("Frame", {
			ZIndex = 3,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = BlackColor3
		}, CResultEntry7, list[5])
		CResult[21] = BlackColor3
		CResult[22] = CResultEntry8
	end
	local Knob = nil
	if CResultEntry.showSelectionKnob then
		local CResultEntry9 = CResult[25]
		
		if CResult[23] ~= Saturation or CResult[24] ~= Value then
			local JoinBindingsResult = ReactModule.joinBindings({ Saturation, Value })
			CResultEntry9 = JoinBindingsResult.map(JoinBindingsResult, list[6])
			CResult[23] = Saturation
			CResult[24] = Value
			CResult[25] = CResultEntry9
		end
		local CResultEntry91 = CResult[29]
		
		if CResult[26] ~= Hue or CResult[27] ~= Saturation or CResult[28] ~= Value then
			local JoinBindingsResult = ReactModule.joinBindings({ Hue, Saturation, Value })
			CResultEntry91 = JoinBindingsResult.map(JoinBindingsResult, list[7])
			CResult[26] = Hue
			CResult[27] = Saturation
			CResult[28] = Value
			CResult[29] = CResultEntry91
		end
		local ContrastColor3 = UseTokensModuleResult.Color.System.Contrast.Color3
		local Thicker = UseTokensModuleResult.Stroke.Thicker
		local Transparency = UseTokensModuleResult.Color.System.Contrast.Transparency
		local CResultEntry10 = CResult[35]
		
		if CResult[30] ~= ContrastColor3 or CResult[31] ~= Transparency or CResult[32] ~= Thicker or CResult[33] ~= CResultEntry9 or CResult[34] ~= CResultEntry91 then
			CResultEntry10 = ReactCompilerRuntimeModule.jsx(KnobModule, {
				hasShadow = true,
				ZIndex = 4,
				size = InputSizeModule.Medium,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = CResultEntry9,
				style = CResultEntry91,
				stroke = {
					Color = ContrastColor3,
					Thickness = Thicker,
					Transparency = Transparency
				}
			})
			CResult[30] = ContrastColor3
			CResult[31] = Transparency
			CResult[32] = Thicker
			CResult[33] = CResultEntry9
			CResult[34] = CResultEntry91
			CResult[35] = CResultEntry10
		end
		Knob = CResultEntry10
	else
		Knob = nil
	end
	local Element = CResult[42]
	
	if CResult[36] ~= CResultEntry2 or (CResult[37] ~= CResultEntry3 or CResult[38] ~= CResultEntry4 or CResult[39] ~= CResultEntry6 or CResult[40] ~= CResultEntry8 or CResult[41] ~= Knob) then
		Element = ReactModule.createElement(ViewModule, CResultEntry2, {
			DragDetector = CResultEntry3,
			Base = CResultEntry4,
			Saturation = CResultEntry6,
			Value = CResultEntry8,
			Knob = Knob
		})
		CResult[36] = CResultEntry2
		CResult[37] = CResultEntry3
		CResult[38] = CResultEntry4
		CResult[39] = CResultEntry6
		CResult[40] = CResultEntry8
		CResult[41] = Knob
		CResult[42] = Element
	end
	return Element
end