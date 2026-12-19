return table.freeze({
	table.freeze({
		domain = "IntervalPerformanceTracker",
		load = function()
			return require(script.Parent.IntervalPerformanceTrackerTelemetry)
		end,
		events = table.freeze({
			intervalFPSStat = table.freeze({
				eventName = "intervalFPSStat",
				anyName = "LogStat",
				trigger = "timer",
				fields = table.freeze({
					appVersion = "string",
					averageFPS = "number?",
					averageFps = "number?",
					coreScriptVersion = "string",
					duration = "number",
					frameBuckets = "string?",
					frameTimeAvgMs = "number?",
					frameTimeDistributionMs = "string?",
					frameTimeStdDevMs = "number?",
					framesCount = "number?",
					intervalName = "string",
					longestFrameTime = "number?",
					platform = "EnumItem|string",
					rawFrameTimesMs = "string?",
					scroll_type = "string?",
					userAgent = "string"
				})
			}),
			luaIntervalPerformanceTrackerTelemetry = table.freeze({
				eventName = "luaIntervalPerformanceTrackerTelemetry",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					averageFPS = "number?",
					duration = "number?",
					frameBuckets = "string?",
					frameTimeAvgMs = "number?",
					frameTimeDistributionMs = "string?",
					frameTimeStdDevMs = "number?",
					framesCount = "number?",
					intervalName = "string",
					longestFrameTime = "number?",
					rawFrameTimesMs = "string?",
					scroll_type = "string?"
				})
			}),
			luaScrollFrameBucket = table.freeze({
				eventName = "luaScrollFrameBucket",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					bucket = "string",
					intervalName = "string",
					mem_tier = "string",
					platform = "string?",
					scroll_type = "string?"
				})
			}),
			luaScrollSession = table.freeze({
				eventName = "luaScrollSession",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					intervalName = "string",
					jank_band = "string",
					mem_tier = "string",
					platform = "string?",
					scroll_type = "string?"
				})
			}),
			robloxFPSMetrics = table.freeze({
				eventName = "robloxFPSMetrics",
				trigger = "timer",
				fields = table.freeze({
					appVersion = "string",
					averageFPS = "number?",
					averageFps = "number?",
					coreScriptVersion = "string",
					duration = "number",
					frameBuckets = "string?",
					frameTimeAvgMs = "number?",
					frameTimeDistributionMs = "string?",
					frameTimeStdDevMs = "number?",
					framesCount = "number?",
					intervalName = "string",
					longestFrameTime = "number?",
					platform = "EnumItem|string",
					rawFrameTimesMs = "string?",
					scroll_type = "string?",
					userAgent = "string"
				})
			})
		})
	})
})