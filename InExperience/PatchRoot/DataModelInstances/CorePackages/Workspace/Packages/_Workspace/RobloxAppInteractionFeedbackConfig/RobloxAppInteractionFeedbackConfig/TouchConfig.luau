-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("RobloxAppInteractionFeedbackConfig").Parent
local _ = require(Parent.InteractionFeedback)
local Sounds = require(Parent.SoundManager).Sounds

return {
	Default = {
		SecondaryActivated = { Haptic = Enum.HapticEffectType.UIHover }
	},
	PlayExperienceButton = { Release = { Sound = Sounds.NotificationHigh.Name } },
	MakePurchase = {
		Press = {
			Sound = Sounds.Purchase.Name,
			Haptic = Enum.HapticEffectType.UIClick
		}
	},
	TileLongPress = { Press = { Haptic = Enum.HapticEffectType.UIClick } }
}