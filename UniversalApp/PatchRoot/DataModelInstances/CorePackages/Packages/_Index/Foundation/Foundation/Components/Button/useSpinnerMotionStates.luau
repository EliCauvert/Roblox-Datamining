-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Foundation").Parent
local _ = require(Parent.React)
local MotionModule = require(Parent.Motion)
local TransitionPreset = MotionModule.TransitionPreset

return function()
	-- upvalues: MotionModule (copy), TransitionPreset (copy)
	return {
		Default = MotionModule.createState({ scale = 0, transparency = 1 }, {
			default = MotionModule.transition(TransitionPreset.Default, { duration = 0.2 }),
			transparency = MotionModule.transition({ duration = 0.2, easingStyle = Enum.EasingStyle.Linear })
		}),
		Loading = MotionModule.createState({ scale = 1, transparency = 0 }, {
			default = MotionModule.transition(TransitionPreset.Default, { duration = 0.2, delay = 0.1 }),
			transparency = MotionModule.transition({ duration = 0.2, easingStyle = Enum.EasingStyle.Linear })
		})
	}
end