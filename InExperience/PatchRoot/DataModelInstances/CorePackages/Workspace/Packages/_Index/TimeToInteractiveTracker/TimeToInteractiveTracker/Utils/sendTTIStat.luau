-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local DashModule = require(Parent.Dash)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local AppCommonLibModule = require(Parent.AppCommonLib)
local NewResult = require(Parent.TelemetryService).EventStreamReporter.new(Default)
local IsSpatialFunction = AppCommonLibModule.isSpatial
local TtiDebugLogModule = require(script.Parent.ttiDebugLog)
local UtilModule = require(script.Parent.Util)
local FFlagTTITrackerMemoryTrackingModule = require(script.Parent.FFlagTTITrackerMemoryTracking)
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext
local FFlagLuaAppEdpPrefetch = require(Parent.SharedFlags).FFlagLuaAppEdpPrefetch
local _ = require(script.Parent.Parent.Stores.types)
local TTIMetricsTableName = game:DefineFastString("TTIMetricsTableName", "marketplacePerformanceMetric")
local AXTTIAddNumElementsRendered = game:DefineFastFlag("AXTTIAddNumElementsRendered", false)
local TTIEmitPointsEvent = game:DefineFastFlag("TTIEmitPointsEvent", false)
local Data = {
	eventName = "ua_page_load_time",
	description = "Raw per-page-load TTI event to Elasticsearch (Points) for exact-percentile PLT dashboards.",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	lastUpdated = { 2026, 9, 3 }
}
game:DefineFastInt("TimeToInteractiveTrackerSampleRate", 0)
game:DefineFastInt("TTIPointsEventSampleRate", 0)

local function getDefaultMetadata(MetaData)
	-- upvalues: UserInputService (copy), IsSpatialFunction (copy), RunService (copy), HttpService (copy), DashModule (copy)
	local Text = tostring(UserInputService:GetPlatform())
	
	if IsSpatialFunction() then
		Text = "VR"
	end
	return DashModule.assign({
		AppVersion = RunService:GetRobloxVersion(),
		UserAgent = HttpService:GetUserAgent(),
		CoreScriptVersion = RunService:GetCoreScriptVersion(),
		Platform = Text
	}, MetaData)
end

return function(p1)
	-- upvalues: RunService (copy), getDefaultMetadata (copy), Default (copy), UtilModule (copy), FFlagTTITrackerMemoryTrackingModule (copy), FFlagLuaAppEdpPrefetch (copy), AXTTIAddNumElementsRendered (copy), HttpService (copy), FFlagTTIEventStreamPlaySessionContext (copy), NewResult (copy), TTIMetricsTableName (copy), TTIEmitPointsEvent (copy), Data (copy), TtiDebugLogModule (copy)
	if math.clamp(if p1.samplingRateOverride == nil then game:GetFastInt("TimeToInteractiveTrackerSampleRate") else p1.samplingRateOverride, 0, 1000) < math.random(1, 1000) and not RunService:IsStudio() then return end
	local Tbl = {
		description = "Stat to track Time-To-Interactive (TTI) latency metrics.",
		links = "",
		eventName = p1.statName,
		backends = { "RobloxTelemetryStat" },
		lastUpdated = { 2026, 1, 14 }
	}
	local DefaultMetadata = getDefaultMetadata(p1.metaData)
	
	local function logMemoryStats(Text, TotalMemoryMB, LuaHeapMB)
		-- upvalues: Tbl (copy), Default (upval), DefaultMetadata (copy)
		if TotalMemoryMB then
			local Copy = table.clone(Tbl)
			Copy.eventName = Text .. "_TotalMemoryMB"
			Default:logRobloxTelemetryStat(Copy, TotalMemoryMB, DefaultMetadata)
		end
		if LuaHeapMB then
			local Copy = table.clone(Tbl)
			Copy.eventName = Text .. "_LuaHeapMB"
			Default:logRobloxTelemetryStat(Copy, LuaHeapMB, DefaultMetadata)
		end
	end
	
	Default:logRobloxTelemetryStat(Tbl, p1.deltaMs, DefaultMetadata)
	
	if p1.milestones then
		for _, Value in UtilModule.generateMilestoneStats(p1.statName, p1.milestones) do
			local Copy = table.clone(Tbl)
			Copy.eventName = Value.eventName
			Default:logRobloxTelemetryStat(Copy, Value.deltaMs, DefaultMetadata)
			
			if FFlagTTITrackerMemoryTrackingModule then
				logMemoryStats(Value.eventName, Value.totalMemoryMB, Value.luaHeapMB)
			end
		end
	end
	if FFlagTTITrackerMemoryTrackingModule then
		logMemoryStats(p1.statName, p1.totalMemoryMB, p1.luaHeapMB)
	end
	local Tbl1 = { deltaMs = p1.deltaMs, metricName = p1.statName }
	
	if p1.metaData then
		Tbl1.coldStart = p1.metaData.coldStart
		Tbl1.category = p1.metaData.category
		Tbl1.subcategory = p1.metaData.subcategory
		Tbl1.page = p1.metaData.page
		Tbl1.opaquePage = p1.metaData.opaquePage
		
		if FFlagLuaAppEdpPrefetch then
			Tbl1.prefetch = p1.metaData.prefetch
		end
		if AXTTIAddNumElementsRendered then
			Tbl1.num_elements_rendered = p1.metaData.numElementsRendered
		end
	end
	local DefaultMetadata1 = getDefaultMetadata({})
	Tbl1.appVersion = DefaultMetadata1.AppVersion
	Tbl1.userAgent = DefaultMetadata1.UserAgent
	Tbl1.coreScriptVersion = DefaultMetadata1.CoreScriptVersion
	Tbl1.platform = DefaultMetadata1.Platform
	Tbl1.total_memory_mb = p1.totalMemoryMB
	Tbl1.lua_heap_mb = p1.luaHeapMB
	
	if p1.milestones then
		local MilestonesToProtoResult = UtilModule.milestonesToProto(p1.milestones)
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), MilestonesToProtoResult (copy)
			return HttpService:JSONEncode(MilestonesToProtoResult)
		end)
		
		if Success then
			Tbl1.milestones_json = Result
		end
	end
	local Tbl2 = Tbl1
	
	if FFlagTTIEventStreamPlaySessionContext and (p1.playSessionId or p1.universeId) then
		Tbl2 = table.clone(Tbl1)
		Tbl2.play_session_id = p1.playSessionId
		Tbl2.universe_id = p1.universeId
	end
	NewResult:sendTelemetryEvent(TTIMetricsTableName, TTIMetricsTableName, Tbl2)
	
	if TTIEmitPointsEvent then
		local ClampedValue = math.clamp(game:GetFastInt("TTIPointsEventSampleRate"), 0, 1000)
		
		if math.random(1, 1000) <= ClampedValue or RunService:IsStudio() then
			local Copy = table.clone(Tbl1)
			Copy.milestones_json = nil
			
			if p1.milestones then
				for i, Value in UtilModule.milestonesToPointsFields(p1.milestones) do
					Copy[i] = Value
				end
			end
			Default:logRobloxTelemetryEvent(Data, nil, Copy)
		end
	end
	TtiDebugLogModule("sendTTIStat", p1.statName, p1.deltaMs, Tbl1, p1.milestones)
end