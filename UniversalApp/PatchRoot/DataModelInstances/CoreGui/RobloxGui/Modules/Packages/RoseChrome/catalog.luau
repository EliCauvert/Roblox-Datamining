local function item(Id, Icon, Label)
	return table.freeze({ id = Id, icon = Icon, label = Label })
end

return table.freeze({
	pill = table.freeze({
		(table.freeze({ id = "menu", icon = "Tilt", label = "Roblox Menu" }))
	}),
	disabledTopBar = table.freeze({
		table.freeze({
			id = "chat",
			icon = "SpeechBubbleAlignCenter",
			label = "Chat"
		}),
		table.freeze({ id = "micMute", icon = "MicrophoneSlash", label = "Mic" }),
		table.freeze({
			id = "traversalBack",
			icon = "ChevronLargeLeft",
			label = "Back to previous experience"
		}),
		table.freeze({ id = "shop", icon = "ShoppingBasket", label = "Shop" }),
		table.freeze({ id = "restyleTimer", icon = nil, label = "Restyle timer" }),
		table.freeze({ id = "ageRating", icon = nil, label = "12+" }),
		table.freeze({
			id = "freeTrial",
			icon = "rbxthumb://type=GamePass&id=1&w=150&h=150",
			label = "Free trial"
		}),
		table.freeze({ id = "playerList", icon = "Trophy", label = "Players" }),
		table.freeze({
			id = "partyHeadshots",
			icon = "rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150",
			label = "Party"
		}),
		item("selfView", "PhotoCameraFace", "Self view")
	}),
	experience = {
		icon = "rbxthumb://type=GameIcon&id=1&w=150&h=150",
		name = "Experience"
	},
	controls = table.freeze({
		table.freeze({
			id = "controlChat",
			icon = "SpeechBubbleAlignCenter",
			label = "Chat"
		}),
		table.freeze({
			id = "controlMic",
			icon = "MicrophoneSlash",
			label = "Mic"
		}),
		table.freeze({
			id = "leaderboard",
			icon = "Trophy",
			label = "Leaderboard"
		}),
		table.freeze({ id = "camera", icon = "PhotoCamera", label = "Capture" }),
		table.freeze({
			id = "emotes",
			icon = "SquareFaceWavingHand",
			label = "Emotes"
		}),
		table.freeze({ id = "backpack", icon = "Backpack", label = "Inventory" }),
		table.freeze({ id = "music", icon = "MusicNote", label = "Music" }),
		item("selfieView", "PhotoCameraFace", "Self view")
	}),
	rows = table.freeze({
		table.freeze({ id = "people", icon = "TwoPeople", label = "People" }),
		table.freeze({
			id = "party",
			icon = "TwoPeopleSpeechBubble",
			label = "Party"
		}),
		table.freeze({ id = "settings", icon = "Gear", label = "Settings" }),
		table.freeze({ id = "report", icon = "Flag", label = "Report" }),
		table.freeze({
			id = "avatarSwitcher",
			icon = "CirclePerson",
			label = "Switch avatar"
		}),
		table.freeze({ id = "shopRow", icon = "ShoppingBasket", label = "Shop" }),
		table.freeze({ id = "gallery", icon = "Image", label = "Gallery" }),
		table.freeze({ id = "help", icon = "CircleQuestion", label = "Tips" }),
		table.freeze({ id = "robux", icon = "Robux", label = "Robux" }),
		table.freeze({
			id = "connect",
			icon = "SpeechBubbleAlignCenter",
			label = "Connect"
		}),
		table.freeze({
			id = "invite",
			icon = "PersonArrowFromBottomRight",
			label = "Invite Friends"
		}),
		table.freeze({
			id = "switchServerRow",
			icon = "TwoLocationPinsConnectingArrow",
			label = "Switch Server"
		}),
		table.freeze({
			id = "traversal",
			icon = "Clock",
			label = "Traversal History"
		}),
		table.freeze({
			id = "chartsWindow",
			icon = "ChartThreeVerticalBars",
			label = "Charts"
		}),
		table.freeze({
			id = "chartsSheet",
			icon = "ChartThreeVerticalBars",
			label = "Charts (sheet)"
		}),
		table.freeze({
			id = "chartsDialog",
			icon = "ChartThreeVerticalBars",
			label = "Charts (dialog)"
		}),
		item("debugSettings", nil, "Debug")
	}),
	footer = {
		leave = table.freeze({
			id = "leave",
			icon = "DoorOpenArrowToBottomRight",
			label = "Leave"
		}),
		respawn = table.freeze({
			id = "respawn",
			icon = "PersonStandingArrowReverse",
			label = "Respawn"
		})
	}
})