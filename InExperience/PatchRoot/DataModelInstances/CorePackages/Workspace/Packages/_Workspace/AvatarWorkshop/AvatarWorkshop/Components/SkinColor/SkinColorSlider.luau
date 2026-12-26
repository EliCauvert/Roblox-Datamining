-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SkinColorSliderUtilsModule = require(script.Parent.SkinColorSliderUtils)
local GetGuiInputPositionModule = require(script.Parent.getGuiInputPosition)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local ColorSequence1 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 44, 37)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 55, 49))
})

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ColorSequence1 (copy), ReactModule (copy), SkinColorSliderUtilsModule (copy), GetGuiInputPositionModule (copy), View (copy), StateLayerAffordance (copy)
	local UseTokensResult = UseTokensFunction()
	local ColorSequence2 = Frame.colorSequence or ColorSequence1
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(Frame.value)
	UseRefResult1.current = Frame.value
	local ClampedFrame = math.clamp(Frame.value, 0, 1)
	local ColorAtResult = SkinColorSliderUtilsModule.colorAt(ColorSequence2, ClampedFrame)
	local Size1200 = UseTokensResult.Size.Size_1200
	local Size800 = UseTokensResult.Size.Size_800
	local WhiteColor3 = UseTokensResult.Color.Extended.White.White_100.Color3
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult (copy), GetGuiInputPositionModule (upval), SkinColorSliderUtilsModule (upval), UseRefResult1 (copy), Frame (copy)
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local ValueFromAbsoluteXResult = SkinColorSliderUtilsModule.valueFromAbsoluteX(GetGuiInputPositionModule(p1, Current).X, Current)
		
		if ValueFromAbsoluteXResult ~= UseRefResult1.current then
			Frame.onValueChanged(ValueFromAbsoluteXResult)
		end
	end, { Frame.onValueChanged })
	local UseResult1 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseResult (copy)
		UseResult(p1)
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseResult (copy)
		UseResult(p1)
	end, { UseResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy), UseRefResult1 (copy)
		if Frame.onDragEnded then
			Frame.onDragEnded(UseRefResult1.current)
		end
	end, { Frame.onDragEnded })
	
	return ReactModule.createElement(View, {
		tag = "size-full-1200",
		LayoutOrder = Frame.LayoutOrder,
		stateLayer = { affordance = StateLayerAffordance.None },
		onStateChanged = ReactModule.useCallback(function() end, {}),
		ref = UseRefResult
	}, {
		DragDetector = ReactModule.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			[ReactModule.Event.DragStart] = UseResult1,
			[ReactModule.Event.DragContinue] = UseResult2,
			[ReactModule.Event.DragEnd] = UseResult3
		}),
		VisualTrack = ReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 1,
			Size = UDim2.new(1, 0, 0, Size800),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = WhiteColor3
		}, {
			UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			Gradient = ReactModule.createElement("UIGradient", { Color = ColorSequence2 })
		}),
		Knob = ReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Active = false,
			ZIndex = 2,
			Size = UDim2.fromOffset(Size1200, Size1200),
			AnchorPoint = Vector2.new(ClampedFrame, 0.5),
			Position = UDim2.fromScale(ClampedFrame, 0.5),
			BackgroundColor3 = ColorAtResult
		}, {
			UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) }),
			Stroke = ReactModule.createElement("UIStroke", {
				Thickness = 4,
				Color = WhiteColor3,
				BorderStrokePosition = Enum.BorderStrokePosition.Center
			})
		})
	})
end