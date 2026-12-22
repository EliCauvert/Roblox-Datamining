return table.freeze({
	table.freeze({
		domain = "SduiPage",
		load = function()
			return require(script.Parent.SduiPageTelemetry)
		end,
		events = table.freeze({
			LuaAppSdui_PageContentSwitched = table.freeze({
				eventName = "LuaAppSdui_PageContentSwitched",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({
					from = "string",
					pageKey = "string",
					route = "string",
					to = "string"
				})
			}),
			Sdui_LoadMoreFromApi = table.freeze({
				eventName = "Sdui_LoadMoreFromApi",
				trigger = "timer",
				fields = table.freeze({ surfaceKey = "string" })
			}),
			Sdui_MissingRoot = table.freeze({
				eventName = "Sdui_MissingRoot",
				trigger = "timer",
				fields = table.freeze({
					inFlight = "string",
					status = "string",
					surface = "string"
				})
			}),
			Sdui_PageLoadTimer = table.freeze({
				eventName = "Sdui_PageLoadTimer",
				trigger = "timer",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({
					clientHintsDurationMs = "number?",
					dataUpdateDurationMs = "number?",
					netDurationReceiveResponseMs = "number?",
					netRoundTripTimeMs = "number?",
					pageKey = "string",
					requestStatus = "string?",
					responseDecodeDurationMs = "number?",
					route = "string",
					sduiTreeBuildDurationMs = "number?",
					startSource = "string",
					totalDurationMs = "number",
					uiRequestDurationMs = "number?"
				})
			}),
			Sdui_PagePayloadSize = table.freeze({
				eventName = "Sdui_PagePayloadSize",
				trigger = "timer",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ pageKey = "string", route = "string" })
			}),
			Sdui_PageStatus = table.freeze({
				eventName = "Sdui_PageStatus",
				trigger = "timer",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({
					httpError = "string?",
					pageKey = "string",
					route = "string",
					statusCode = "number|string"
				})
			}),
			Sdui_RequestOutcome = table.freeze({
				eventName = "Sdui_RequestOutcome",
				trigger = "timer",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({
					endpoint = "string",
					httpError = "string?",
					outcome = "string",
					pageKey = "string",
					route = "string",
					statusCode = "number|string"
				})
			}),
			Sdui_RequestRetry = table.freeze({
				eventName = "Sdui_RequestRetry",
				trigger = "timer",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({
					attempt = "number",
					endpoint = "string",
					pageKey = "string",
					route = "string"
				})
			}),
			Sdui_StaleResponseDiscarded = table.freeze({
				eventName = "Sdui_StaleResponseDiscarded",
				trigger = "timer",
				fields = table.freeze({ mode = "string", stage = "string", surface = "string" })
			})
		})
	})
})