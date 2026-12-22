return table.freeze({
	table.freeze({
		domain = "ShellError",
		load = function()
			return require(script.Parent.ShellErrorTelemetry)
		end,
		events = table.freeze({
			LuaAppShell_Error = table.freeze({
				eventName = "LuaAppShell_Error",
				fields = table.freeze({ area = "string", errorKind = "string" })
			})
		})
	})
})