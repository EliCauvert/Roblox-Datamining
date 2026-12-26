-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script.Parent.Parent
local _ = require(Parent.AppCommonLib)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local IsReactProfilingEnabled = require(Parent.RoactUtils).Profiling.isReactProfilingEnabled
local SupportTerminalMilestoneInReactProfilerLogger = game:DefineFastFlag("SupportTerminalMilestoneInReactProfilerLogger", false)
local AppLaunchReactProfilerLoggerCollectionTimeoutSec = game:DefineFastInt("AppLaunchReactProfilerLoggerCollectionTimeoutSec", 30)
local SupportedAppLaunchMilestonesForReactProfilerLogger = game:DefineFastString("SupportedAppLaunchMilestonesForReactProfilerLogger", "lua_app_starter_script_requires_end,fetch_homepage_data_begin,fetch_homepage_data_end,home_page_interactive")

local function getSupportedMilestones()
	-- upvalues: SupportedAppLaunchMilestonesForReactProfilerLogger (copy)
	local T = {}
	
	for _, Value in SupportedAppLaunchMilestonesForReactProfilerLogger:split(",") do
		T[Value] = true
	end
	return T
end

local Config = {
	eventName = "AppLaunchReactProfilerUpdateCount",
	throttlingPercentage = 0,
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 25 }
}
local Config1 = {
	eventName = "AppLaunchReactProfilerRenderDuration",
	throttlingPercentage = 0,
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 25 }
}
local Config2 = {
	eventName = "AppLaunchReactProfilerCommitDuration",
	throttlingPercentage = 0,
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 25 }
}
local Config3 = {
	eventName = "AppLaunchReactProfilerExclusiveRenderDuration",
	throttlingPercentage = 0,
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 25 }
}
local Config4 = {
	eventName = "AppLaunchReactProfilerExclusiveCommitDuration",
	throttlingPercentage = 0,
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 25 }
}

local function logProfilerData(List)
	-- upvalues: TelemetryService (copy), Config (copy), Config1 (copy), Config2 (copy), Config3 (copy), Config4 (copy)
	if next(List) == nil then return end
	for _, ProfilerData in List do
		TelemetryService:LogStat(Config, {
			customFields = {
				profilerId = ProfilerData.profilerId,
				milestoneName = ProfilerData.milestoneName
			}
		}, ProfilerData.updateCount)
		TelemetryService:LogStat(Config1, {
			customFields = {
				profilerId = ProfilerData.profilerId,
				milestoneName = ProfilerData.milestoneName
			}
		}, ProfilerData.renderDuration)
		TelemetryService:LogStat(Config2, {
			customFields = {
				profilerId = ProfilerData.profilerId,
				milestoneName = ProfilerData.milestoneName
			}
		}, ProfilerData.commitDuration)
		TelemetryService:LogStat(Config3, {
			customFields = {
				profilerId = ProfilerData.profilerId,
				milestoneName = ProfilerData.milestoneName
			}
		}, ProfilerData.exclusiveRenderDuration)
		TelemetryService:LogStat(Config4, {
			customFields = {
				profilerId = ProfilerData.profilerId,
				milestoneName = ProfilerData.milestoneName
			}
		}, ProfilerData.exclusiveCommitDuration)
	end
end

local function createProfilerData(ProfilerId, MilestoneName)
	return {
		updateCount = 0,
		renderDuration = 0,
		commitDuration = 0,
		exclusiveRenderDuration = 0,
		exclusiveCommitDuration = 0,
		profilerId = ProfilerId,
		milestoneName = MilestoneName
	}
end

local function updateProfilerData(ProfilerData, p1) --[[ Line: 133 | Recovered 2 calls inlined by the compiler ]]
	ProfilerData.updateCount += 1
	ProfilerData.renderDuration += p1.render.duration
	ProfilerData.commitDuration += p1.commit.duration
	ProfilerData.exclusiveRenderDuration += p1.render.exclusiveDuration
	ProfilerData.exclusiveCommitDuration += p1.commit.exclusiveDuration
end

return function(p1, EventName)
	-- upvalues: IsReactProfilingEnabled (copy), SupportTerminalMilestoneInReactProfilerLogger (copy), SupportedAppLaunchMilestonesForReactProfilerLogger (copy), LoggingProtocolModule (copy), AppLaunchReactProfilerLoggerCollectionTimeoutSec (copy), logProfilerData (copy), updateProfilerData (copy)
	if not IsReactProfilingEnabled then return end
	local T = {}
	local List = {}
	
	local function correlateProfilerData()
		-- upvalues: T (ref), List (ref), updateProfilerData (upval)
		local List1 = {}
		
		for ProfilerId, Value in T do
			local Count = #Value
			local CountList = #List
			local Index = 1
			local Index1 = 1
			local v1 = nil
			local Data = {
				milestoneName = "aggregate",
				updateCount = 0,
				renderDuration = 0,
				commitDuration = 0,
				exclusiveRenderDuration = 0,
				exclusiveCommitDuration = 0,
				profilerId = ProfilerId
			}
			while Index <= Count and Index1 <= CountList do
				local Entry = Value[Index]
				local Item = List[Index1]
				
				if v1 == nil then
					v1 = {
						updateCount = 0,
						renderDuration = 0,
						commitDuration = 0,
						exclusiveRenderDuration = 0,
						exclusiveCommitDuration = 0,
						profilerId = ProfilerId,
						milestoneName = Item.eventName
					}
				end
				if Entry.render.startTime < Item.eventTime then
					updateProfilerData(v1, Entry)
					updateProfilerData(Data, Entry)
					Index += 1
				else
					if v1.updateCount > 0 then
						table.insert(List1, v1)
					end
					Index1 += 1
					v1 = nil
				end
			end
			if v1 and v1.updateCount > 0 then
				table.insert(List1, v1)
			end
			if Data.updateCount > 0 then
				table.insert(List1, Data)
			end
		end
		T = {}
		List = {}
		
		return List1
	end
	
	local function getOrCreateEventsForProfiler(ProfilerId) --[[ Line: 208 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (ref)
		local Entry = T[ProfilerId]
		
		if Entry == nil then
			Entry = {}
			T[ProfilerId] = Entry
		end
		return Entry
	end
	
	local OnRenderConnection = p1.onRender:connect(function(Render)
		-- upvalues: T (ref), getOrCreateEventsForProfiler (copy)
		local ProfilerId = Render.profilerId
		table.insert(getOrCreateEventsForProfiler(ProfilerId), {
			render = Render,
			commit = {
				duration = 0,
				exclusiveDuration = 0,
				profilerId = Render.profilerId,
				commitTime = Render.commitTime
			}
		})
	end)
	local OnCommitConnection = p1.onCommit:connect(function(Commit)
		-- upvalues: T (ref)
		local ProfilerId = Commit.profilerId
		local Entry = T[ProfilerId]
		
		if Entry == nil then
			Entry = {}
			T[ProfilerId] = Entry
		end
		local Entry1 = Entry[#Entry]
		
		if Entry1 == nil or Entry1.render.commitTime ~= Commit.commitTime then
			warn("Profiler invariants are broken")
		else
			Entry1.commit = Commit
		end
	end)
	local SetDurationLoggerListenerResult = nil
	
	if SupportTerminalMilestoneInReactProfilerLogger then
		local T1 = {}
		
		for _, Value in SupportedAppLaunchMilestonesForReactProfilerLogger:split(",") do
			T1[Value] = true
		end
		SetDurationLoggerListenerResult = LoggingProtocolModule.default:setDurationLoggerListener(function(EventName1)
			-- upvalues: T1 (copy), List (ref), EventName (copy), SetDurationLoggerListenerResult (ref)
			if T1[EventName1] then
				table.insert(List, { eventName = EventName1, eventTime = os.clock() * 1000 })
			end
			if EventName ~= nil and EventName1 == EventName and SetDurationLoggerListenerResult ~= nil then
				SetDurationLoggerListenerResult:disconnect()
				SetDurationLoggerListenerResult = nil
			end
		end)
	else
		SetDurationLoggerListenerResult = LoggingProtocolModule.default:setDurationLoggerListener(function(EventName)
			-- upvalues: List (ref)
			table.insert(List, { eventName = EventName, eventTime = os.clock() * 1000 })
		end)
	end
	local function disconnectListeners() --[[ Line: 275 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: OnRenderConnection (ref), OnCommitConnection (ref), SetDurationLoggerListenerResult (ref)
		if OnRenderConnection ~= nil then
			OnRenderConnection:disconnect()
			OnRenderConnection = nil
		end
		if OnCommitConnection ~= nil then
			OnCommitConnection:disconnect()
			OnCommitConnection = nil
		end
		if SetDurationLoggerListenerResult ~= nil then
			SetDurationLoggerListenerResult:disconnect()
			SetDurationLoggerListenerResult = nil
		end
	end
	
	task.delay(AppLaunchReactProfilerLoggerCollectionTimeoutSec, function()
		-- upvalues: OnRenderConnection (ref), OnCommitConnection (ref), SetDurationLoggerListenerResult (ref), correlateProfilerData (copy), logProfilerData (upval), disconnectListeners (copy)
		disconnectListeners()
		logProfilerData((correlateProfilerData()))
	end)
end