return table.freeze({
	table.freeze({
		domain = "ShellEvents",
		load = function()
			return require(script.Parent.ShellEventsTelemetry)
		end,
		events = table.freeze({
			inputTypeChanged = table.freeze({
				eventName = "inputTypeChanged",
				trigger = "timer",
				fields = table.freeze({
					anyFullGamepadConnected = "boolean?",
					connectedGamepads = "string?",
					gamepadConnected = "boolean",
					inputType = "string?",
					isTvRemote = "boolean?"
				})
			}),
			uiShellOrientationChanged = table.freeze({
				eventName = "uiShellOrientationChanged",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					deviceOrientation = "string",
					experienceOrientation = "string?",
					l2a_session_id = "string?",
					l2a_session_tag = "string?",
					l2b_session_id = "string?",
					l2b_session_tag = "string?",
					page = "string?",
					universeId = "string?",
					viewportX = "number",
					viewportY = "number"
				})
			}),
			uiShellStatusBarTapped = table.freeze({
				eventName = "uiShellStatusBarTapped",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({ page = "string" })
			})
		})
	})
})