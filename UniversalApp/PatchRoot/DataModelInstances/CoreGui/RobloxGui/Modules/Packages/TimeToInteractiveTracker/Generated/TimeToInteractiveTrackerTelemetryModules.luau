return table.freeze({
	table.freeze({
		domain = "TimeToInteractiveTracker",
		load = function()
			return require(script.Parent.TimeToInteractiveTrackerTelemetry)
		end,
		events = table.freeze({
			LuaAppNavTTIDiscarded = table.freeze({
				eventName = "LuaAppNavTTIDiscarded",
				trigger = "timer",
				fields = table.freeze({ metricName = "string", reason = "string" })
			}),
			latencyStat = table.freeze({
				eventName = "latencyStat",
				anyName = "LogStat",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					AppVersion = "string?",
					CoreScriptVersion = "string?",
					Platform = "string?",
					UserAgent = "string?",
					category = "string?",
					coldStart = "boolean?",
					numElementsRendered = "number?",
					opaquePage = "string?",
					page = "string?",
					subcategory = "string?"
				})
			}),
			metricsEvent = table.freeze({
				eventName = "metricsEvent",
				nameFlag = "FStringTTIMetricsTableName",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					appVersion = "string?",
					category = "string?",
					coldStart = "boolean?",
					coreScriptVersion = "string?",
					deltaMs = "number",
					lua_heap_mb = "number?",
					metricName = "string",
					milestones_json = "string?",
					num_elements_rendered = "number?",
					opaquePage = "string?",
					page = "string?",
					platform = "string?",
					play_session_id = "string?",
					subcategory = "string?",
					total_memory_mb = "number?",
					universe_id = "number?",
					userAgent = "string?"
				})
			}),
			ua_page_load_time = table.freeze({
				eventName = "ua_page_load_time",
				trigger = "timer",
				open = true,
				fieldSources = table.freeze({ page = "route", route = "route" }),
				fields = table.freeze({
					appVersion = "string?",
					category = "string?",
					coldStart = "boolean?",
					coreScriptVersion = "string?",
					deltaMs = "number?",
					lua_heap_mb = "number?",
					metricName = "string?",
					num_elements_rendered = "number?",
					opaquePage = "string?",
					page = "string?",
					platform = "string?",
					route = "string?",
					subcategory = "string?",
					total_memory_mb = "number?",
					userAgent = "string?"
				})
			})
		})
	})
})