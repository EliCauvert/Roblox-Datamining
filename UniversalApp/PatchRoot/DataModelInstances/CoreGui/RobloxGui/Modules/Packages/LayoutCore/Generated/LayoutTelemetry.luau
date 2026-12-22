local Parent = script:FindFirstAncestor("LayoutCore").Parent
local config = {
	eventName = "LuaAppLayout_MeasureCapExceeded",
	throttlingPercentage = 10000,
	description = "Measure-before-show hit its frame cap: a page's content was shown unsettled.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config1 = {
	eventName = "LuaAppLayout_MeasureFrames",
	throttlingPercentage = 10000,
	description = "New in lua-apps-next (no lua-apps event of this name). Frames counted from the last release of the page's reveal holds (a hold that holds again restarts the count) until the page was shown, not from mount; 0 to the cap (12).",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}

return table.freeze({
	sendLuaAppLayout_MeasureCapExceeded = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	sendLuaAppLayout_MeasureFrames = function(p1, CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config1, { customFields = CustomFields }, p1)
	end,
	eventNames = table.freeze({
		LuaAppLayout_MeasureCapExceeded = "LuaAppLayout_MeasureCapExceeded",
		LuaAppLayout_MeasureFrames = "LuaAppLayout_MeasureFrames"
	})
})