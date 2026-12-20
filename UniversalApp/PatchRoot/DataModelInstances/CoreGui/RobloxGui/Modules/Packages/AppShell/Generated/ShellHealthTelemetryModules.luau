return table.freeze({
	table.freeze({
		domain = "ShellHealth",
		load = function()
			return require(script.Parent.ShellHealthTelemetry)
		end,
		events = table.freeze({
			LuaAppLayout_CoveredRelayout = table.freeze({
				eventName = "LuaAppLayout_CoveredRelayout",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppNavigation_BackTime = table.freeze({
				eventName = "LuaAppNavigation_BackTime",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppNavigation_Rejected = table.freeze({
				eventName = "LuaAppNavigation_Rejected",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ reason = "string", route = "string" })
			}),
			LuaAppNavigation_UnchangedPageUpdated = table.freeze({
				eventName = "LuaAppNavigation_UnchangedPageUpdated",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppPage_Entered = table.freeze({
				eventName = "LuaAppPage_Entered",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppPage_MemoryMB = table.freeze({
				eventName = "LuaAppPage_MemoryMB",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string", scope = "string" })
			})
		})
	})
})