return table.freeze({
	table.freeze({
		domain = "GameImpressionCounts",
		load = function()
			return require(script.Parent.GameImpressionCountsTelemetry)
		end,
		events = table.freeze({
			["GameImps=Android-GameImps-Campaign"] = table.freeze({
				eventName = "Android-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-GameDetail"] = table.freeze({
				eventName = "Android-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-Games"] = table.freeze({
				eventName = "Android-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-GamesList"] = table.freeze({
				eventName = "Android-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-Home"] = table.freeze({
				eventName = "Android-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-Other"] = table.freeze({
				eventName = "Android-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Android-GameImps-SearchPage"] = table.freeze({
				eventName = "Android-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-Campaign"] = table.freeze({
				eventName = "Mac-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-GameDetail"] = table.freeze({
				eventName = "Mac-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-Games"] = table.freeze({
				eventName = "Mac-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-GamesList"] = table.freeze({
				eventName = "Mac-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-Home"] = table.freeze({
				eventName = "Mac-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-Other"] = table.freeze({
				eventName = "Mac-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Mac-GameImps-SearchPage"] = table.freeze({
				eventName = "Mac-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-Campaign"] = table.freeze({
				eventName = "Other-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-GameDetail"] = table.freeze({
				eventName = "Other-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-Games"] = table.freeze({
				eventName = "Other-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-GamesList"] = table.freeze({
				eventName = "Other-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-Home"] = table.freeze({
				eventName = "Other-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-Other"] = table.freeze({
				eventName = "Other-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Other-GameImps-SearchPage"] = table.freeze({
				eventName = "Other-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-Campaign"] = table.freeze({
				eventName = "PS-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-GameDetail"] = table.freeze({
				eventName = "PS-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-Games"] = table.freeze({
				eventName = "PS-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-GamesList"] = table.freeze({
				eventName = "PS-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-Home"] = table.freeze({
				eventName = "PS-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-Other"] = table.freeze({
				eventName = "PS-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=PS-GameImps-SearchPage"] = table.freeze({
				eventName = "PS-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-Campaign"] = table.freeze({
				eventName = "UWP-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-GameDetail"] = table.freeze({
				eventName = "UWP-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-Games"] = table.freeze({
				eventName = "UWP-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-GamesList"] = table.freeze({
				eventName = "UWP-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-Home"] = table.freeze({
				eventName = "UWP-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-Other"] = table.freeze({
				eventName = "UWP-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=UWP-GameImps-SearchPage"] = table.freeze({
				eventName = "UWP-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-Campaign"] = table.freeze({
				eventName = "VR-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-GameDetail"] = table.freeze({
				eventName = "VR-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-Games"] = table.freeze({
				eventName = "VR-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-GamesList"] = table.freeze({
				eventName = "VR-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-Home"] = table.freeze({
				eventName = "VR-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-Other"] = table.freeze({
				eventName = "VR-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=VR-GameImps-SearchPage"] = table.freeze({
				eventName = "VR-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-Campaign"] = table.freeze({
				eventName = "Win-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-GameDetail"] = table.freeze({
				eventName = "Win-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-Games"] = table.freeze({
				eventName = "Win-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-GamesList"] = table.freeze({
				eventName = "Win-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-Home"] = table.freeze({
				eventName = "Win-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-Other"] = table.freeze({
				eventName = "Win-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=Win-GameImps-SearchPage"] = table.freeze({
				eventName = "Win-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-Campaign"] = table.freeze({
				eventName = "XBox-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-GameDetail"] = table.freeze({
				eventName = "XBox-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-Games"] = table.freeze({
				eventName = "XBox-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-GamesList"] = table.freeze({
				eventName = "XBox-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-Home"] = table.freeze({
				eventName = "XBox-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-Other"] = table.freeze({
				eventName = "XBox-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=XBox-GameImps-SearchPage"] = table.freeze({
				eventName = "XBox-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-Campaign"] = table.freeze({
				eventName = "iOS-GameImps-Campaign",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-GameDetail"] = table.freeze({
				eventName = "iOS-GameImps-GameDetail",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-Games"] = table.freeze({
				eventName = "iOS-GameImps-Games",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-GamesList"] = table.freeze({
				eventName = "iOS-GameImps-GamesList",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-Home"] = table.freeze({
				eventName = "iOS-GameImps-Home",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-Other"] = table.freeze({
				eventName = "iOS-GameImps-Other",
				trigger = "timer",
				fields = table.freeze({})
			}),
			["GameImps=iOS-GameImps-SearchPage"] = table.freeze({
				eventName = "iOS-GameImps-SearchPage",
				trigger = "timer",
				fields = table.freeze({})
			})
		})
	})
})