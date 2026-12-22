return table.freeze({
	table.freeze({
		domain = "Focus",
		load = function()
			return require(script.Parent.FocusTelemetry)
		end,
		events = table.freeze({
			FocusNavShortcutToggleCounter = table.freeze({
				eventName = "FocusNavShortcutToggleCounter",
				fields = table.freeze({ action = "string", input_type = "string?" })
			}),
			FocusNavShortcutTogglePoints = table.freeze({
				eventName = "FocusNavShortcutTogglePoints",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					action = "string",
					btn = "string",
					input_type = "string?",
					page = "string?"
				})
			}),
			FocusNavToggledCounter = table.freeze({
				eventName = "FocusNavToggledCounter",
				trigger = "timer",
				fields = table.freeze({ entry = "string", input_type = "string?" })
			}),
			FocusNavToggledEvent = table.freeze({
				eventName = "FocusNavToggledEvent",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					entry = "string",
					input_type = "string?",
					keyboard_navigation_duration = "number?",
					keyboard_navigation_trigger = "string?",
					page = "string?"
				})
			}),
			FocusNavToggledPoints = table.freeze({
				eventName = "FocusNavToggledPoints",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					entry = "string",
					input_type = "string?",
					keyboard_navigation_duration = "number?",
					keyboard_navigation_trigger = "string?",
					page = "string?"
				})
			}),
			GlobalAutoFocusFailureCounter = table.freeze({
				eventName = "GlobalAutoFocusFailureCounter",
				trigger = "timer",
				fields = table.freeze({ FailureReason = "string" })
			}),
			GlobalAutoFocusFailureEvent = table.freeze({
				eventName = "GlobalAutoFocusFailureEvent",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					CurrentRoute = "string?",
					FocusPriority = "string?",
					FocusedGuiObject = "string",
					OverlayType = "string?",
					PrevRoute = "string?",
					SelectedCoreObject = "string",
					SelectedObject = "string"
				})
			}),
			GlobalAutoFocusRecoveryCounter = table.freeze({
				eventName = "GlobalAutoFocusRecoveryCounter",
				trigger = "timer",
				fields = table.freeze({})
			}),
			KeyboardFocusModeEnteredCounter = table.freeze({
				eventName = "KeyboardFocusModeEnteredCounter",
				trigger = "timer",
				fields = table.freeze({})
			}),
			KeyboardFocusModeEnteredEvent = table.freeze({
				eventName = "KeyboardFocusModeEnteredEvent",
				trigger = "timer",
				fields = table.freeze({})
			}),
			ShortcutBarToggle = table.freeze({
				eventName = "ShortcutBarToggle",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					action = "string",
					btn = "string",
					input_type = "string?",
					page = "string?"
				})
			})
		})
	})
})