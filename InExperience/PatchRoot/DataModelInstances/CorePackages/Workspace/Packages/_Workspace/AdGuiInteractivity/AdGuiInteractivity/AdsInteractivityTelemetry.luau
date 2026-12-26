-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local LoggingProtocolModule = require(script.Parent.Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "AdMenuEvent",
	description = "        This event is fired when a user interacts with the ad menu.\n    ",
	links = "https://roblox.atlassian.net/browse/ADS-6383",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 24, 10, 29 }
}
local Data1 = {
	eventName = "WhyThisAdEvent",
	description = "        This event is fired when a user interacts with the \"Why this ad?\" button.\n    ",
	links = "https://roblox.atlassian.net/browse/ADS-6383",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 24, 10, 29 }
}
local Data2 = {
	eventName = "ReportAdEvent",
	description = "        This event is fired when a user interacts with the \"Report this ad\" button.\n    ",
	links = "https://roblox.atlassian.net/browse/ADS-6383",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 24, 10, 29 }
}
local Data3 = {
	eventName = "ImmersiveBrandedAdButtonClickEvent",
	description = "This event is fired when a user clicks one of the immersive branded ad buttons (disclosure, \"Why this ad?\", or \"Report this ad\").",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 26, 3, 11 }
}
local Data4 = {
	eventName = "ImmersiveBrandedAdLinkingFailedEvent",
	description = "This event is fired when a user tries to click one of the immersive branded ad menu/dialog links, but LinkingProtocol fails.",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 26, 3, 24 }
}

return {
	logAdMenuEvent = function(State)
		-- upvalues: Default (copy), Data (copy)
		Default:logRobloxTelemetryCounter(Data, 1, { state = State })
	end,
	logWhyThisAdEvent = function()
		-- upvalues: Default (copy), Data1 (copy)
		Default:logRobloxTelemetryCounter(Data1, 1)
	end,
	logReportAdEvent = function(State)
		-- upvalues: Default (copy), Data2 (copy)
		Default:logRobloxTelemetryCounter(Data2, 1, { state = State })
	end,
	logImmersiveBrandedAdButtonClickCounter = function(ButtonName)
		-- upvalues: Default (copy), Data3 (copy)
		Default:logRobloxTelemetryCounter(Data3, 1, { buttonName = ButtonName })
	end,
	logImmersiveBrandedAdLinkingFailedCounter = function(LinkName)
		-- upvalues: Default (copy), Data4 (copy)
		Default:logRobloxTelemetryCounter(Data4, 1, { linkName = LinkName })
	end
}