-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Module = {
	SpeedAdjustmentTarget = 0.5,
	CursorRadius = 40,
	SelectionRadius = 40,
	MoveAssistRadius = 80,
	OcclusionRadiusScale = 0.7,
	MaxSpeedRelative = 0.7,
	ThumbstickDeadzone = 0.2,
	ScrollingRadius = 15,
	ScrollingSlowDown = 0.25,
	ScrollingSpeed = 1000,
	MoveAssistExpireTime = 0.5,
	MoveAssistMinInputMagnitude = 0.35
}
setmetatable(Module, {
	__index = function(_, p1)
		error(string.format("%q is not a valid member of properties", (tostring(p1))), 2)
	end
})

return Module