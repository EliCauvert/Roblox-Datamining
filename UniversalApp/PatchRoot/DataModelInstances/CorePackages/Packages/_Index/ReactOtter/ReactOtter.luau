-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local OtterModule = require(script.Parent.Otter)

return {
	useAnimatedBinding = require(script.useAnimatedBinding),
	useMotor = require(script.useMotor),
	ease = OtterModule.ease,
	spring = OtterModule.spring,
	instant = OtterModule.instant
}