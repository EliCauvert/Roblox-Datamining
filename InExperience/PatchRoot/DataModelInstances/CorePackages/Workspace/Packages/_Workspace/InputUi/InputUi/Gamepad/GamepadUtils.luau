-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AXSetAngularVelocityIsOptional = game:DefineFastFlag("AXSetAngularVelocityIsOptional", false)
local Module = {
	normalizeStickByDeadzone = function(Direction, p1)
		local Magnitude: number = Direction.Magnitude
		local p2 = p1 or 0.2
		
		if Magnitude < p2 then
			return Vector2.new(0, 0)
		else
			return (Magnitude - p2) / (1 - p2) * Direction.Unit
		end
	end
}

function Module.rotateAndZoom(p1, Scale, Callback: (any) -> (), Callback1: (any) -> (), Callback2: (any) -> ())
	-- upvalues: Module (copy), AXSetAngularVelocityIsOptional (copy)
	local NormalizeStickByDeadzoneResult = Module.normalizeStickByDeadzone(Vector2.new(p1.Position.X, p1.Position.Y))
	
	if NormalizeStickByDeadzoneResult == Vector2.new(0, 0) then return end
	if AXSetAngularVelocityIsOptional then
		if Callback then
			Callback(0)
		end
	else
		Callback(0)
	end
	if Callback1 and math.abs(NormalizeStickByDeadzoneResult.X) > 0.5 then
		Callback1(Scale * NormalizeStickByDeadzoneResult.X * math.pi * 2 / 3)
	end
	if Callback2 and math.abs(NormalizeStickByDeadzoneResult.Y) > 0.5 then
		Callback2(Scale * -NormalizeStickByDeadzoneResult.Y * 10)
	end
end

function Module.mapPositionToDirection(Direction)
	-- upvalues: Module (copy)
	local NormalizeStickByDeadzoneResult = Module.normalizeStickByDeadzone(Direction)
	local X: number = NormalizeStickByDeadzoneResult.X
	local Y: number = NormalizeStickByDeadzoneResult.Y
	
	if X * X + Y * Y > 0.25 then
		local Angle = math.atan2(Y, X)
		
		if Angle > -2.356194490192345 and Angle <= -(math.pi / 4) then
			return Enum.KeyCode.Down
		elseif Angle > -(math.pi / 4) and Angle <= math.pi / 4 then
			return Enum.KeyCode.Right
		elseif Angle > math.pi / 4 and Angle <= 2.356194490192345 then
			return Enum.KeyCode.Up
		elseif Angle > 2.356194490192345 or Angle <= -2.356194490192345 then
			return Enum.KeyCode.Left
		end
	end
	return nil
end

return Module