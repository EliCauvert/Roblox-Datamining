-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084

return table.freeze({
	EventKind = table.freeze({
		RangeChanged = "rangeChanged",
		PoolChanged = "poolChanged",
		ItemViewsSynchronized = "itemViewsSynchronized",
		MeasurementsProcessingStarted = "measurementsProcessingStarted",
		MeasurementsProcessed = "measurementsProcessed",
		ScrollCorrection = "scrollCorrection"
	}),
	PoolAction = table.freeze({
		Create = "create",
		Acquire = "acquire",
		Release = "release",
		Evict = "evict"
	}),
	RangeKind = table.freeze({ Visible = "visible", Rendered = "rendered" }),
	ScrollCorrectionSource = table.freeze({
		Data = "data",
		Measurement = "measurement",
		ProgrammaticScroll = "programmaticScroll",
		Policy = if FFlagViewRecyclerReact084 then "policy" else nil
	})
})