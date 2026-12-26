-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local TooltipOrientationModule = require(script.Parent.Enum.TooltipOrientation)

return function(XOffset: number, YOffset2: number, Bottom, Vector: number, Vector1: number, Vector3, Vector4)
	-- upvalues: TooltipOrientationModule (copy)
	local T = {}
	local NewVector = Vector + Vector1 * 0.5
	local NewVector1 = Vector + Vector1
	local XOffset2 = 0
	local YOffset1 = 0
	local ClampedY = nil
	local XOffset1 = nil
	local YOffset = nil
	local ClampedX = nil
	
	if Bottom == TooltipOrientationModule.Bottom or Bottom == TooltipOrientationModule.Top then
		if not Vector4 and Vector3.Y - NewVector1.Y < YOffset2 + 8 + 12 then
			Bottom = TooltipOrientationModule.Top
		end
		ClampedX = math.clamp(NewVector.X - XOffset * 0.5, 12, Vector3.X - 12 - XOffset)
		XOffset1 = ClampedX - Vector.X
		local XOffsetDelta = XOffset - 12 - 16
		
		if XOffset < 40 then
			T.caretPosition = UDim2.fromScale(0.5, 0)
		elseif Vector4 then
			T.caretPosition = UDim2.fromOffset(math.clamp(Vector1.X * 0.5 + math.abs(Vector1.X * Vector4.X.Scale + Vector4.X.Offset), 12, XOffsetDelta), 0)
		elseif NewVector.X - XOffset * 0.5 >= 12 and NewVector.X + XOffset * 0.5 <= Vector3.X - 12 then
			T.caretPosition = UDim2.fromScale(0.5, 0)
		else
			T.caretPosition = UDim2.fromOffset(math.clamp(NewVector.X - ClampedX, 12, XOffsetDelta), 0)
		end
		T.caretFrameSize = UDim2.fromOffset(XOffset, 8)
		T.caretImageSize = UDim2.fromOffset(16, 8)
		T.caretAnchorPoint = Vector2.new(0.5, 0)
		T.fillDirection = Enum.FillDirection.Vertical
		
		if Bottom == TooltipOrientationModule.Bottom then
			ClampedY = Vector.Y + Vector1.Y
			YOffset = Vector1.Y
			T.caretLayoutOrder = 1
			T.contentLayoutOrder = 2
			YOffset1 = 4
		else
			ClampedY = Vector.Y - YOffset2 - 8
			YOffset = -(YOffset2 + 8)
			T.caretLayoutOrder = 2
			T.contentLayoutOrder = 1
			YOffset1 = -4
		end
	else
		ClampedY = math.clamp(NewVector.Y - YOffset2 * 0.5, 12, Vector3.Y - 12 - YOffset2)
		YOffset = ClampedY - Vector.Y
		local MaxValue = YOffset2 - 12 - 16
		
		if Vector4 then
			T.caretPosition = UDim2.fromOffset(0, (math.clamp(Vector1.Y * 0.5 + math.abs(Vector1.Y * Vector4.Y.Scale + Vector4.Y.Offset), 12, MaxValue)))
		elseif NewVector.Y - YOffset2 * 0.5 >= 12 and NewVector.Y + YOffset2 * 0.5 <= Vector3.Y - 12 or YOffset2 <= 40 then
			T.caretPosition = UDim2.fromScale(0, 0.5)
		else
			T.caretPosition = UDim2.fromOffset(0, (math.clamp(NewVector.Y - ClampedY, 12, YOffset2 - 12 - 16)))
		end
		T.caretFrameSize = UDim2.fromOffset(8, YOffset2)
		T.caretImageSize = UDim2.fromOffset(8, 16)
		T.caretAnchorPoint = Vector2.new(0, 0.5)
		T.fillDirection = Enum.FillDirection.Horizontal
		
		if Bottom == TooltipOrientationModule.Right then
			ClampedX = NewVector1.X
			XOffset1 = Vector1.X
			T.caretLayoutOrder = 1
			T.contentLayoutOrder = 2
			XOffset2 = 4
		else
			ClampedX = Vector.X - XOffset - 8
			XOffset1 = -(XOffset - 8)
			T.caretLayoutOrder = 2
			T.contentLayoutOrder = 1
			XOffset2 = -4
		end
	end
	T.absolutePosition = UDim2.fromOffset(ClampedX, ClampedY)
	T.position = UDim2.fromOffset(XOffset1, YOffset)
	T.animatedDistance = UDim2.fromOffset(XOffset2, YOffset1)
	T.updatedOrientation = Bottom
	
	return T
end