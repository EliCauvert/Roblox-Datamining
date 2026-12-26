-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local DashModule = require(Parent.Dash)
local Default = require(Parent.LoggingProtocol).default
local AnalyticsServiceModule = require(script.Parent.AnalyticsService)
local IsSpatialFunction = require(Parent.AppCommonLib).isSpatial

local function getAXStatMetadata(MetaData)
	-- upvalues: UserInputService (copy), IsSpatialFunction (copy), RunService (copy), HttpService (copy), DashModule (copy)
	local Platform = UserInputService:GetPlatform()
	
	if IsSpatialFunction() then
		Platform = "VR"
	end
	local AssignResult = {
		AppVersion = RunService:GetRobloxVersion(),
		UserAgent = HttpService:GetUserAgent(),
		CoreScriptVersion = RunService:GetCoreScriptVersion(),
		Platform = Platform
	}
	
	if MetaData and next(MetaData) ~= nil then
		AssignResult = DashModule.assign({}, AssignResult, MetaData)
	end
	return AssignResult
end

return function(p1)
	-- upvalues: getAXStatMetadata (copy), Default (copy), AnalyticsServiceModule (copy)
	if not p1.excludeStat then
		Default:logRobloxTelemetryStat({
			description = "Stat to track Avatar Experience latency.",
			links = "",
			eventName = p1.statName,
			backends = { "RobloxTelemetryStat" },
			lastUpdated = { 2024, 11, 19 }
		}, p1.deltaMs, (getAXStatMetadata(p1.metaData)))
	end
	if not p1.excludeTelemetry then
		local Data = { deltaMs = p1.deltaMs, metricName = p1.statName }
		
		if p1.metaData then
			Data.coldStart = p1.metaData.ColdStart
			Data.category = p1.metaData.Category
			Data.subcategory = p1.metaData.Subcategory
			Data.page = p1.metaData.Page
			Data.opaquePage = p1.metaData.OpaquePage
		end
		local AXStatMetadata = getAXStatMetadata()
		Data.appVersion = AXStatMetadata.AppVersion
		Data.userAgent = AXStatMetadata.UserAgent
		Data.coreScriptVersion = AXStatMetadata.CoreScriptVersion
		Data.platform = AXStatMetadata.Platform
		AnalyticsServiceModule.EventStream:sendEventDeferred(p1.statName, if p1.customEventStreamSchemaName then p1.customEventStreamSchemaName else "marketplacePerformanceMetric", Data)
	end
end