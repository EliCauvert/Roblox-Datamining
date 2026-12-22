return table.freeze({
	table.freeze({
		domain = "HttpClient",
		load = function()
			return require(script.Parent.HttpClientTelemetry)
		end,
		events = table.freeze({
			LuaHttpClient_PayloadSize = table.freeze({
				eventName = "LuaHttpClient_PayloadSize",
				trigger = "timer",
				fields = table.freeze({ analyticsKey = "string" })
			}),
			LuaHttpClient_RequestStatus = table.freeze({
				eventName = "LuaHttpClient_RequestStatus",
				trigger = "timer",
				fields = table.freeze({
					analyticsKey = "string",
					httpError = "string?",
					method = "string",
					status = "string",
					statusCode = "number|string"
				})
			}),
			LuaHttpClient_RequestTimer = table.freeze({
				eventName = "LuaHttpClient_RequestTimer",
				trigger = "timer",
				fields = table.freeze({
					DurationConnect = "number?",
					DurationInQueue = "number?",
					DurationMakeRequest = "number?",
					DurationNameLookup = "number?",
					DurationReceiveResponse = "number?",
					DurationSSLHandshake = "number?",
					RoundTripTime = "number?",
					WasRequestRetried = "number?",
					analyticsKey = "string",
					durationMs = "number",
					method = "string",
					status = "string"
				})
			})
		})
	})
})