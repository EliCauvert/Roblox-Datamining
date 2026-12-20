return table.freeze({
	table.freeze({
		domain = "NxmApportioning",
		load = function()
			return require(script.Parent.NxmApportioningTelemetry)
		end,
		events = table.freeze({
			NxmApportioningDiagnostic = table.freeze({
				eventName = "NxmApportioningDiagnostic",
				trigger = "timer",
				open = true,
				fields = table.freeze({ eventKind = "string" })
			})
		})
	})
})