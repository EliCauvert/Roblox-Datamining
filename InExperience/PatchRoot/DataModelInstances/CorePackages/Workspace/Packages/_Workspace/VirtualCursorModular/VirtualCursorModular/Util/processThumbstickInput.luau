-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local PropertiesModule = require(script.Parent.Parent.Properties)

return function(Vector): Vector2
	-- upvalues: PropertiesModule (copy)
	local X = 0
	local ScaledLargest = 0
	
	if PropertiesModule.ThumbstickDeadzone <= Vector.Magnitude then
		local Angle = math.atan2(Vector.Y, Vector.X)
		local AbsoluteThumbstickDeadzone = math.abs(math.cos(Angle) * PropertiesModule.ThumbstickDeadzone)
		local AbsoluteThumbstickDeadzone1 = math.abs(math.sin(Angle) * PropertiesModule.ThumbstickDeadzone)
		X = math.max(math.abs(Vector.X) - AbsoluteThumbstickDeadzone, 0) / (1 - AbsoluteThumbstickDeadzone) * math.sign(Vector.X)
		ScaledLargest = math.max(math.abs(Vector.Y) - AbsoluteThumbstickDeadzone1, 0) / (1 - AbsoluteThumbstickDeadzone1) * math.sign(Vector.Y)
	end
	return Vector2.new(X, -ScaledLargest)
end