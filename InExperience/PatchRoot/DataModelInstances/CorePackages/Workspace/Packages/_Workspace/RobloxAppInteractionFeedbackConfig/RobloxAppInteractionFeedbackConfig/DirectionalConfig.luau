-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("RobloxAppInteractionFeedbackConfig").Parent
local _ = require(Parent.InteractionFeedback)
local Sounds = require(Parent.SoundManager).Sounds

return {
	Default = {
		Release = {
			Sound = Sounds.AppSelect.Name,
			Haptic = Enum.HapticEffectType.UIClick
		},
		Hover = {
			Sound = Sounds.AppHover1.Name,
			Haptic = Enum.HapticEffectType.UIHover
		}
	},
	PlayExperienceButton = {
		Release = {
			Sound = Sounds.NotificationHigh.Name,
			Haptic = Enum.HapticEffectType.UIClick
		},
		Hover = {
			Sound = Sounds.AppHover1.Name,
			Haptic = Enum.HapticEffectType.UIHover
		}
	},
	MakePurchase = {
		Press = {
			Sound = Sounds.Purchase.Name,
			Haptic = Enum.HapticEffectType.UIClick
		},
		Hover = {
			Sound = Sounds.AppHover1.Name,
			Haptic = Enum.HapticEffectType.UIHover
		}
	}
}