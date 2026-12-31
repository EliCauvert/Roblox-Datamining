local AdjustStickModule = {
	isDeflected = function(Offset): boolean
		return Offset.Magnitude > 0.4
	end,
	isOffAxis = function(Offset, p1): boolean
		return p1 == 1 and math.abs(Offset.X) <= math.abs(Offset.Y)
	end
}

function AdjustStickModule.getDelta(Offset, p1, p2, p3): Vector2?
	-- upvalues: AdjustStickModule (copy)
	if not AdjustStickModule.isDeflected(Offset) or AdjustStickModule.isOffAxis(Offset, p1) then
		return nil
	end
	local _Vector2 = if p1 == 1 then Vector2.new(Offset.X, 0) else Offset
	local Smallest = math.min((_Vector2.Magnitude - 0.4) / 0.6, 1)
	
	if Smallest <= 0 then
		return nil
	else
		local Direction = _Vector2.Unit
		
		return Vector2.new(Direction.X, -Direction.Y) * Smallest * p2 * p3
	end
end

return AdjustStickModule