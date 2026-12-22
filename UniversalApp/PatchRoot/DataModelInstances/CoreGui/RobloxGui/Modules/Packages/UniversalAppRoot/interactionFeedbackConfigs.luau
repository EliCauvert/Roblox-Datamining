local _ = script:FindFirstAncestor("UniversalAppRoot").Parent
local UIClick = Enum.HapticEffectType.UIClick
local UIHover = Enum.HapticEffectType.UIHover

return {
	spatial = {
		Default = {
			Press = { Sound = "AppSelect", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		},
		PlayExperienceButton = {
			Press = { Sound = "NotificationHigh", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		},
		MakePurchase = {
			Press = { Sound = "Purchase", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		}
	},
	touch = {
		Default = { SecondaryActivated = { Haptic = UIHover } },
		PlayExperienceButton = { Release = { Sound = "NotificationHigh" } },
		MakePurchase = { Press = { Sound = "Purchase", Haptic = UIClick } },
		TileLongPress = { Press = { Haptic = UIClick } }
	},
	directional = {
		Default = {
			Release = { Sound = "AppSelect", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		},
		PlayExperienceButton = {
			Release = { Sound = "NotificationHigh", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		},
		MakePurchase = {
			Press = { Sound = "Purchase", Haptic = UIClick },
			Hover = { Sound = "AppHover1", Haptic = UIHover }
		}
	},
	pointer = {
		Default = { Release = { Sound = "AppSelect" } },
		PlayExperienceButton = { Release = { Sound = "NotificationHigh" } },
		MakePurchase = { Press = { Sound = "Purchase", Haptic = UIClick } }
	}
}