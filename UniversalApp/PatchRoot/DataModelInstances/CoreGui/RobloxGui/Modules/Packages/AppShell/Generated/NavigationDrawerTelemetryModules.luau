return table.freeze({
	table.freeze({
		domain = "NavigationDrawer",
		load = function()
			return require(script.Parent.NavigationDrawerTelemetry)
		end,
		events = table.freeze({
			coreui_flyout_side_panel_close = table.freeze({
				eventName = "coreui_flyout_side_panel_close",
				fields = table.freeze({
					count = "number?",
					integration_id = "string",
					local_timestamp = "number",
					source = "string?"
				})
			}),
			coreui_flyout_side_panel_open = table.freeze({
				eventName = "coreui_flyout_side_panel_open",
				trigger = "timer",
				fields = table.freeze({
					count = "number?",
					integration_id = "string",
					local_timestamp = "number",
					source = "string?"
				})
			}),
			luaPageLoad = table.freeze({
				eventName = "luaPageLoad",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					locale = "string",
					page = "string",
					rootPageTitle = "string?"
				})
			})
		})
	})
})