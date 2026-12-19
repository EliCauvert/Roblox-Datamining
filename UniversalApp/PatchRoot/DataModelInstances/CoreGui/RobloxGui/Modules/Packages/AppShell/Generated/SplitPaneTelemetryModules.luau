return table.freeze({
	table.freeze({
		domain = "SplitPane",
		load = function()
			return require(script.Parent.SplitPaneTelemetry)
		end,
		events = table.freeze({
			SplitPane_PaneControlPressed = table.freeze({
				eventName = "SplitPane_PaneControlPressed",
				trigger = "timer",
				fields = table.freeze({ control = "string" })
			}),
			SplitPane_StateChanged = table.freeze({
				eventName = "SplitPane_StateChanged",
				trigger = "timer",
				fields = table.freeze({ cause = "string", to_state = "string" })
			}),
			SplitPane_SupportRouteOpened = table.freeze({
				eventName = "SplitPane_SupportRouteOpened",
				trigger = "timer",
				fields = table.freeze({})
			}),
			appLaunchViewport = table.freeze({
				eventName = "appLaunchViewport",
				trigger = "timer",
				fields = table.freeze({
					is_landscape = "boolean",
					viewport_height = "number",
					viewport_width = "number"
				})
			}),
			splitPaneViewChange = table.freeze({
				eventName = "splitPaneViewChange",
				trigger = "timer",
				fields = table.freeze({
					action = "number",
					view = "number",
					viewport_height = "number",
					viewport_width = "number"
				})
			})
		})
	})
})