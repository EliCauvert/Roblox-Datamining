-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local ConstantsModule = require(AvatarViewport.Constants)

return {
	getThumbstickAxis = function(Offset, p1): number
		if Offset.Magnitude < p1 then
			return 0
		else
			local Magnitude = math.abs(math.cos((math.atan2(Offset.Y, Offset.X))) * p1)
			
			return math.max(math.abs(Offset.X) - Magnitude, 0) / (1 - Magnitude) * math.sign(Offset.X)
		end
	end,
	getThumbstickAxisY = function(Offset, p1): number
		if Offset.Magnitude < p1 then
			return 0
		else
			local Magnitude = math.abs(math.sin((math.atan2(Offset.Y, Offset.X))) * p1)
			
			return math.max(math.abs(Offset.Y) - Magnitude, 0) / (1 - Magnitude) * math.sign(Offset.Y)
		end
	end,
	computeYawDeltaDegrees = function(Offset, Scale, Scale1, p1)
		local ScaledLargest = nil
		if Offset.Magnitude < p1 then
			ScaledLargest = 0
		else
			local Magnitude = math.abs(math.cos((math.atan2(Offset.Y, Offset.X))) * p1)
			ScaledLargest = math.max(math.abs(Offset.X) - Magnitude, 0) / (1 - Magnitude) * math.sign(Offset.X)
		end
		return if ScaledLargest == 0 then 0 else -ScaledLargest * Scale1 * Scale
	end,
	computeZoomGestureDelta = function(Offset, Scale, Scale1, p1, p2)
		local Value = nil
		if Offset.Magnitude < p1 then
			Value = 0
		else
			local Magnitude = math.abs(math.sin((math.atan2(Offset.Y, Offset.X))) * p1)
			Value = math.max(math.abs(Offset.Y) - Magnitude, 0) / (1 - Magnitude) * math.sign(Offset.Y)
		end
		return if math.abs(Value) < p2 then 0 else Value * Scale1 * Scale
	end,
	isRotating = function(Offset, p1): boolean
		local ScaledLargest = nil
		if Offset.Magnitude < p1 then
			ScaledLargest = 0
		else
			local Magnitude = math.abs(math.cos((math.atan2(Offset.Y, Offset.X))) * p1)
			ScaledLargest = math.max(math.abs(Offset.X) - Magnitude, 0) / (1 - Magnitude) * math.sign(Offset.X)
		end
		return ScaledLargest ~= 0
	end,
	defaultDeadzone = ConstantsModule.GamepadThumbstickDeadzone,
	getDefaultYawSpeedDegPerSecond = require(AvatarViewport.Flags.GetFIntAvatarViewportGamepadYawDegreesPerSecond),
	getDefaultZoomGestureSpeedPerSecond = require(AvatarViewport.Flags.GetFIntAvatarViewportGamepadZoomGestureSpeedPerSecond),
	defaultZoomAxisThreshold = ConstantsModule.GamepadZoomAxisThreshold
}