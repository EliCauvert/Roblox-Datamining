return table.freeze({
	table.freeze({
		domain = "ChartsSortDetail",
		load = function()
			return require(script.Parent.ChartsSortDetailTelemetry)
		end,
		events = table.freeze({})
	})
})