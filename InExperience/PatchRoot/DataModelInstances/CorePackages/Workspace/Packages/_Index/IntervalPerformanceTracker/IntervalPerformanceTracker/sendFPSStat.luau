-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local NewResult = require(Parent.Analytics).Analytics.new((game:GetService("RbxAnalyticsService")))
local DashModule = require(Parent.Dash)
local Default = require(Parent.LoggingProtocol).default
local IsSpatialFunction = require(Parent.AppCommonLib).isSpatial

local function getDefaultMetadata(MetaData)
	-- upvalues: UserInputService (copy), IsSpatialFunction (copy), RunService (copy), HttpService (copy), DashModule (copy)
	local Platform = UserInputService:GetPlatform()
	
	if IsSpatialFunction() then
		Platform = "VR"
	end
	return (DashModule.assign({
		appVersion = RunService:GetRobloxVersion(),
		userAgent = HttpService:GetUserAgent(),
		coreScriptVersion = RunService:GetCoreScriptVersion(),
		platform = Platform
	}, MetaData))
end

return function(p1)
	-- upvalues: getDefaultMetadata (copy), Default (copy), NewResult (copy)
	local IsExcludeEventStream = p1.excludeEventStream ~= false
	local DefaultMetadata = getDefaultMetadata(p1.metaData)
	
	if not p1.excludeStat then
		Default:logRobloxTelemetryStat({
			description = "Stat to track FPS metrics.",
			links = "",
			eventName = p1.statName,
			backends = { "RobloxTelemetryStat" },
			lastUpdated = { 2025, 4, 28 }
		}, p1.interval, DefaultMetadata)
	end
	if not IsExcludeEventStream and p1.eventStreamName then
		NewResult.EventStream:sendEventDeferred(p1.eventStreamName, "robloxFPSMetrics", DefaultMetadata)
	end
end