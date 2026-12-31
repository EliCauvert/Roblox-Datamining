local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local BindGamepadAdjustActionModule = require(AvatarWorkshop.Utils.bindGamepadAdjustAction)
local IsFocusInputModule = require(AvatarWorkshop.Utils.isFocusInput)
local SkinColorSliderUtilsModule = require(script.Parent.SkinColorSliderUtils)
local FFlagAvatarWorkshopBuildPageModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopBuildPage)
local GetGuiInputPositionModule = require(AvatarWorkshop.Utils.getGuiInputPosition)
local UseDisableChromeWindowDragModule = require(AvatarWorkshop.Hooks.useDisableChromeWindowDrag)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local ColorSequence1 = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 44, 37)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 55, 49))
})

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ColorSequence1 (copy), ReactModule (copy), FFlagAvatarWorkshopBuildPageModule (copy), UseDisableChromeWindowDragModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), SkinColorSliderUtilsModule (copy), GetGuiInputPositionModule (copy), IsFocusInputModule (copy), BindGamepadAdjustActionModule (copy), View (copy), StateLayerAffordance (copy)
	local UseTokensResult = UseTokensFunction()
	local ColorSequence2 = Frame.colorSequence or ColorSequence1
	local UseRefResult = ReactModule.useRef(nil)
	
	if FFlagAvatarWorkshopBuildPageModule then
		UseDisableChromeWindowDragModule(UseRefResult)
	end
	local UseRefResult1 = ReactModule.useRef(Frame.value)
	UseRefResult1.current = Frame.value
	local UseRefResult2 = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(false) else nil
	local ClampedValue = math.clamp(Frame.value, 0, 1)
	local ColorAtResult = SkinColorSliderUtilsModule.colorAt(ColorSequence2, ClampedValue)
	local Size1200 = UseTokensResult.Size.Size_1200
	local Size800 = UseTokensResult.Size.Size_800
	local WhiteColor3 = UseTokensResult.Color.Extended.White.White_100.Color3
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (upval), UseRefResult2 (ref), UseRefResult (copy), GetGuiInputPositionModule (upval), SkinColorSliderUtilsModule (upval), UseRefResult1 (copy), Frame (copy)
		if FFlagAvatarWorkshopGamepadSupportModule and UseRefResult2 and UseRefResult2.current then return end
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local ValueFromAbsoluteXResult = SkinColorSliderUtilsModule.valueFromAbsoluteX(GetGuiInputPositionModule(p1, Current).X, Current)
		
		if ValueFromAbsoluteXResult ~= UseRefResult1.current then
			Frame.onValueChanged(ValueFromAbsoluteXResult)
		end
	end, { Frame.onValueChanged })
	local UseResult1 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseRefResult2 (ref), IsFocusInputModule (upval), UseResult (copy)
		if UseRefResult2 then
			UseRefResult2.current = IsFocusInputModule()
		end
		UseResult(p1)
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseResult (copy)
		UseResult(p1)
	end, { UseResult })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (upval), UseRefResult2 (ref), Frame (copy), UseRefResult1 (copy)
		if FFlagAvatarWorkshopGamepadSupportModule and UseRefResult2 and UseRefResult2.current then return end
		if Frame.onDragEnded then
			Frame.onDragEnded(UseRefResult1.current)
		end
	end, { Frame.onDragEnded })
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		local UseRefResult3 = ReactModule.useRef(Frame.onValueChanged)
		UseRefResult3.current = Frame.onValueChanged
		local UseRefResult4 = ReactModule.useRef(Frame.onDragEnded)
		UseRefResult4.current = Frame.onDragEnded
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), BindGamepadAdjustActionModule (upval), UseRefResult1 (copy), UseRefResult3 (copy), UseRefResult4 (copy)
			local Current = UseRefResult.current
			
			if Current == nil then return end
			Current.Selectable = true
			Current.NextSelectionLeft = Current
			Current.NextSelectionRight = Current
			
			return BindGamepadAdjustActionModule({ axes = 1, step = 0.05, speed = 0.5, endOnUnbind = true }, function(): boolean
				-- upvalues: Current (copy)
				return game:GetService("GuiService").SelectedCoreObject == Current
			end, {
				onStep = function(p1)
					-- upvalues: UseRefResult1 (upval), UseRefResult3 (upval), UseRefResult4 (upval)
					local ClampedValue = math.clamp(UseRefResult1.current + p1.X, 0, 1)
					
					if ClampedValue ~= UseRefResult1.current then
						UseRefResult1.current = ClampedValue
						UseRefResult3.current(ClampedValue)
						
						if UseRefResult4.current then
							UseRefResult4.current(ClampedValue)
						end
					end
				end,
				onScrub = function(p1)
					-- upvalues: UseRefResult1 (upval), UseRefResult3 (upval)
					local ClampedValue = math.clamp(UseRefResult1.current + p1.X, 0, 1)
					
					if ClampedValue ~= UseRefResult1.current then
						UseRefResult1.current = ClampedValue
						UseRefResult3.current(ClampedValue)
					end
				end,
				onScrubEnded = function()
					-- upvalues: UseRefResult4 (upval), UseRefResult1 (upval)
					if UseRefResult4.current then
						UseRefResult4.current(UseRefResult1.current)
					end
				end
			})
		end, {})
	end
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
			AnchorPoint = Vector2.new(ClampedValue, 0.5),
			Position = UDim2.fromScale(ClampedValue, 0.5),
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