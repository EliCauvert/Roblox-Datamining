-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local EventIngestService = game:GetService("EventIngestService")
local HttpService = game:GetService("HttpService")
local GetPlatformTargetFunction = require(VirtualEvents.Parent.Analytics).getPlatformTarget
local LoggerModule = require(VirtualEvents.logger)

return function(EventName, AdditionalArgs)
	-- upvalues: LoggerModule (copy), HttpService (copy), EventIngestService (copy), GetPlatformTargetFunction (copy)
	LoggerModule:debug(string.format("Fired %q with payload %s", EventName, HttpService:JSONEncode(AdditionalArgs)))
	EventIngestService:SendEventDeferred(GetPlatformTargetFunction(), "virtualEvents", EventName, AdditionalArgs)
end