local Parent = script:FindFirstAncestor("SduiVideoPlayback").Parent
local Tbl = {
	eventName = "EdpVideoPreviewBlockingStatus",
	description = "Telemetry about whether or not the video is blocked by manufacturer/device/max memory",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 25 })
}
local Tbl1 = {
	eventName = "discoveryVideoEnd",
	description = "Fire when discovery video stops playing",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 4, 23 })
}
local Tbl2 = {
	eventName = "discoveryVideoLoadEvent",
	description = "Fire when discovery video finishes loading",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 4, 23 })
}
local Tbl3 = {
	eventName = "discoveryVideoLoop",
	description = "Fire when discovery video loops",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 4, 23 })
}
local Tbl4 = {
	eventName = "discoveryVideoPlay",
	description = "Fire when discovery video playback session starts",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 4, 23 })
}
local Tbl5 = {
	eventName = "videoEngagementEvent",
	description = "Fire when video engagement event is triggered",
	links = "",
	backends = table.freeze({ "Points", "EventIngest" }),
	lastUpdated = table.freeze({ 25, 6, 25 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen4 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen5 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	edpVideoPreviewBlockingStatusConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntVideoBlockingTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendEdpVideoPreviewBlockingStatus = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntVideoBlockingTelemetryThrottleHundredthsPercent
		LogEventFunction(Copy, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	discoveryVideoEndConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoEndEventHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryVideoEnd = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoEndEventHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	discoveryVideoLoadEventConfig = function()
		-- upvalues: Parent (copy), Tbl2 (copy)
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoLoadEventHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryVideoLoadEvent = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl2 (copy), Frozen2 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl2)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoLoadEventHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields
		})
	end,
	discoveryVideoLoopConfig = function()
		-- upvalues: Parent (copy), Tbl3 (copy)
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoLoopEventHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryVideoLoop = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl3 (copy), Frozen3 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl3)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoLoopEventHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen3,
			customFields = CustomFields
		})
	end,
	discoveryVideoPlayConfig = function()
		-- upvalues: Parent (copy), Tbl4 (copy)
		local Copy = table.clone(Tbl4)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoPlayEventHundredthsPercent
		
		return Copy
	end,
	sendDiscoveryVideoPlay = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl4 (copy), Frozen4 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl4)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntDiscoveryVideoPlayEventHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen4,
			customFields = CustomFields
		})
	end,
	videoEngagementEventConfig = function()
		-- upvalues: Tbl5 (copy), Parent (copy)
		local Copy = table.clone(Tbl5)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntVideoEngagementEventHundredthsPercent
		
		return Copy
	end,
	sendVideoEngagementEvent = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), Tbl5 (copy), Frozen5 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl5)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntVideoEngagementEventHundredthsPercent
		LogEventFunction(Copy, {
			eventContext = EventContext,
			standardizedFields = Frozen5,
			customFields = CustomFields
		})
	end,
	eventNames = table.freeze({
		EdpVideoPreviewBlockingStatus = "EdpVideoPreviewBlockingStatus",
		discoveryVideoEnd = "discoveryVideoEnd",
		discoveryVideoLoadEvent = "discoveryVideoLoadEvent",
		discoveryVideoLoop = "discoveryVideoLoop",
		discoveryVideoPlay = "discoveryVideoPlay",
		videoEngagementEvent = "videoEngagementEvent"
	})
})