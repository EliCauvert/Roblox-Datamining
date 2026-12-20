return table.freeze({
	table.freeze({
		domain = "ErrorRecovery",
		load = function()
			return require(script.Parent.ErrorRecoveryTelemetry)
		end,
		events = table.freeze({
			LuaAppErrorRecovery_PageBoundaryCaught = table.freeze({
				eventName = "LuaAppErrorRecovery_PageBoundaryCaught",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppRootErrorBoundaryCaught = table.freeze({
				eventName = "LuaAppRootErrorBoundaryCaught",
				trigger = "timer",
				fields = table.freeze({ restart = "string" })
			}),
			LuaAppStartupFatalError = table.freeze({
				eventName = "LuaAppStartupFatalError",
				trigger = "timer",
				fields = table.freeze({ kind = "string" })
			}),
			luaAppRootUnmountQuitTiming = table.freeze({
				eventName = "luaAppRootUnmountQuitTiming",
				trigger = "timer",
				fields = table.freeze({
					heartbeatCapped = "number",
					isSameSession = "number",
					msUnmountToHidden = "number?",
					msUnmountToLastAlive = "number",
					msUnmountToRelaunch = "number",
					platform = "string",
					previousAppVersion = "string",
					previousSessionId = "string",
					restart = "string?",
					trigger = "string",
					wasHidden = "number"
				})
			})
		})
	})
})