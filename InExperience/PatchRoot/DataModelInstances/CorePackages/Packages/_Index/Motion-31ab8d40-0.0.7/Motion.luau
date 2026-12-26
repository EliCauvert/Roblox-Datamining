-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MotionModule = require(script.Motion)
local _ = require(script.Types)

return {
	createState = MotionModule.createState,
	animate = MotionModule.animate,
	transition = MotionModule.transition,
	useMotion = require(script.Utility.useMotion),
	usePresence = require(script.AnimatePresence.usePresence),
	AnimatePresence = require(script.AnimatePresence.AnimatePresence),
	TransitionPreset = require(script.Enums.TransitionPreset)
}