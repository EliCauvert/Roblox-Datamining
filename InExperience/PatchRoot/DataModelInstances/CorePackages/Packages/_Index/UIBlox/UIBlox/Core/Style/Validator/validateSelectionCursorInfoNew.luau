-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TModule = require(script.Parent.Parent.Parent.Parent.Parent.t)

return TModule.strictInterface({
	Color = TModule.Color3,
	AnimatedColor = TModule.Color3,
	Transparency = TModule.numberConstrained(0, 1),
	GradientRotationSpeed = TModule.number,
	GradientColorSequence = TModule.ColorSequence,
	GradientTransparencySequence = TModule.NumberSequence,
	Rotation = TModule.number
})