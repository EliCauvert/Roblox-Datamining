local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BodyShapeMappingModule = require(script.Parent.BodyShapeMapping)
local GetGuiInputPositionModule = require(AvatarWorkshop.Utils.getGuiInputPosition)
local UseDisableChromeWindowDragModule = require(AvatarWorkshop.Hooks.useDisableChromeWindowDrag)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance

return function(Frame)
	-- upvalues: UseTokensFunction (copy), BodyShapeMappingModule (copy), ReactModule (copy), UseDisableChromeWindowDragModule (copy), GetGuiInputPositionModule (copy), FoundationModule (copy), View (copy), StateLayerAffordance (copy)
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
	local OnValueChangedFunction = Frame.onValueChanged
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult (copy), GetGuiInputPositionModule (upval), BodyShapeMappingModule (upval), Constrain (copy), UseRefResult2 (copy), OnValueChangedFunction (copy)
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local PositionInAreaResult = BodyShapeMappingModule.positionInArea(GetGuiInputPositionModule(p1, Current), Current.AbsolutePosition, Current.AbsoluteSize, Constrain)
		
		if PositionInAreaResult ~= nil and PositionInAreaResult ~= UseRefResult2.current then
			UseRefResult2.current = PositionInAreaResult
			OnValueChangedFunction(PositionInAreaResult)
		end
	end, { Constrain, OnValueChangedFunction })
	local OnDragEndedFunction = Frame.onDragEnded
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
			[ReactModule.Event.DragStart] = ReactModule.useCallback(function(_, p1)
				-- upvalues: UseResult (copy)
				UseResult(p1)
			end, { UseResult }),
			[ReactModule.Event.DragContinue] = ReactModule.useCallback(function(_, p1)
				-- upvalues: UseResult (copy)
				UseResult(p1)
			end, { UseResult }),
			[ReactModule.Event.DragEnd] = ReactModule.useCallback(function()
				-- upvalues: OnDragEndedFunction (copy), UseRefResult2 (copy)
				if OnDragEndedFunction then
					OnDragEndedFunction(UseRefResult2.current)
				end
			end, { OnDragEndedFunction })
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