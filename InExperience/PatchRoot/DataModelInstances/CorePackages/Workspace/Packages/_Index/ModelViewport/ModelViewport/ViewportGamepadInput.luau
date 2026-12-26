-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function rescaleAxis(Value: number, Magnitude: number): number --[[ Line: 1 | Recovered 3 calls inlined by the compiler ]]
	return math.max(math.abs(Value) - Magnitude, 0) / (1 - Magnitude) * math.sign(Value)
end

return {
	applyStickDeadzone = function(Offset, p1)
		-- upvalues: rescaleAxis (copy)
		if Offset.Magnitude < p1 then
			return Vector2.zero
		else
			local Angle = math.atan2(Offset.Y, Offset.X)
			local Magnitude = math.abs(math.cos(Angle) * p1)
			local Magnitude1 = math.abs(math.sin(Angle) * p1)
			local X: number = Offset.X
			local Y: number = Offset.Y
			
			return Vector2.new(rescaleAxis(X, Magnitude), rescaleAxis(Y, Magnitude1))
		end
	end,
	applyTriggerDeadzone = function(A: number, B: number): number
		-- upvalues: rescaleAxis (copy)
		return if A < B then 0 else rescaleAxis(A, B)
	end
}