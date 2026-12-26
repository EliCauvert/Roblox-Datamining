-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local function clampAxis(Value: number, X: number, X1: number, X2: number): number --[[ Line: 1 | Recovered 2 calls inlined by the compiler ]]
	if X1 <= 0 or X2 <= 0 then
		return Value
	else
		local MinValue = X + X2 / 2
		local MaxValue = X + X1 - X2 / 2
		
		return if MaxValue < MinValue then X + X1 / 2 else math.clamp(Value, MinValue, MaxValue)
	end
end

return function(Vector, Vector1, Vector3, p1, p2)
	-- upvalues: clampAxis (copy)
	if Vector1.X <= 0 or Vector1.Y <= 0 then
		return Vector
	end
	local p3 = p1 or Vector2.zero
	local p4 = p2 or Vector1
	local NewScale = Vector.X.Scale * Vector1.X + Vector.X.Offset
	local NewScale1 = Vector.Y.Scale * Vector1.Y + Vector.Y.Offset
	local X: number = p3.X
	local X1: number = p4.X
	local X2: number = Vector3.X
	local ClampAxisResult: number = clampAxis(NewScale, X, X1, X2)
	local Y: number = p3.Y
	local Y1: number = p4.Y
	local Y2: number = Vector3.Y
	local ClampAxisResult1: number = clampAxis(NewScale1, Y, Y1, Y2)
	return UDim2.fromScale(ClampAxisResult / Vector1.X, ClampAxisResult1 / Vector1.Y)
end