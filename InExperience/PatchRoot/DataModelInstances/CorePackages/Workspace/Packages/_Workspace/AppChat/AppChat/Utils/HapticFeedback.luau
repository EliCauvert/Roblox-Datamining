-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("AppChat").Parent.InteractionFeedback)

return {
	HapticFeedbackContext = { Default = "Default" },
	HapticFeedbackType = { Press = "Press", Hover = "Hover", Release = "Release" },
	HapticFeedbackConfig = {
		Default = {
			Press = { Haptic = Enum.HapticEffectType.UIClick },
			Hover = { Haptic = Enum.HapticEffectType.UIHover },
			Release = { Haptic = Enum.HapticEffectType.UIClick }
		}
	}
}