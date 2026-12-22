local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local GetUserAgentFunction = require(Parent.HttpClient.codecs).getUserAgent
local GetAppVersionModule = require(Parent.TelemetryFields.getAppVersion)
local GetPlatformNameModule = require(Parent.TelemetryFields.getPlatformName)
local TimeToInteractiveTrackerAnalyticsModule = require(TimeToInteractiveTracker.TimeToInteractiveTrackerAnalytics)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local MilestoneUtilitiesModule = require(TimeToInteractiveTracker.Utilities.MilestoneUtilities)
local TtiDebugLogModule = require(TimeToInteractiveTracker.Utilities.ttiDebugLog)
local RunService = game:GetService("RunService")

local function getDefaultMetadata(DefaultMetadata)
	-- upvalues: GetAppVersionModule (copy), GetUserAgentFunction (copy), RunService (copy), GetPlatformNameModule (copy)
	return {
		AppVersion = GetAppVersionModule(),
		UserAgent = GetUserAgentFunction(),
		CoreScriptVersion = RunService:GetCoreScriptVersion(),
		Platform = GetPlatformNameModule(),
		category = DefaultMetadata.category,
		subcategory = DefaultMetadata.subcategory,
		page = DefaultMetadata.page,
		opaquePage = DefaultMetadata.opaquePage,
		coldStart = DefaultMetadata.coldStart,
		numElementsRendered = DefaultMetadata.numElementsRendered
	}
end

return function(p1)
	-- upvalues: HostFlagsModule (copy), RunService (copy), getDefaultMetadata (copy), TimeToInteractiveTrackerAnalyticsModule (copy), MilestoneUtilitiesModule (copy), EncodeJsonModule (copy), TtiDebugLogModule (copy)
	if math.clamp(if p1.samplingRateOverride == nil then HostFlagsModule().FIntTimeToInteractiveTrackerSampleRate else p1.samplingRateOverride, 0, 1000) < math.random(1, 1000) and not RunService:IsStudio() then return end
	local DefaultMetadata = getDefaultMetadata(p1.metaData)
	
	local function _(Text, p2, p3)
		-- upvalues: TimeToInteractiveTrackerAnalyticsModule (upval), DefaultMetadata (copy)
		if p2 then
			TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(Text .. "_TotalMemoryMB", p2, DefaultMetadata)
		end
		if p3 then
			TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(Text .. "_LuaHeapMB", p3, DefaultMetadata)
		end
	end
	
	TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(p1.statName, p1.deltaMs, DefaultMetadata)
	
	if p1.milestones then
		for _, value in MilestoneUtilitiesModule.generateMilestoneStats(p1.statName, p1.milestones) do
			TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(value.eventName, value.deltaMs, DefaultMetadata)
			local EventName = value.eventName
			local TotalMemoryMB1 = value.totalMemoryMB
			local LuaHeapMB1 = value.luaHeapMB
			
			if TotalMemoryMB1 then
				TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(EventName .. "_TotalMemoryMB", TotalMemoryMB1, DefaultMetadata)
			end
			if LuaHeapMB1 then
				TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(EventName .. "_LuaHeapMB", LuaHeapMB1, DefaultMetadata)
			end
		end
	end
	local StatName = p1.statName
	local TotalMemoryMB = p1.totalMemoryMB
	local LuaHeapMB = p1.luaHeapMB
	
	if TotalMemoryMB then
		TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(StatName .. "_TotalMemoryMB", TotalMemoryMB, DefaultMetadata)
	end
	if LuaHeapMB then
		TimeToInteractiveTrackerAnalyticsModule.sendLatencyStat(StatName .. "_LuaHeapMB", LuaHeapMB, DefaultMetadata)
	end
	local config = { deltaMs = p1.deltaMs, metricName = p1.statName }
	
	if p1.metaData then
		config.coldStart = p1.metaData.coldStart
		config.category = p1.metaData.category
		config.subcategory = p1.metaData.subcategory
		config.page = p1.metaData.page
		config.opaquePage = p1.metaData.opaquePage
		config.num_elements_rendered = p1.metaData.numElementsRendered
	end
	local DefaultMetadata1 = getDefaultMetadata({})
	config.appVersion = DefaultMetadata1.AppVersion
	config.userAgent = DefaultMetadata1.UserAgent
	config.coreScriptVersion = DefaultMetadata1.CoreScriptVersion
	config.platform = DefaultMetadata1.Platform
	config.play_session_id = p1.playSessionId
	config.universe_id = p1.universeId
	config.total_memory_mb = p1.totalMemoryMB
	config.lua_heap_mb = p1.luaHeapMB
	
	if p1.milestones then
		local MilestonesToProtoResult = MilestoneUtilitiesModule.milestonesToProto(p1.milestones)
		local Success, Result = pcall(function()
			-- upvalues: EncodeJsonModule (upval), MilestonesToProtoResult (copy)
			return EncodeJsonModule(MilestonesToProtoResult)
		end)
		
		if Success then
			config.milestones_json = Result
		end
	end
	TimeToInteractiveTrackerAnalyticsModule.sendMetricsEvent(config)
	
	if math.random(1, 1000) <= math.clamp(HostFlagsModule().FIntTTIPointsEventSampleRate, 0, 1000) or RunService:IsStudio() then
		local config1 = {
			appVersion = config.appVersion,
			category = config.category,
			coldStart = config.coldStart,
			coreScriptVersion = config.coreScriptVersion,
			deltaMs = config.deltaMs,
			lua_heap_mb = config.lua_heap_mb,
			metricName = config.metricName,
			num_elements_rendered = config.num_elements_rendered,
			opaquePage = config.opaquePage,
			page = config.page,
			platform = config.platform,
			route = p1.metaData.route,
			subcategory = config.subcategory,
			total_memory_mb = config.total_memory_mb,
			userAgent = config.userAgent
		}
		
		if p1.milestones then
			for i, value1 in MilestoneUtilitiesModule.milestonesToPointsFields(p1.milestones) do
				config1[i] = value1
			end
		end
		TimeToInteractiveTrackerAnalyticsModule.sendUa_page_load_time(config1)
	end
	TtiDebugLogModule("sendTTIStat", p1.statName, p1.deltaMs, config, p1.milestones)
end