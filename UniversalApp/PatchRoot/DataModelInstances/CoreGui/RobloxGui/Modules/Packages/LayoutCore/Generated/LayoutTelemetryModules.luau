return table.freeze({
	table.freeze({
		domain = "Layout",
		load = function()
			return require(script.Parent.LayoutTelemetry)
		end,
		events = table.freeze({
			LuaAppLayout_MeasureCapExceeded = table.freeze({
				eventName = "LuaAppLayout_MeasureCapExceeded",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			}),
			LuaAppLayout_MeasureFrames = table.freeze({
				eventName = "LuaAppLayout_MeasureFrames",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			})
		})
	})
})