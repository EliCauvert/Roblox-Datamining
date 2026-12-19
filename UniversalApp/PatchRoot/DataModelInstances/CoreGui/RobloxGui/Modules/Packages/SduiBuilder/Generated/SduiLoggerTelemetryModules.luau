return table.freeze({
	table.freeze({
		domain = "SduiLogger",
		load = function()
			return require(script.Parent.SduiLoggerTelemetry)
		end,
		events = table.freeze({
			["DiscoverySdui_Counter=DiscoverySdui_Counter_ExecutedInvalidAction"] = table.freeze({
				eventName = "DiscoverySdui_Counter_ExecutedInvalidAction",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_GameTileActivated"] = table.freeze({
				eventName = "DiscoverySdui_Counter_GameTileActivated",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_GameTileActivatedExecuteCallback"] = table.freeze({
				eventName = "DiscoverySdui_Counter_GameTileActivatedExecuteCallback",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_GameTileActivatedWhenDisabled"] = table.freeze({
				eventName = "DiscoverySdui_Counter_GameTileActivatedWhenDisabled",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_LogActionInvalidItemData"] = table.freeze({
				eventName = "DiscoverySdui_Counter_LogActionInvalidItemData",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_LogActionMissingCollectionData"] = table.freeze({
				eventName = "DiscoverySdui_Counter_LogActionMissingCollectionData",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_LogImpressionsMissingCollectionData"] = table.freeze({
				eventName = "DiscoverySdui_Counter_LogImpressionsMissingCollectionData",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_OpenGameDetailsAction"] = table.freeze({
				eventName = "DiscoverySdui_Counter_OpenGameDetailsAction",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_OpenGameDetailsActionFinish"] = table.freeze({
				eventName = "DiscoverySdui_Counter_OpenGameDetailsActionFinish",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			["DiscoverySdui_Counter=DiscoverySdui_Counter_WebViewNotSupportedForLink"] = table.freeze({
				eventName = "DiscoverySdui_Counter_WebViewNotSupportedForLink",
				trigger = "timer",
				fields = table.freeze({
					componentType = "string?",
					name = "string?",
					parserName = "string?",
					propName = "string?"
				})
			}),
			DiscoverySdui_ErrorCounter = table.freeze({
				eventName = "DiscoverySdui_ErrorCounter",
				trigger = "timer",
				fieldSources = table.freeze({ page = "appPage" }),
				fields = table.freeze({
					componentType = "string?",
					errorType = "string",
					name = "string?",
					page = "string",
					parserName = "string?",
					propName = "string?"
				})
			}),
			DiscoverySdui_ErrorDetails = table.freeze({
				eventName = "DiscoverySdui_ErrorDetails",
				trigger = "timer",
				open = true,
				fieldSources = table.freeze({ page = "appPage" }),
				fields = table.freeze({
					componentType = "string?",
					errorType = "string",
					fullName = "string?",
					message = "string?",
					name = "string?",
					page = "string",
					parserName = "string?",
					propName = "string?",
					rctPath = "string?",
					templateId = "string?",
					value = "string|number|boolean?"
				})
			}),
			DiscoverySdui_FeedStats = table.freeze({
				eventName = "DiscoverySdui_FeedStats",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					appPage = "string",
					feedSource = "string",
					hasOneByTwo = "boolean?",
					sduiResponseRequestId = "string?"
				})
			})
		})
	})
})