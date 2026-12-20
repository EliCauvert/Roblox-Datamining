return table.freeze({
	table.freeze({
		domain = "AppChrome",
		load = function()
			return require(script.Parent.AppChromeTelemetry)
		end,
		events = table.freeze({
			AppNav_IsVisibleChanged = table.freeze({
				eventName = "AppNav_IsVisibleChanged",
				trigger = "timer",
				fields = table.freeze({ duration = "number", is_visible = "boolean" })
			}),
			["AppNav_IsVisibleChanged.stat"] = table.freeze({
				eventName = "AppNav_IsVisibleChanged",
				trigger = "timer",
				fields = table.freeze({ device_tier = "string?", is_visible = "boolean" })
			}),
			AppNav_PlacementChanged = table.freeze({
				eventName = "AppNav_PlacementChanged",
				trigger = "timer",
				fields = table.freeze({
					current_placement = "string",
					previous_placement = "string?"
				})
			}),
			AppNav_SwitchTab = table.freeze({
				eventName = "AppNav_SwitchTab",
				trigger = "timer",
				fields = table.freeze({
					current_page = "string",
					duration = "number",
					previous_page = "string"
				})
			}),
			["AppNav_SwitchTab.stat"] = table.freeze({
				eventName = "AppNav_SwitchTab",
				trigger = "timer",
				fields = table.freeze({
					current_page = "string",
					device_tier = "string?",
					previous_page = "string"
				})
			})
		})
	})
})