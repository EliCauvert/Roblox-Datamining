local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BodyShapeMappingModule = require(script.Parent.BodyShapeMapping)
local GetGuiInputPositionModule = require(AvatarWorkshop.Utils.getGuiInputPosition)
local UseDisableChromeWindowDragModule = require(AvatarWorkshop.Hooks.useDisableChromeWindowDrag)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local BindGamepadAdjustActionModule = require(AvatarWorkshop.Utils.bindGamepadAdjustAction)
local IsFocusInputModule = require(AvatarWorkshop.Utils.isFocusInput)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance

return function(Frame)
	-- upvalues: UseTokensFunction (copy), BodyShapeMappingModule (copy), ReactModule (copy), UseDisableChromeWindowDragModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), GetGuiInputPositionModule (copy), IsFocusInputModule (copy), BindGamepadAdjustActionModule (copy), FoundationModule (copy), View (copy), StateLayerAffordance (copy)
	local UseTokensResult = UseTokensFunction()
	local Size500: number = UseTokensResult.Size.Size_500
	local XOffset = Size500 / 2
	local Constrain = Frame.constrain or BodyShapeMappingModule.clampToSquare
	local IsIsDisabled = Frame.isDisabled == true
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	UseDisableChromeWindowDragModule(UseRefResult1)
	local UseRefResult2 = ReactModule.useRef(Frame.value)
	UseRefResult2.current = Frame.value
	local UseRefResult3 = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(false) else nil
	local OnValueChangedFunction = Frame.onValueChanged
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult3 (copy), UseRefResult (copy), GetGuiInputPositionModule (upval), BodyShapeMappingModule (upval), Constrain (copy), UseRefResult2 (copy), OnValueChangedFunction (copy)
		if UseRefResult3 and UseRefResult3.current then return end
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local PositionInAreaResult = BodyShapeMappingModule.positionInArea(GetGuiInputPositionModule(p1, Current), Current.AbsolutePosition, Current.AbsoluteSize, Constrain)
		
		if PositionInAreaResult ~= nil and PositionInAreaResult ~= UseRefResult2.current then
			UseRefResult2.current = PositionInAreaResult
			OnValueChangedFunction(PositionInAreaResult)
		end
	end, { Constrain, OnValueChangedFunction, UseRefResult3 })
	local UseResult1 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseRefResult3 (copy), IsFocusInputModule (upval), UseResult (copy)
		if UseRefResult3 then
			UseRefResult3.current = IsFocusInputModule()
		end
		UseResult(p1)
	end, { UseResult, UseRefResult3 })
	local UseResult2 = ReactModule.useCallback(function(_, p1)
		-- upvalues: UseResult (copy)
		UseResult(p1)
	end, { UseResult })
	local OnDragEndedFunction = Frame.onDragEnded
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (copy), OnDragEndedFunction (copy), UseRefResult2 (copy)
		if UseRefResult3 and UseRefResult3.current then return end
		if OnDragEndedFunction then
			OnDragEndedFunction(UseRefResult2.current)
		end
	end, { OnDragEndedFunction, UseRefResult3 })
	
	if FFlagAvatarWorkshopGamepadSupportModule then
		local UseRefResult4 = ReactModule.useRef(Constrain)
		UseRefResult4.current = Constrain
		local UseRefResult5 = ReactModule.useRef(OnValueChangedFunction)
		UseRefResult5.current = OnValueChangedFunction
		local UseRefResult6 = ReactModule.useRef(OnDragEndedFunction)
		UseRefResult6.current = OnDragEndedFunction
		local UseRefResult7 = ReactModule.useRef(IsIsDisabled)
		UseRefResult7.current = IsIsDisabled
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult1 (copy), IsIsDisabled (copy)
			local Current = UseRefResult1.current
			
			if Current ~= nil then
				Current.Selectable = not IsIsDisabled
			end
		end, { IsIsDisabled })
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult1 (copy), BindGamepadAdjustActionModule (upval), UseRefResult7 (copy), UseRefResult4 (copy), UseRefResult2 (copy), UseRefResult5 (copy), UseRefResult6 (copy)
			local Current = UseRefResult1.current
			
			if Current == nil then return end
			return BindGamepadAdjustActionModule({ axes = 2, speed = 0.5 }, function(): boolean
				-- upvalues: UseRefResult7 (upval), Current (copy)
				return not UseRefResult7.current and game:GetService("GuiService").SelectedCoreObject == Current
			end, {
				onScrub = function(p1)
					-- upvalues: UseRefResult4 (upval), UseRefResult2 (upval), UseRefResult5 (upval)
					local CurrentResult = UseRefResult4.current(UseRefResult2.current + p1)
					
					if CurrentResult ~= UseRefResult2.current then
						UseRefResult2.current = CurrentResult
						UseRefResult5.current(CurrentResult)
					end
				end,
				onScrubEnded = function()
					-- upvalues: UseRefResult6 (upval), UseRefResult2 (upval)
					if UseRefResult6.current then
						UseRefResult6.current(UseRefResult2.current)
					end
				end
			})
		end, {})
	end
	local ClampToSquareResult = BodyShapeMappingModule.clampToSquare(Frame.value)
	local config = {
		Knob = ReactModule.createElement(FoundationModule.Knob, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(ClampToSquareResult.X, ClampToSquareResult.Y),
			isDisabled = IsIsDisabled
		})
	}
	local _UDim2 = UDim2.fromOffset(XOffset, XOffset)
	local _UDim2_1 = UDim2.fromOffset(Frame.width, Frame.height)
	
	return ReactModule.createElement(View, {
		Size = UDim2.fromOffset(Frame.width + Size500, Frame.height + Size500),
		Position = if Frame.Position then Frame.Position - UDim2.fromOffset(XOffset, XOffset) else nil,
		LayoutOrder = Frame.LayoutOrder,
		stateLayer = { affordance = StateLayerAffordance.None },
		onStateChanged = ReactModule.useCallback(function() end, {}),
		testId = Frame.testId,
		ref = UseRefResult1
	}, {
		DragDetector = ReactModule.createElement("UIDragDetector", {
			DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
			Enabled = not IsIsDisabled,
			[ReactModule.Event.DragStart] = UseResult1,
			[ReactModule.Event.DragContinue] = UseResult2,
			[ReactModule.Event.DragEnd] = UseResult3
		}),
		Content = ReactModule.createElement(View, {
			tag = "size-full",
			GroupTransparency = if IsIsDisabled then 0.5 else nil
		}, {
			Area = if Frame.backgroundImage then ReactModule.createElement(FoundationModule.Image, {
				Image = Frame.backgroundImage,
				imageStyle = UseTokensResult.Color.Shift.Shift_200,
				Position = _UDim2,
				Size = _UDim2_1,
				ref = UseRefResult
			}, config) else ReactModule.createElement(View, {
				tag = "radius-medium bg-shift-200",
				Position = _UDim2,
				Size = _UDim2_1,
				ref = UseRefResult
			}, config)
		})
	})
end