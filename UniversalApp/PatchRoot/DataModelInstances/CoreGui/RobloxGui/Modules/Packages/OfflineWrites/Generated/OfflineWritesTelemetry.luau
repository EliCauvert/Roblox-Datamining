local Parent = script:FindFirstAncestor("OfflineWrites").Parent
local config = {
	eventName = "LuaAppOfflineWrites_Queue",
	throttlingPercentage = 10000,
	description = "Fires when a held offline write is queued, sent or dropped",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 12, 1 })
}

return table.freeze({
	sendLuaAppOfflineWrites_Queue = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, { eventContext = EventContext, customFields = CustomFields })
	end,
	eventNames = table.freeze({ LuaAppOfflineWrites_Queue = "LuaAppOfflineWrites_Queue" })
})