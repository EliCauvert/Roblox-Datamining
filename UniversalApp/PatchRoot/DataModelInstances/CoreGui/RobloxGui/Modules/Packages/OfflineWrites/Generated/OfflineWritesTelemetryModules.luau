return table.freeze({
	table.freeze({
		domain = "OfflineWrites",
		load = function()
			return require(script.Parent.OfflineWritesTelemetry)
		end,
		events = table.freeze({
			LuaAppOfflineWrites_Queue = table.freeze({
				eventName = "LuaAppOfflineWrites_Queue",
				fields = table.freeze({
					ageSec = "number",
					queueSize = "number",
					reason = "string",
					request = "string",
					stage = "string"
				})
			})
		})
	})
})