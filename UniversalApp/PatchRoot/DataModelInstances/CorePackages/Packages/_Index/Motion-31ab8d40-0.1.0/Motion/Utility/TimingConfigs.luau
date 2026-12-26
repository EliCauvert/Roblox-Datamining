-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Types)
local TransitionPresetModule = require(Parent.Enums.TransitionPreset)
local Module = {
	presets = {
		[TransitionPresetModule.Default] = {
			duration = 0.3,
			delay = 0,
			easingStyle = { 0.2, 0, 0, 1 }
		},
		[TransitionPresetModule.Quick] = {
			duration = 0.05,
			delay = 0,
			easingStyle = { 0.2, 0, 0, 1 }
		},
		[TransitionPresetModule.Slow] = { duration = 1, delay = 0, easingStyle = { 0.2, 0, 0, 1 } }
	}
}

function Module.getDefaultTransition()
	-- upvalues: Module (copy), TransitionPresetModule (copy)
	local Preset = Module.presets[TransitionPresetModule.Default]
	
	return {
		duration = Preset.duration,
		easingStyle = Preset.easingStyle,
		delay = Preset.delay
	}
end

function Module.createDefaultTransitionState()
	-- upvalues: Module (copy)
	return { default = Module.getDefaultTransition() }
end

return Module