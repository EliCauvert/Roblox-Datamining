local function _(p1, p2)
	return p1.min + (p1.max - p1.min) * p2
end

local _ = function(p1, p2): number
	local MaxDelta = p1.max - p1.min
	
	return if MaxDelta <= 0 then 0 else math.clamp((p2 - p1.min) / MaxDelta, 0, 1)
end

return {
	clampToSquare = function(Vector): Vector2
		return Vector2.new(math.clamp(Vector.X, 0, 1), (math.clamp(Vector.Y, 0, 1)))
	end,
	clampToTriangle = function(Vector): Vector2
		local ClampedValue = math.clamp(Vector.Y, 0, 1)
		local MinValue = ClampedValue / 2
		
		return Vector2.new(math.clamp(Vector.X, MinValue, 1 - MinValue), ClampedValue)
	end,
	triangleToScales = function(Vector, p1, p2, p3)
		local ClampedValue = math.clamp(Vector.Y, 0, 1)
		local MinValue = ClampedValue / 2
		local _Vector2 = Vector2.new(math.clamp(Vector.X, MinValue, 1 - MinValue), ClampedValue)
		local v1 = 1 - _Vector2.Y
		
		return {
			bodyType = p1.min + (p1.max - p1.min) * v1,
			proportion = if v1 <= 0.000001 then p3 or p2.min + (p2.max - p2.min) * 0.5 else p2.min + (p2.max - p2.min) * (1 - math.clamp((_Vector2.X - _Vector2.Y / 2) / v1, 0, 1))
		}
	end,
	scalesToTriangle = function(p1, p2, p3): Vector2
		local BodyType = p1.bodyType
		local MaxDelta = p2.max - p2.min
		local ClampedValue: number = if MaxDelta <= 0 then 0 else math.clamp((BodyType - p2.min) / MaxDelta, 0, 1)
		local Proportion = p1.proportion
		local MaxDelta1 = p3.max - p3.min
		local Y = 1 - ClampedValue
		
		return Vector2.new(Y / 2 + (1 - (if MaxDelta1 <= 0 then 0 else math.clamp((Proportion - p3.min) / MaxDelta1, 0, 1))) * ClampedValue, Y)
	end,
	squareToScales = function(Vector, p1, p2)
		local _Vector2 = Vector2.new(math.clamp(Vector.X, 0, 1), (math.clamp(Vector.Y, 0, 1)))
		
		return {
			width = p1.min + (p1.max - p1.min) * _Vector2.X,
			height = p2.min + (p2.max - p2.min) * (1 - _Vector2.Y)
		}
	end,
	scalesToSquare = function(p1, p2, p3): Vector2
		local Width = p1.width
		local MaxDelta = p2.max - p2.min
		local Height = p1.height
		local MaxDelta1 = p3.max - p3.min
		
		return Vector2.new(if MaxDelta <= 0 then 0 else math.clamp((Width - p2.min) / MaxDelta, 0, 1), 1 - (if MaxDelta1 <= 0 then 0 else math.clamp((Height - p3.min) / MaxDelta1, 0, 1)))
	end,
	positionInArea = function(p1, p2, Vector, Callback)
		return if Vector.X <= 0 or Vector.Y <= 0 then nil else Callback((p1 - p2) / Vector)
	end,
	roundToIncrement = function(p1, p2: number)
		return if p2 <= 0 then p1 else math.round(p1 / p2) * p2
	end
}