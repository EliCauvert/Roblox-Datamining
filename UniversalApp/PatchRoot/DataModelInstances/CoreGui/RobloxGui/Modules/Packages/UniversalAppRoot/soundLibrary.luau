local HostFlagsModule = require(script:FindFirstAncestor("UniversalAppRoot").Parent.PlatformFlags.hostFlags)

local function _(Value: number): number
	return math.clamp(Value, 0, 100) / 100
end

return function()
	-- upvalues: HostFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	
	return table.freeze({
		AppSelect = {
			soundId = "rbxassetid://17208396156",
			playback = {
				Volume = math.clamp(HostFlagsModuleResult.FIntAppSelectVolumePercentage, 0, 100) / 100
			}
		},
		AppHover1 = {
			soundId = "rbxassetid://17208348006",
			playback = {
				Volume = math.clamp(HostFlagsModuleResult.FIntAppHover1VolumePercentage, 0, 100) / 100
			}
		},
		CallAccept = { soundId = "rbxassetid://14891715516" },
		CallDecline = { soundId = "rbxassetid://14891713083" },
		HangUp = { soundId = "rbxassetid://14891706508" },
		Hover = { soundId = "rbxassetid://14891703967" },
		NotificationHigh = {
			soundId = "rbxassetid://17208361335",
			playback = {
				Volume = math.clamp(HostFlagsModuleResult.FIntAppNotificationHighVolumePercentage, 0, 100) / 100
			}
		},
		Purchase = {
			soundId = "rbxassetid://17208380755",
			playback = {
				Volume = math.clamp(HostFlagsModuleResult.FIntPurchaseVolumePercentage, 0, 100) / 100
			}
		},
		Ringtone = { soundId = "rbxassetid://14891720242" },
		Select = { soundId = "rbxassetid://14891717694" },
		Swipe = { soundId = "rbxassetid://14951578106" },
		VolumeTest = { soundId = "rbxasset://sounds/uuhhh.mp3" },
		VRAppLobbySound = { soundId = "rbxassetid://15227666815" }
	})
end