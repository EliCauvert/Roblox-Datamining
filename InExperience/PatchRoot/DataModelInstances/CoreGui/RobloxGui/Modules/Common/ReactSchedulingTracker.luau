-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.1ms ]]

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local ReactSchedulingTracker: number = game:DefineFastInt("ReactSchedulingTracker", 0)
local ReactSchedulingTrackerPeriodMs = game:DefineFastInt("ReactSchedulingTrackerPeriodMs", 30000)
local TelemetryServiceMemoryCPUInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServiceMemoryCPUInfoEnabled")
local FStringReactSchedulingContext = require(CorePackages.Workspace.Packages.SharedFlags).FStringReactSchedulingContext
local ReactSchedulingPercentiles: string = game:DefineFastString("ReactSchedulingPercentiles", "10,50,95,99")
local ReactSchedulingKllSketchMaxSize = game:DefineFastInt("ReactSchedulingKllSketchMaxSize", 200)
local DebugReactSchedulingEnableErrorEvents = game:DefineFastFlag("DebugReactSchedulingEnableErrorEvents", false)
local ReactSchedulingTrackerLayoutEffects = game:DefineFastFlag("ReactSchedulingTrackerLayoutEffects", false)
local ReactSchedulingTrackerDataModelUpdate = game:DefineFastFlag("ReactSchedulingTrackerDataModelUpdate", false)
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local EnableCorescriptExecutionTime = game:DefineFastFlag("EnableCorescriptExecutionTime", false)
local ScriptPlusExecutionTimeEnabledEngineFeature = game:GetEngineFeature("ScriptPlusExecutionTimeEnabled")

function applicationId()
	local AppStorageService = game:GetService("AppStorageService")
	
	if AppStorageService then
		local AppInstallationIdItem: string = AppStorageService:GetItem("AppInstallationId")
		local ValueType = typeof(AppInstallationIdItem)
		
		return if ValueType == "number" then tonumber(AppInstallationIdItem) or nil elseif ValueType == "string" then if string.len(AppInstallationIdItem) <= 0 then nil else tonumber((string.sub(AppInstallationIdItem, -string.len((tostring(10000)))))) else nil
	else
		return nil
	end
end

local Flag = true
local Flag1 = true

if not (ReactSchedulingTracker > 0) then
	Flag1 = false
	Flag = false
end
local RandomValue = math.random(0, 10000)
local ApplicationIdResult: number = applicationId()

if ApplicationIdResult ~= nil then
	RandomValue = (ApplicationIdResult + 1409) % 10000
end
if not (ReactSchedulingTracker > RandomValue) then
	Flag1 = false
	Flag = false
end
local TelemetryService = game:GetService("TelemetryService")
local MutedErrorFunction = require(CorePackages.Workspace.Packages.Loggers).mutedError
local ReactRobloxModule = require(CorePackages.Packages.ReactRoblox)
local _ = require(CorePackages.Packages.ReactReconciler)
local KllSketch = require(CorePackages.Workspace.Packages.InExperiencePerformance).KllSketch
local Parts = string.split(ReactSchedulingPercentiles)
local SchedulingProfiler = ReactRobloxModule.schedulingProfiler
local ProfilerEventTypes = SchedulingProfiler.profilerEventTypes

local function getCurrentTimeMs(): number --[[ Line: 96 | Recovered 16 calls inlined by the compiler ]]
	return os.clock() * 1000
end

local DeviceMemoryTier = require(game:GetService("CorePackages").Workspace.Packages.Devices).DeviceTier.GetDeviceMemoryTier()
local Module = {}
Module.__index = Module

function Module.new(FrameReporter, RootReporter)
	-- upvalues: ReactSchedulingTrackerLayoutEffects (copy), ProfilerEventTypes (copy), MutedErrorFunction (copy), Module (copy), getCurrentTimeMs (copy)
	return (setmetatable({
		currentState = "Idle",
		timerStartMs = 0,
		rootUpdateInProgress = false,
		renderLevel = 0,
		frameReporter = FrameReporter,
		rootReporter = RootReporter,
		layoutTimerStartMs = if ReactSchedulingTrackerLayoutEffects then 0 else nil,
		rootUpdateTime = {
			tag = "RootUpdateTime",
			RenderMs = 0,
			CommitMs = 0,
			StartTimeMs = 0,
			LayoutEffectsMs = if ReactSchedulingTrackerLayoutEffects then 0 else nil
		},
		rootPassiveEffectsTime = { tag = "RootPassiveEffectsTime", PassiveEffectsMs = 0 },
		states = {
			Idle = function(p1, CommitStart): string?
				-- upvalues: ProfilerEventTypes (upval), ReactSchedulingTrackerLayoutEffects (upval), getCurrentTimeMs (upval)
				if CommitStart == ProfilerEventTypes.RenderStart then
					p1.timerStartMs = getCurrentTimeMs()
					
					if not p1.rootUpdateInProgress then
						p1.rootUpdateInProgress = true
						p1.rootUpdateTime = {
							tag = "RootUpdateTime",
							RenderMs = 0,
							CommitMs = 0,
							LayoutEffectsMs = if ReactSchedulingTrackerLayoutEffects then 0 else nil,
							StartTimeMs = getCurrentTimeMs()
						}
					end
					return "Render"
				elseif CommitStart == ProfilerEventTypes.PassiveEffectsStart then
					p1.timerStartMs = getCurrentTimeMs()
					p1.rootPassiveEffectsTime = { tag = "RootPassiveEffectsTime", PassiveEffectsMs = 0 }
					
					return "PassiveEffects"
				elseif CommitStart == ProfilerEventTypes.CommitStart then
					p1.timerStartMs = getCurrentTimeMs()
					
					return "Commit"
				else
					return nil
				end
			end,
			Render = function(p1, RenderStop): string
				-- upvalues: ProfilerEventTypes (upval), MutedErrorFunction (upval), getCurrentTimeMs (upval)
				if RenderStop == ProfilerEventTypes.RenderYield or RenderStop == ProfilerEventTypes.RenderStop then
					local CurrentTimeMsDelta = getCurrentTimeMs() - p1.timerStartMs
					local RootUpdateTime = p1.rootUpdateTime
					RootUpdateTime.RenderMs += CurrentTimeMsDelta
					p1.frameReporter(CurrentTimeMsDelta)
					
					return "Idle"
				else
					MutedErrorFunction("Invalid event in Render: " .. RenderStop)
					
					return "Idle"
				end
			end,
			Commit = function(p1, CommitStop, p2): string?
				-- upvalues: ProfilerEventTypes (upval), ReactSchedulingTrackerLayoutEffects (upval), MutedErrorFunction (upval), getCurrentTimeMs (upval)
				if CommitStop == ProfilerEventTypes.CommitStop then
					if p1.renderLevel > 0 then
						if ReactSchedulingTrackerLayoutEffects and p1.renderLevel == 1 then
							local RootUpdateTime = p1.rootUpdateTime
							RootUpdateTime.LayoutEffectsMs += getCurrentTimeMs() - p1.layoutTimerStartMs
						end
						p1.renderLevel -= 1
						
						return nil
					else
						local CurrentTimeMsDelta = getCurrentTimeMs() - p1.timerStartMs
						local RootUpdateTime = p1.rootUpdateTime
						RootUpdateTime.CommitMs += CurrentTimeMsDelta
						p1.frameReporter(CurrentTimeMsDelta)
						p1.rootReporter(p1.rootUpdateTime, p2)
						p1.rootUpdateInProgress = false
						
						return "Idle"
					end
				elseif CommitStop == ProfilerEventTypes.RenderStart then
					p1.renderLevel += 1
					
					if ReactSchedulingTrackerLayoutEffects and p1.renderLevel == 1 then
						p1.layoutTimerStartMs = getCurrentTimeMs()
					end
					return nil
				elseif ReactSchedulingTrackerLayoutEffects and (CommitStop == ProfilerEventTypes.LayoutEffectsStart or CommitStop == ProfilerEventTypes.PassiveEffectsStart) then
					if p1.renderLevel == 0 then
						p1.layoutTimerStartMs = getCurrentTimeMs()
					end
					return nil
				elseif ReactSchedulingTrackerLayoutEffects and (CommitStop == ProfilerEventTypes.LayoutEffectsStop or CommitStop == ProfilerEventTypes.PassiveEffectsStop) then
					if p1.renderLevel == 0 then
						local RootUpdateTime = p1.rootUpdateTime
						RootUpdateTime.LayoutEffectsMs += getCurrentTimeMs() - p1.layoutTimerStartMs
					end
					return nil
				elseif CommitStop == ProfilerEventTypes.RenderYield then
					MutedErrorFunction("Invalid event in Commit: " .. CommitStop)
					
					return "Idle"
				else
					return nil
				end
			end,
			PassiveEffects = function(p1, PassiveEffectsStop, p2): string
				-- upvalues: ProfilerEventTypes (upval), MutedErrorFunction (upval), getCurrentTimeMs (upval)
				if PassiveEffectsStop == ProfilerEventTypes.PassiveEffectsStop then
					local CurrentTimeMsDelta = getCurrentTimeMs() - p1.timerStartMs
					local RootPassiveEffectsTime = p1.rootPassiveEffectsTime
					RootPassiveEffectsTime.PassiveEffectsMs += CurrentTimeMsDelta
					p1.frameReporter(CurrentTimeMsDelta)
					p1.rootReporter(p1.rootPassiveEffectsTime, p2)
					
					return "Idle"
				else
					MutedErrorFunction("Invalid event in PassiveEffects: " .. PassiveEffectsStop)
					
					return "Idle"
				end
			end
		}
	}, Module))
end

function Module:transition(p1, p2)
	local CurrentState = self.states[self.currentState](self, p1, p2)
	
	if CurrentState then
		self.currentState = CurrentState
	end
end

local List = if TelemetryServiceMemoryCPUInfoEnabledEngineFeature then {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddMemoryInfo,
	Enum.TelemetryStandardizedField.AddCpuInfo
} else {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}

if TelemetryServicePlaySessionInfoEnabledEngineFeature then
	table.insert(List, Enum.TelemetryStandardizedField.AddPlaySessionId)
end
local Data = {
	eventName = "ReactSessionSummary",
	description = "Summary of React performance over a game session",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ReactSessionSummaryEventThrottleHunderedthsPercent", 0),
	lastUpdated = { 2025, 7, 10 }
}
local Data1 = if DebugReactSchedulingEnableErrorEvents then {
	eventName = "ReactSessionErrorEvent",
	description = "Summary of React performance over a game session",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("DebugReactSessionErrorEventThrottleHunderedthsPercent", 0),
	lastUpdated = { 2025, 8, 7 }
} else nil
local Data2 = {
	eventName = "ReactPeriodSummary",
	description = "Summary of React performance over a period",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ReactPeriodSummaryEventThrottleHunderedthsPercent", 0),
	lastUpdated = { 2025, 2, 18 }
}
local Config = {
	eventName = "ReactPeriod",
	description = "Stats for React performance over a period",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 18 }
}
local Config1 = {
	eventName = "ReactFrameCounter",
	description = "Frame counts for React performance over a period",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2025, 2, 18 }
}
local Data3 = {
	eventName = "ReactRootSummary",
	description = "Summary of React performance for a root",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "EventIngest" },
	lastUpdated = { 2025, 2, 18 },
	throttlingPercentage = game:DefineFastInt("ReactRootSummaryEventThrottleHunderedthsPercent2", 0)
}
local Config2 = {
	eventName = "ReactRootTaskCount",
	description = "Task counts for React performance for a root over a period",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2025, 2, 18 }
}
local Config3 = {
	eventName = "ReactRootUpdate",
	description = "Task stats for individual React root updates, all in milliseconds",
	links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 2, 18 }
}
local Module1 = {}
Module1.__index = Module1

function Module1.new(Context)
	-- upvalues: KllSketch (copy), ReactSchedulingKllSketchMaxSize (copy), DebugReactSchedulingEnableErrorEvents (copy), Module1 (copy), Module (copy), Flag1 (ref)
	local T = {}
	local T1 = {}
	local T2 = {}
	local Sketches = { all = KllSketch.new(ReactSchedulingKllSketchMaxSize) }
	local Sketches1 = { all = KllSketch.new(ReactSchedulingKllSketchMaxSize) }
	local Sketches2 = { all = KllSketch.new(ReactSchedulingKllSketchMaxSize) }
	
	if DebugReactSchedulingEnableErrorEvents then
		T.all = {}
		T1.all = {}
		T2.all = {}
	end
	local Meta = setmetatable({
		started = false,
		periodStartMs = 0,
		reactFrameTimeMs = 0,
		frameMetrics = {
			totalFrameCount = 0,
			reactFrameCount = 0,
			totalReactTimeMs = 0,
			totalCorescriptTimeMs = 0,
			maxReactFrameTimeMs = 0,
			allFrameHistogram = { 0, 0, 0, 0 },
			reactFrameHistogram = { 0, 0, 0, 0 },
			reactDropChangeHistogram = { 0, 0, 0, 0 }
		},
		rootsMetrics = {},
		sessionMetrics = {
			updateTime = {
				numRoots = 1,
				sketches = Sketches,
				allData = if DebugReactSchedulingEnableErrorEvents then T else {}
			},
			commitTime = {
				numRoots = 1,
				sketches = Sketches1,
				allData = if DebugReactSchedulingEnableErrorEvents then T1 else {}
			},
			timeToUpdate = {
				numRoots = 1,
				sketches = Sketches2,
				allData = if DebugReactSchedulingEnableErrorEvents then T2 else {}
			},
			timePerFrame = {
				sketch = KllSketch.new(ReactSchedulingKllSketchMaxSize),
				allData = {}
			},
			timePerReactFrame = {
				sketch = KllSketch.new(ReactSchedulingKllSketchMaxSize),
				allData = {}
			}
		},
		context = Context
	}, Module1)
	Meta.schedulerStateMachine = Module.new(function(p1)
		-- upvalues: Meta (copy)
		Meta:addToFrame(p1)
	end, function(p1, p2)
		-- upvalues: Meta (copy), Flag1 (upval)
		Meta:trackSessionSketches(p1, p2)
		
		if Flag1 then
			Meta:reportRoot(p1, p2)
		end
	end)
	
	return Meta
end

function Module1:start()
	-- upvalues: SchedulingProfiler (copy), RunService (copy), ReactSchedulingTrackerPeriodMs (copy), Flag (ref), getCurrentTimeMs (copy)
	self.started = true
	self:resetState()
	SchedulingProfiler.registerProfilerEventCallback(function(p1, p2)
		-- upvalues: self (copy)
		self.schedulerStateMachine:transition(p1, p2)
	end)
	RunService.Heartbeat:Connect(function(DeltaTime: number)
		-- upvalues: self (copy), ReactSchedulingTrackerPeriodMs (upval), Flag (upval), getCurrentTimeMs (upval)
		self:processFrame(DeltaTime * 1000)
		self.reactFrameTimeMs = 0
		
		if ReactSchedulingTrackerPeriodMs < getCurrentTimeMs() - self.periodStartMs then
			if Flag then
				self:reportPeriod()
			end
			self:resetState()
		end
	end)
end

function Module1:resetState()
	-- upvalues: getCurrentTimeMs (copy)
	self.periodStartMs = getCurrentTimeMs()
	self.frameMetrics = {
		totalFrameCount = 0,
		reactFrameCount = 0,
		totalReactTimeMs = 0,
		totalCorescriptTimeMs = 0,
		maxReactFrameTimeMs = 0,
		allFrameHistogram = { 0, 0, 0, 0 },
		reactFrameHistogram = { 0, 0, 0, 0 },
		reactDropChangeHistogram = { 0, 0, 0, 0 }
	}
	self.rootsMetrics = {}
end

function Module1:getRootName(p1)
	local Name = "Unknown"
	
	if p1 then
		if p1.containerInfo.Name ~= "Folder" then
			Name = p1.containerInfo.Name
			
			return Name
		end
		if p1.current and p1.current.child and p1.current.child.memoizedProps then
			for i, _ in p1.current.child.memoizedProps do
				if typeof(i) == "string" then
					Name = i
					
					return Name
				end
			end
		end
	end
	return Name
end

function Module1:addToFrame(p2)
	self.reactFrameTimeMs += p2
end

function Module1:trackSessionSketches(RootUpdateTime, p2)
	-- upvalues: DebugReactSchedulingEnableErrorEvents (copy), KllSketch (copy), ReactSchedulingKllSketchMaxSize (copy), getCurrentTimeMs (copy)
	if not self.sessionMetrics then return end
	local RootName = self:getRootName(p2)
	
	if RootUpdateTime.tag == "RootUpdateTime" then
		local CurrentTimeMsDelta = getCurrentTimeMs() - RootUpdateTime.StartTimeMs
		
		if DebugReactSchedulingEnableErrorEvents then
			table.insert(self.sessionMetrics.updateTime.allData.all, RootUpdateTime.RenderMs + RootUpdateTime.CommitMs)
			table.insert(self.sessionMetrics.commitTime.allData.all, RootUpdateTime.CommitMs)
			table.insert(self.sessionMetrics.timeToUpdate.allData.all, CurrentTimeMsDelta)
		end
		self.sessionMetrics.updateTime.sketches.all:insert(RootUpdateTime.RenderMs + RootUpdateTime.CommitMs)
		self.sessionMetrics.commitTime.sketches.all:insert(RootUpdateTime.CommitMs)
		self.sessionMetrics.timeToUpdate.sketches.all:insert(CurrentTimeMsDelta)
		
		if not self.sessionMetrics.updateTime.sketches[RootName] then
			self.sessionMetrics.updateTime.sketches[RootName] = KllSketch.new(ReactSchedulingKllSketchMaxSize)
			
			if DebugReactSchedulingEnableErrorEvents then
				self.sessionMetrics.updateTime.allData[RootName] = {}
			end
			local UpdateTime = self.sessionMetrics.updateTime
			UpdateTime.numRoots += 1
		end
		self.sessionMetrics.updateTime.sketches[RootName]:insert(RootUpdateTime.RenderMs + RootUpdateTime.CommitMs)
		
		if DebugReactSchedulingEnableErrorEvents then
			table.insert(self.sessionMetrics.updateTime.allData[RootName], RootUpdateTime.RenderMs + RootUpdateTime.CommitMs)
		end
		if not self.sessionMetrics.commitTime.sketches[RootName] then
			self.sessionMetrics.commitTime.sketches[RootName] = KllSketch.new(ReactSchedulingKllSketchMaxSize)
			
			if DebugReactSchedulingEnableErrorEvents then
				self.sessionMetrics.commitTime.allData[RootName] = {}
			end
			local CommitTime = self.sessionMetrics.commitTime
			CommitTime.numRoots += 1
		end
		self.sessionMetrics.commitTime.sketches[RootName]:insert(RootUpdateTime.CommitMs)
		
		if DebugReactSchedulingEnableErrorEvents then
			table.insert(self.sessionMetrics.commitTime.allData[RootName], RootUpdateTime.CommitMs)
		end
		if not self.sessionMetrics.timeToUpdate.sketches[RootName] then
			self.sessionMetrics.timeToUpdate.sketches[RootName] = KllSketch.new(ReactSchedulingKllSketchMaxSize)
			
			if DebugReactSchedulingEnableErrorEvents then
				self.sessionMetrics.timeToUpdate.allData[RootName] = {}
			end
			local TimeToUpdate = self.sessionMetrics.timeToUpdate
			TimeToUpdate.numRoots += 1
		end
		self.sessionMetrics.timeToUpdate.sketches[RootName]:insert(CurrentTimeMsDelta)
		
		if DebugReactSchedulingEnableErrorEvents then
			table.insert(self.sessionMetrics.timeToUpdate.allData[RootName], CurrentTimeMsDelta)
		end
	end
end

function Module1:reportRoot(RootUpdateTime, p2)
	-- upvalues: ReactSchedulingTrackerLayoutEffects (copy), ReactSchedulingTrackerDataModelUpdate (copy), TelemetryService (copy), Config3 (copy), DeviceMemoryTier (copy), getCurrentTimeMs (copy)
	local RootName = self:getRootName(p2)
	
	if not self.rootsMetrics[RootName] then
		self.rootsMetrics[RootName] = {
			update_count = 0,
			render_total_time_ms = 0,
			commit_total_time_ms = 0,
			max_render_time_ms = 0,
			max_commit_time_ms = 0,
			max_update_time_ms = 0,
			passive_effects_count = 0,
			passive_effects_total_time_ms = 0,
			max_passive_effects_time_ms = 0,
			total_time_to_update_ms = 0,
			max_time_to_update_ms = 0,
			layout_effects_count = if ReactSchedulingTrackerLayoutEffects then 0 else nil,
			layout_effects_total_time_ms = if ReactSchedulingTrackerLayoutEffects then 0 else nil,
			data_model_update_total_time_ms = if ReactSchedulingTrackerLayoutEffects and ReactSchedulingTrackerDataModelUpdate then 0 else nil,
			max_layout_effects_time_ms = if ReactSchedulingTrackerLayoutEffects then 0 else nil,
			max_data_model_update_time_ms = if ReactSchedulingTrackerLayoutEffects and ReactSchedulingTrackerDataModelUpdate then 0 else nil
		}
	end
	local RootsMetric = self.rootsMetrics[RootName]
	
	if RootUpdateTime.tag == "RootPassiveEffectsTime" then
		TelemetryService:LogStat(Config3, {
			customFields = {
				updateType = "PassiveEffects",
				rootName = RootName,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, RootUpdateTime.PassiveEffectsMs)
		RootsMetric.passive_effects_count += 1
		RootsMetric.passive_effects_total_time_ms += RootUpdateTime.PassiveEffectsMs
		
		if RootsMetric.max_passive_effects_time_ms < RootUpdateTime.PassiveEffectsMs then
			RootsMetric.max_passive_effects_time_ms = RootUpdateTime.PassiveEffectsMs
		end
	elseif RootUpdateTime.tag == "RootUpdateTime" then
		local CurrentTimeMsDelta = getCurrentTimeMs() - RootUpdateTime.StartTimeMs
		TelemetryService:LogStat(Config3, {
			customFields = {
				updateType = "TimeToComplete",
				rootName = RootName,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, CurrentTimeMsDelta)
		RootsMetric.total_time_to_update_ms += CurrentTimeMsDelta
		
		if RootsMetric.max_time_to_update_ms < CurrentTimeMsDelta then
			RootsMetric.max_time_to_update_ms = CurrentTimeMsDelta
		end
		TelemetryService:LogStat(Config3, {
			customFields = {
				updateType = "RenderAndCommit",
				rootName = RootName,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, RootUpdateTime.RenderMs + RootUpdateTime.CommitMs)
		TelemetryService:LogStat(Config3, {
			customFields = {
				updateType = "Commit",
				rootName = RootName,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, RootUpdateTime.CommitMs)
		
		if ReactSchedulingTrackerLayoutEffects then
			if RootUpdateTime.LayoutEffectsMs > 0 then
				TelemetryService:LogStat(Config3, {
					customFields = {
						updateType = "LayoutEffects",
						rootName = RootName,
						deviceTier = DeviceMemoryTier,
						context = self.context
					}
				}, RootUpdateTime.LayoutEffectsMs)
			end
			if ReactSchedulingTrackerDataModelUpdate then
				TelemetryService:LogStat(Config3, {
					customFields = {
						updateType = "DataModelUpdate",
						rootName = RootName,
						deviceTier = DeviceMemoryTier,
						context = self.context
					}
				}, RootUpdateTime.CommitMs - RootUpdateTime.LayoutEffectsMs)
			end
		end
		RootsMetric.update_count += 1
		
		if RootsMetric.max_update_time_ms < RootUpdateTime.RenderMs + RootUpdateTime.CommitMs then
			RootsMetric.max_update_time_ms = RootUpdateTime.RenderMs + RootUpdateTime.CommitMs
		end
		RootsMetric.render_total_time_ms += RootUpdateTime.RenderMs
		RootsMetric.commit_total_time_ms += RootUpdateTime.CommitMs
		
		if RootsMetric.max_render_time_ms < RootUpdateTime.RenderMs then
			RootsMetric.max_render_time_ms = RootUpdateTime.RenderMs
		end
		if RootsMetric.max_commit_time_ms < RootUpdateTime.CommitMs then
			RootsMetric.max_commit_time_ms = RootUpdateTime.CommitMs
		end
		if ReactSchedulingTrackerLayoutEffects then
			if RootUpdateTime.LayoutEffectsMs > 0 then
				RootsMetric.layout_effects_count += 1
				RootsMetric.layout_effects_total_time_ms += RootUpdateTime.LayoutEffectsMs
				
				if RootsMetric.max_layout_effects_time_ms < RootUpdateTime.LayoutEffectsMs then
					RootsMetric.max_layout_effects_time_ms = RootUpdateTime.LayoutEffectsMs
				end
			end
			if ReactSchedulingTrackerDataModelUpdate then
				RootsMetric.data_model_update_total_time_ms += RootUpdateTime.CommitMs - RootUpdateTime.LayoutEffectsMs
				
				if RootsMetric.max_data_model_update_time_ms < RootUpdateTime.CommitMs - RootUpdateTime.LayoutEffectsMs then
					RootsMetric.max_data_model_update_time_ms = RootUpdateTime.CommitMs - RootUpdateTime.LayoutEffectsMs
				end
			end
		end
	end
end

function Module1:getFrameBucket(A: number): number
	return (math.min(4, math.floor(math.max(0, A - 2) / 16.666666666666668) + 1))
end

function Module1:processFrame(p2: number)
	-- upvalues: ScriptPlusExecutionTimeEnabledEngineFeature (copy), EnableCorescriptExecutionTime (copy), RunService (copy), DebugReactSchedulingEnableErrorEvents (copy)
	local FrameMetrics = self.frameMetrics
	local ReactFrameTimeMs: number = self.reactFrameTimeMs
	
	if ScriptPlusExecutionTimeEnabledEngineFeature and EnableCorescriptExecutionTime then
		local TotalScriptPlusExecutionTime: number = RunService:GetTotalScriptPlusExecutionTime()
		
		if TotalScriptPlusExecutionTime > 0 then
			FrameMetrics.totalCorescriptTimeMs += TotalScriptPlusExecutionTime
		end
	end
	FrameMetrics.totalFrameCount += 1
	local FrameBucket = self:getFrameBucket(p2)
	local AllFrameHistogram = FrameMetrics.allFrameHistogram
	AllFrameHistogram[FrameBucket] += 1
	self.sessionMetrics.timePerFrame.sketch:insert(ReactFrameTimeMs)
	
	if DebugReactSchedulingEnableErrorEvents then
		table.insert(self.sessionMetrics.timePerFrame.allData, ReactFrameTimeMs)
	end
	if ReactFrameTimeMs > 0 then
		FrameMetrics.totalReactTimeMs += ReactFrameTimeMs
		local ReactFrameHistogram = FrameMetrics.reactFrameHistogram
		ReactFrameHistogram[FrameBucket] += 1
		self.sessionMetrics.timePerReactFrame.sketch:insert(ReactFrameTimeMs)
		
		if DebugReactSchedulingEnableErrorEvents then
			table.insert(self.sessionMetrics.timePerReactFrame.allData, ReactFrameTimeMs)
		end
		FrameMetrics.reactFrameCount += 1
		
		if FrameMetrics.maxReactFrameTimeMs < ReactFrameTimeMs then
			FrameMetrics.maxReactFrameTimeMs = ReactFrameTimeMs
		end
		local ReactDropChangeHistogram = FrameMetrics.reactDropChangeHistogram
		local NewFrameBucket = FrameBucket - self:getFrameBucket(p2 - ReactFrameTimeMs) + 1
		ReactDropChangeHistogram[NewFrameBucket] += 1
	end
end

function Module1:reportPeriod()
	-- upvalues: TelemetryService (copy), Data2 (copy), List (ref), Config (copy), DeviceMemoryTier (copy), ScriptPlusExecutionTimeEnabledEngineFeature (copy), EnableCorescriptExecutionTime (copy), Config1 (copy), ReactSchedulingTrackerLayoutEffects (copy), ReactSchedulingTrackerDataModelUpdate (copy), Data3 (copy), Config2 (copy), getCurrentTimeMs (copy)
	local FrameMetrics = self.frameMetrics
	local CurrentTimeMsDelta = getCurrentTimeMs() - self.periodStartMs
	local CustomFields = {
		period_length_ms = CurrentTimeMsDelta,
		react_total_time_ms = FrameMetrics.totalReactTimeMs,
		react_total_time_pct = FrameMetrics.totalReactTimeMs / CurrentTimeMsDelta,
		react_frame_count = FrameMetrics.reactFrameCount,
		total_frame_count = FrameMetrics.totalFrameCount,
		corescript_total_time_ms = FrameMetrics.totalCorescriptTimeMs,
		corescript_total_time_pct = FrameMetrics.totalCorescriptTimeMs / CurrentTimeMsDelta,
		average_react_all_frame_ms = FrameMetrics.totalReactTimeMs / FrameMetrics.totalFrameCount,
		average_react_only_frame_ms = if FrameMetrics.reactFrameCount > 0 then FrameMetrics.totalReactTimeMs / FrameMetrics.reactFrameCount else 0,
		max_react_frame_ms = FrameMetrics.maxReactFrameTimeMs,
		all_frame_drop0 = FrameMetrics.allFrameHistogram[1],
		all_frame_drop1 = FrameMetrics.allFrameHistogram[2],
		all_frame_drop2 = FrameMetrics.allFrameHistogram[3],
		all_frame_drop3 = FrameMetrics.allFrameHistogram[4],
		react_frame_drop0 = FrameMetrics.reactFrameHistogram[1],
		react_frame_drop1 = FrameMetrics.reactFrameHistogram[2],
		react_frame_drop2 = FrameMetrics.reactFrameHistogram[3],
		react_frame_drop3 = FrameMetrics.reactFrameHistogram[4],
		react_drop_change0 = FrameMetrics.reactDropChangeHistogram[1],
		react_drop_change1 = FrameMetrics.reactDropChangeHistogram[2],
		react_drop_change2 = FrameMetrics.reactDropChangeHistogram[3],
		react_drop_change3 = FrameMetrics.reactDropChangeHistogram[4]
	}
	TelemetryService:LogEvent(Data2, { standardizedFields = List, customFields = CustomFields })
	TelemetryService:LogStat(Config, {
		customFields = {
			stat = "ReactTotalTimePct",
			context = self.context,
			deviceTier = DeviceMemoryTier
		}
	}, CustomFields.react_total_time_pct)
	
	if ScriptPlusExecutionTimeEnabledEngineFeature and EnableCorescriptExecutionTime then
		TelemetryService:LogStat(Config, {
			customFields = {
				stat = "TotalCorescriptTimePct",
				context = self.context,
				deviceTier = DeviceMemoryTier
			}
		}, CustomFields.corescript_total_time_pct)
	end
	TelemetryService:LogStat(Config, {
		customFields = {
			stat = "AverageReactAllFrameMs",
			context = self.context,
			deviceTier = DeviceMemoryTier
		}
	}, CustomFields.average_react_all_frame_ms)
	TelemetryService:LogStat(Config, {
		customFields = {
			stat = "AverageReactOnlyFrameMs",
			context = self.context,
			deviceTier = DeviceMemoryTier
		}
	}, CustomFields.average_react_only_frame_ms)
	TelemetryService:LogStat(Config, {
		customFields = {
			stat = "MaxReactFrameMs",
			context = self.context,
			deviceTier = DeviceMemoryTier
		}
	}, CustomFields.max_react_frame_ms)
	
	for i = 1, 4 do
		local IDelta = i - 1
		TelemetryService:LogCounter(Config1, {
			customFields = {
				category = "AllFrame",
				bucket = IDelta,
				context = self.context,
				deviceTier = DeviceMemoryTier
			}
		}, FrameMetrics.allFrameHistogram[i])
		TelemetryService:LogCounter(Config1, {
			customFields = {
				category = "ReactFrame",
				bucket = IDelta,
				context = self.context,
				deviceTier = DeviceMemoryTier
			}
		}, FrameMetrics.reactFrameHistogram[i])
		TelemetryService:LogCounter(Config1, {
			customFields = {
				category = "ReactDropChange",
				bucket = IDelta,
				context = self.context,
				deviceTier = DeviceMemoryTier
			}
		}, FrameMetrics.reactDropChangeHistogram[i])
	end
	for Root_name, RootsMetric in self.rootsMetrics do
		RootsMetric.root_name = Root_name
		RootsMetric.update_total_time_ms = RootsMetric.render_total_time_ms + RootsMetric.commit_total_time_ms
		RootsMetric.total_time_ms = RootsMetric.update_total_time_ms + RootsMetric.passive_effects_total_time_ms
		RootsMetric.avg_render_time_ms = RootsMetric.render_total_time_ms / RootsMetric.update_count
		RootsMetric.context = self.context
		RootsMetric.total_time_pct = (RootsMetric.update_total_time_ms + RootsMetric.passive_effects_total_time_ms) / CustomFields.react_total_time_ms
		RootsMetric.avg_update_time_ms = RootsMetric.update_total_time_ms / RootsMetric.update_count
		RootsMetric.avg_commit_time_ms = RootsMetric.commit_total_time_ms / RootsMetric.update_count
		
		if ReactSchedulingTrackerLayoutEffects then
			RootsMetric.avg_layout_effects_time_ms = RootsMetric.layout_effects_total_time_ms / RootsMetric.layout_effects_count
			
			if ReactSchedulingTrackerDataModelUpdate then
				RootsMetric.avg_data_model_update_time_ms = RootsMetric.data_model_update_total_time_ms / RootsMetric.update_count
			end
		end
		RootsMetric.avg_passive_effects_time_ms = RootsMetric.passive_effects_total_time_ms / RootsMetric.passive_effects_count
		RootsMetric.avg_time_to_update_ms = RootsMetric.total_time_to_update_ms / RootsMetric.update_count
		TelemetryService:LogEvent(Data3, { standardizedFields = List, customFields = RootsMetric })
		TelemetryService:LogCounter(Config2, {
			customFields = {
				task = "RenderAndCommit",
				rootName = RootsMetric.root_name,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, RootsMetric.update_count)
		
		if ReactSchedulingTrackerLayoutEffects then
			TelemetryService:LogCounter(Config2, {
				customFields = {
					task = "LayoutEffects",
					rootName = RootsMetric.root_name,
					deviceTier = DeviceMemoryTier,
					context = self.context
				}
			}, RootsMetric.layout_effects_count)
		end
		TelemetryService:LogCounter(Config2, {
			customFields = {
				task = "PassiveEffects",
				rootName = RootsMetric.root_name,
				deviceTier = DeviceMemoryTier,
				context = self.context
			}
		}, RootsMetric.passive_effects_count)
	end
end

function generatePercentilesFromSingleSketch(p2): string
	-- upvalues: Parts (copy)
	local Text = "{"
	
	for i, Part in Parts do
		Text = (Text .. "\"p" .. Part .. "\":") .. p2:getPercentile(tonumber(Part) or 0)
		
		if i < #Parts then
			Text ..= ","
		end
	end
	return Text .. "}"
end

function generatePercentilesFromSketches(List, p3): string
	-- upvalues: Parts (copy)
	local Str = "{"
	
	for i, Part in Parts do
		local Text = Str .. "\"p" .. Part .. "\":{"
		local Number: number = tonumber(Part) or 0
		local Count = 0
		
		for i1, Value in List do
			Count += 1
			Text ..= "\"" .. i1 .. "\":" .. Value:getPercentile(Number)
			
			if Count < p3 then
				Text ..= ","
			end
		end
		Str = Text .. (if i < #Parts then "}," else "}")
	end
	return Str .. "}"
end

function Module1:reportPercentError(List1, p4, Metric, RootName)
	-- upvalues: Parts (copy), TelemetryService (copy), Data1 (ref), List (ref)
	table.sort(List1)
	local CountList1 = #List1
	
	if CountList1 < 1 then return end
	for _, Part in Parts do
		local Item = List1[math.ceil((tonumber(Part) or 0) / 100 * CountList1)]
		local Percentile = if p4.sketches then p4.sketches[RootName]:getPercentile(Part) else p4.sketch:getPercentile(Part)
		local ApproxError = 0
		
		if Item ~= 0 or Percentile == 0 then
			if Item ~= 0 then
				ApproxError = (Percentile - Item) * 100 / Item
			end
			TelemetryService:LogEvent(Data1, {
				standardizedFields = List,
				customFields = {
					rootName = RootName,
					percentile = Part,
					metric = Metric,
					numDatapoints = CountList1,
					context = self.context,
					approxError = ApproxError
				}
			})
		end
	end
end

function Module1:reportSession()
	-- upvalues: DebugReactSchedulingEnableErrorEvents (copy), TelemetryService (copy), Data (copy), List (ref)
	if not self.started then return end
	local ReactInfo = {
		reactUpdateTime = generatePercentilesFromSketches(self.sessionMetrics.updateTime.sketches, self.sessionMetrics.updateTime.numRoots),
		reactCommitTime = generatePercentilesFromSketches(self.sessionMetrics.commitTime.sketches, self.sessionMetrics.commitTime.numRoots),
		reactTimeToUpdate = generatePercentilesFromSketches(self.sessionMetrics.timeToUpdate.sketches, self.sessionMetrics.timeToUpdate.numRoots),
		timePerFrame = generatePercentilesFromSingleSketch(self.sessionMetrics.timePerFrame.sketch),
		timePerReactFrame = generatePercentilesFromSingleSketch(self.sessionMetrics.timePerReactFrame.sketch)
	}
	
	if DebugReactSchedulingEnableErrorEvents then
		for Metric, SessionMetric in self.sessionMetrics do
			if not SessionMetric.sketches then
				self:reportPercentError(SessionMetric.allData, SessionMetric, Metric, "all")
				continue
			end
			for i, Value in SessionMetric.allData do
				self:reportPercentError(Value, SessionMetric, Metric, i)
			end
		end
	end
	TelemetryService:LogEvent(Data, { standardizedFields = List, customFields = ReactInfo })
end

return (Module1.new(FStringReactSchedulingContext))