local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = DefaultHostFlagsModule()
Tbl.FIntTimeToInteractiveTrackerSampleRate = 1000
Tbl.FIntTTIPointsEventSampleRate = 1000
local Tbl1 = {}
Jest.mock(TimeToInteractiveTracker.Utilities.frameSignal, function()
	-- upvalues: Tbl1 (copy)
	return {
		once = function(Callback)
			-- upvalues: Tbl1 (upval)
			local config = { isConnected = true, callback = Callback }
			table.insert(Tbl1, config)
			
			return {
				Disconnect = function()
					-- upvalues: config (copy)
					config.isConnected = false
				end
			}
		end
	}
end)
local GetTimeToInteractiveStoreModule = require(TimeToInteractiveTracker.getTimeToInteractiveStore)
local StampHostNavigationCommitModule = require(TimeToInteractiveTracker.stampHostNavigationCommit)
local MilestoneNamesModule = require(TimeToInteractiveTracker.Milestones.MilestoneNames)
local TimeToInteractiveTrackerTelemetryModule = require(TimeToInteractiveTracker.Generated.TimeToInteractiveTrackerTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil

local function _()
	-- upvalues: v1 (ref), Callback (copy), Tbl (copy)
	v1 = Callback({ flags = Tbl })
	
	return v1
end

local function fireFrame()
	-- upvalues: Tbl1 (copy)
	for _, value in table.clone(Tbl1) do
		if value.isConnected then
			value.isConnected = false
			value.callback()
		end
	end
end

local function statsLogged()
	-- upvalues: v1 (ref)
	local t = {}
	
	for _, value in v1.recorded.telemetry do
		if value.method == "LogStat" and not string.find(value.config.eventName, "MB$") then
			t[value.config.eventName] = value.value
		end
	end
	return t
end

local _ = function(): number
	-- upvalues: statsLogged (copy)
	local Count = 0
	
	for _ in statsLogged() do
		Count += 1
	end
	return Count
end

local _ = function(EventName)
	-- upvalues: v1 (ref)
	for _, value in v1.recorded.telemetry do
		if value.method == "LogEvent" and value.config.eventName == EventName then
			return value
		end
	end
	return nil
end

local _ = function(p1)
	return (assert(p1.data, "telemetry call has data"))
end

local _ = function(p1)
	return (assert(assert(p1.data, "telemetry call has data").customFields, "telemetry data has customFields"))
end

local function discards()
	-- upvalues: v1 (ref), TimeToInteractiveTrackerTelemetryModule (copy), ExpectFunction (copy)
	local List = {}
	
	for _, value in v1.recorded.telemetry do
		if value.method == "LogCounter" and value.config.eventName == TimeToInteractiveTrackerTelemetryModule.eventNames.LuaAppNavTTIDiscarded then
			ExpectFunction(value.value).toBe(1)
			local TelemetryDataHasCustomFields = assert(assert(value.data, "telemetry call has data").customFields, "telemetry data has customFields")
			ExpectFunction(value.data).toEqual({ customFields = TelemetryDataHasCustomFields })
			table.insert(List, {
				metricName = TelemetryDataHasCustomFields.metricName,
				reason = TelemetryDataHasCustomFields.reason
			})
		end
	end
	return List
end

BeforeEachFunction(function()
	-- upvalues: Tbl1 (copy), Tbl (copy)
	table.clear(Tbl1)
	Tbl.FIntTimeToInteractiveTrackerSampleRate = 1000
	Tbl.FIntTTIPointsEventSampleRate = 1000
end)
DescribeFunction("trackEnd", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), MilestoneNamesModule (copy), statsLogged (copy), ExpectFunction (copy), TimeToInteractiveTrackerTelemetryModule (copy)
	ItFunction("sends the stat, its milestone stats, the EventStream payload and the Points event", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), statsLogged (upval), ExpectFunction (upval), TimeToInteractiveTrackerTelemetryModule (upval)
		v1 = Callback({ flags = Tbl })
		local v2 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Home", true)
		TimeToInteractiveStoreModule.updateMetadata("Home", { page = "Home", category = "Feed" })
		v2.advance(0.25)
		TimeToInteractiveStoreModule.trackMilestone("Home", MilestoneNamesModule.SurfaceMounted)
		v2.advance(0.25)
		TimeToInteractiveStoreModule.trackEnd("Home")
		local StatsLoggedResult = statsLogged()
		ExpectFunction(StatsLoggedResult.Home).toBe(500)
		ExpectFunction(StatsLoggedResult.Home_SurfaceMounted).toBe(250)
		local FStringTTIMetricsTableName = Tbl.FStringTTIMetricsTableName
		local v3 = nil
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogEvent" and value.config.eventName == FStringTTIMetricsTableName then
				v3 = value
				break
			end
		end
		ExpectFunction(v3).never.toBeNil()
		local TelemetryCallHasData = assert(v3.data, "telemetry call has data")
		local TelemetryDataHasCustomFields = assert(assert(v3.data, "telemetry call has data").customFields, "telemetry data has customFields")
		local MilestonesJson = TelemetryDataHasCustomFields.milestones_json
		ExpectFunction(TelemetryCallHasData.eventContext).toBe(Tbl.FStringTTIMetricsTableName)
		ExpectFunction(TelemetryCallHasData.standardizedFields).toEqual({ Enum.TelemetryStandardizedField.AddSessionInfo })
		ExpectFunction(TelemetryDataHasCustomFields.deltaMs).toBe(500)
		ExpectFunction(TelemetryDataHasCustomFields.metricName).toBe("Home")
		ExpectFunction(TelemetryDataHasCustomFields.coldStart).toBe(true)
		ExpectFunction(TelemetryDataHasCustomFields.page).toBe("Home")
		ExpectFunction(TelemetryDataHasCustomFields.category).toBe("Feed")
		ExpectFunction(string.find(MilestonesJson, "\"name\":\"SurfaceMounted\"", 1, true) ~= nil).toBe(true)
		ExpectFunction(string.find(MilestonesJson, "\"delta_ms\":250", 1, true) ~= nil).toBe(true)
		local UaPageLoadTime = TimeToInteractiveTrackerTelemetryModule.eventNames.ua_page_load_time
		local v4 = nil
		
		for _, value1 in v1.recorded.telemetry do
			if value1.method == "LogEvent" and value1.config.eventName == UaPageLoadTime then
				v4 = value1
				break
			end
		end
		local TelemetryDataHasCustomFields1 = assert(assert(v4.data, "telemetry call has data").customFields, "telemetry data has customFields")
		ExpectFunction(TelemetryDataHasCustomFields1.metricName).toBe("Home")
		ExpectFunction(TelemetryDataHasCustomFields1.ms_SurfaceMounted).toBe(250)
		ExpectFunction(TelemetryDataHasCustomFields1.milestones_json).toBeNil()
		local CountTelemetry = #v1.recorded.telemetry
		TimeToInteractiveStoreModule.trackEnd("Home")
		ExpectFunction(#v1.recorded.telemetry).toBe(CountTelemetry)
	end)
	ItFunction("reaches the host's analytics in lua-apps' order and data shape: the stats, then the EventIngest row, then Points", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), ExpectFunction (upval), TimeToInteractiveTrackerTelemetryModule (upval)
		v1 = Callback({ flags = Tbl })
		local v5 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Home", true)
		TimeToInteractiveStoreModule.updateMetadata("Home", { page = "Home" })
		v5.advance(0.25)
		TimeToInteractiveStoreModule.trackMilestone("Home", MilestoneNamesModule.SurfaceMounted)
		TimeToInteractiveStoreModule.trackEnd("Home")
		
		local function dataKeys(p1)
			local List = {}
			local TelemetryCallHasData = assert(p1.data, "telemetry call has data")
			
			if TelemetryCallHasData.customFields ~= nil then
				table.insert(List, "customFields")
			end
			if TelemetryCallHasData.eventContext ~= nil then
				table.insert(List, "eventContext")
			end
			if TelemetryCallHasData.legacyOverrideTargetForEventIngest ~= nil then
				table.insert(List, "legacyOverrideTargetForEventIngest")
			end
			if TelemetryCallHasData.standardizedFields ~= nil then
				table.insert(List, "standardizedFields")
			end
			table.sort(List)
			
			return List
		end
		
		local List = {}
		local CustomFields = nil
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogStat" then
				CustomFields = CustomFields or assert(assert(value.data, "telemetry call has data").customFields, "telemetry data has customFields")
				ExpectFunction(value.data).toEqual({ customFields = CustomFields })
				ExpectFunction((typeof(value.value))).toBe("number")
				table.insert(List, "stat")
			elseif value.config.eventName == Tbl.FStringTTIMetricsTableName then
				ExpectFunction(assert(value.data, "telemetry call has data").eventContext).toBe(Tbl.FStringTTIMetricsTableName)
				ExpectFunction((dataKeys(value))).toEqual({ "customFields", "eventContext", "standardizedFields" })
				table.insert(List, "eventIngest")
			else
				ExpectFunction(value.method).toBe("LogEvent")
				ExpectFunction(value.config.eventName).toBe(TimeToInteractiveTrackerTelemetryModule.eventNames.ua_page_load_time)
				ExpectFunction((dataKeys(value))).toEqual({ "customFields" })
				table.insert(List, "points")
			end
		end
		ExpectFunction(CustomFields.page).toBe("Home")
		ExpectFunction(List[#List - 1]).toBe("eventIngest")
		ExpectFunction(List[#List]).toBe("points")
		
		for i = 1, #List - 2 do
			ExpectFunction(List[i]).toBe("stat")
		end
	end)
	ItFunction("sends the play session and universe of the end options on the metrics row", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), ExpectFunction (upval)
		v1 = Callback({ flags = Tbl })
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Joined")
		TimeToInteractiveStoreModule.trackEnd("Joined", { playSessionId = "session-1", universeId = 77 })
		TimeToInteractiveStoreModule.trackStart("Home")
		TimeToInteractiveStoreModule.trackEnd("Home")
		local FStringTTIMetricsTableName = Tbl.FStringTTIMetricsTableName
		local v6 = nil
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogEvent" and value.config.eventName == FStringTTIMetricsTableName then
				v6 = value
				break
			end
		end
		local TelemetryDataHasCustomFields = assert(assert(v6.data, "telemetry call has data").customFields, "telemetry data has customFields")
		ExpectFunction(TelemetryDataHasCustomFields.play_session_id).toBe("session-1")
		ExpectFunction(TelemetryDataHasCustomFields.universe_id).toBe(77)
		local List = {}
		
		for _, value1 in v1.recorded.telemetry do
			if value1.method == "LogEvent" and value1.config.eventName == Tbl.FStringTTIMetricsTableName then
				table.insert(List, (assert(assert(value1.data, "telemetry call has data").customFields, "telemetry data has customFields")))
			end
		end
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2].metricName).toBe("Home")
		ExpectFunction(List[2].play_session_id).toBeNil()
		ExpectFunction(List[2].universe_id).toBeNil()
	end)
	ItFunction("sends nothing at a sample rate of 0 (outside Studio)", function()
		-- upvalues: Tbl (upval), v1 (upval), Callback (upval), GetTimeToInteractiveStoreModule (upval), ExpectFunction (upval), statsLogged (upval)
		Tbl.FIntTimeToInteractiveTrackerSampleRate = 0
		v1 = Callback({ flags = Tbl })
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Home")
		TimeToInteractiveStoreModule.trackEnd("Home", { samplingRateOverride = 0 })
		ExpectFunction(statsLogged().Home == nil or game:GetService("RunService"):IsStudio()).toBe(true)
	end)
end)
DescribeFunction("autoDetectColdVsWarm", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), ExpectFunction (copy)
	ItFunction("marks the first start of a name cold and the next warm", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), ExpectFunction (upval)
		v1 = Callback({ flags = Tbl })
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Home", true)
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("Home").metadata.coldStart).toBe(true)
		TimeToInteractiveStoreModule.trackStart("Home", true)
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("Home").metadata.coldStart).toBe(false)
		TimeToInteractiveStoreModule.trackStart("Other")
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("Other").metadata.coldStart).toBeNil()
	end)
end)
DescribeFunction("trackEndAtNextFrame", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), ExpectFunction (copy), fireFrame (copy), statsLogged (copy), discards (copy)
	ItFunction("sends at the next frame, measured to that frame", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), ExpectFunction (upval), fireFrame (upval), statsLogged (upval)
		v1 = Callback({ flags = Tbl })
		local v7 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		v7.advance(0.25)
		TimeToInteractiveStoreModule.trackEndAtNextFrame("NavigateTo_Home")
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
		v7.advance(0.25)
		fireFrame()
		ExpectFunction(statsLogged().NavigateTo_Home).toBe(500)
	end)
	ItFunction("drops the send when the app hides before the frame, and counts it", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), fireFrame (upval), ExpectFunction (upval), statsLogged (upval), discards (upval)
		v1 = Callback({ flags = Tbl })
		local v7 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		TimeToInteractiveStoreModule.trackEndAtNextFrame("NavigateTo_Home")
		v7.emit("hide")
		fireFrame()
		local Count = 0
		
		for _ in statsLogged() do
			Count += 1
		end
		ExpectFunction(Count).toBe(0)
		ExpectFunction((discards())).toEqual({
			{ metricName = "NavigateTo_Home", reason = "backgrounded" }
		})
	end)
	ItFunction("drops the send when the frame is later than the max wait, and counts it", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), fireFrame (upval), ExpectFunction (upval), statsLogged (upval), discards (upval)
		v1 = Callback({ flags = Tbl })
		local v8 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		TimeToInteractiveStoreModule.trackEndAtNextFrame("NavigateTo_Home")
		v8.advance(3)
		fireFrame()
		local Count = 0
		
		for _ in statsLogged() do
			Count += 1
		end
		ExpectFunction(Count).toBe(0)
		ExpectFunction((discards())).toEqual({ { metricName = "NavigateTo_Home", reason = "lateFrame" } })
	end)
end)
DescribeFunction("the events", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), MilestoneNamesModule (copy), fireFrame (copy), statsLogged (copy), ExpectFunction (copy), TimeToInteractiveTrackerTelemetryModule (copy)
	ItFunction("send what an event had when it ended, whatever a start or milestone changes before the frame", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), fireFrame (upval), statsLogged (upval), ExpectFunction (upval), TimeToInteractiveTrackerTelemetryModule (upval)
		v1 = Callback({ flags = Tbl })
		local v8 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		TimeToInteractiveStoreModule.updateMetadata("NavigateTo_Home", { page = "Home" })
		v8.advance(0.25)
		TimeToInteractiveStoreModule.trackMilestone("NavigateTo_Home", MilestoneNamesModule.SurfaceMounted)
		TimeToInteractiveStoreModule.trackEndAtNextFrame("NavigateTo_Home", { shouldCleanupAfterSend = false })
		TimeToInteractiveStoreModule.trackMilestone("NavigateTo_Home", MilestoneNamesModule.RenderStarted)
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		TimeToInteractiveStoreModule.updateMetadata("NavigateTo_Home", { page = "Games" })
		v8.advance(0.25)
		fireFrame()
		local StatsLoggedResult = statsLogged()
		ExpectFunction(StatsLoggedResult.NavigateTo_Home).toBe(500)
		ExpectFunction(StatsLoggedResult.NavigateTo_Home_SurfaceMounted).toBe(250)
		ExpectFunction(StatsLoggedResult.NavigateTo_Home_RenderStarted).toBeNil()
		local UaPageLoadTime = TimeToInteractiveTrackerTelemetryModule.eventNames.ua_page_load_time
		local v9 = nil
		
		for _, value in v1.recorded.telemetry do
			if value.method == "LogEvent" and value.config.eventName == UaPageLoadTime then
				v9 = value
				break
			end
		end
		local TelemetryDataHasCustomFields = assert(assert(v9.data, "telemetry call has data").customFields, "telemetry data has customFields")
		ExpectFunction(TelemetryDataHasCustomFields.page).toBe("Home")
		ExpectFunction(TelemetryDataHasCustomFields.ms_RenderStarted).toBeNil()
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Home").endTime).toBeNil()
	end)
	ItFunction("are changed in place: milestones append to the same record", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), ExpectFunction (upval)
		v1 = Callback({ flags = Tbl })
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Home")
		local HomeEvent = TimeToInteractiveStoreModule.getEvent("Home")
		
		for _ = 1, 1000 do
			TimeToInteractiveStoreModule.trackMilestone("Home", MilestoneNamesModule.SurfaceMounted)
		end
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("Home")).toBe(HomeEvent)
		ExpectFunction(#HomeEvent.milestones).toBe(1000)
	end)
end)
DescribeFunction("discardOlderNavigationStarts", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), MilestoneNamesModule (copy), ExpectFunction (copy), discards (copy)
	ItFunction("discards older NavigateTo_ starts and counts the ones that committed", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), ExpectFunction (upval), discards (upval)
		v1 = Callback({ flags = Tbl })
		local v10 = v1
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
		TimeToInteractiveStoreModule.trackMilestone("NavigateTo_Home", MilestoneNamesModule.NavigationCommitted)
		v10.advance(0.25)
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Games")
		v10.advance(0.25)
		TimeToInteractiveStoreModule.trackStart("Other")
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Profile")
		TimeToInteractiveStoreModule.discardOlderNavigationStarts("NavigateTo_Profile")
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Home")).toBeNil()
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Games")).toBeNil()
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Profile")).never.toBeNil()
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("Other")).never.toBeNil()
		ExpectFunction((discards())).toEqual({
			{ metricName = "NavigateTo_Home", reason = "superseded" }
		})
	end)
end)
DescribeFunction("hide and experience join", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), MilestoneNamesModule (copy), ExpectFunction (copy), discards (copy), statsLogged (copy)
	ItFunction("drops open events, counts committed navigations, and keeps later starts", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), MilestoneNamesModule (upval), ExpectFunction (upval), discards (upval), statsLogged (upval)
		for _, value in {
			{ signal = "hide", reason = "backgrounded" },
			{ signal = "experienceJoin", reason = "joinAttempt" }
		} do
			v1 = Callback({ flags = Tbl })
			local v10 = v1
			local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
			TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
			TimeToInteractiveStoreModule.trackMilestone("NavigateTo_Home", MilestoneNamesModule.NavigationCommitted)
			TimeToInteractiveStoreModule.trackStart("NavigateTo_Games")
			v10.emit(value.signal)
			ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Home")).toBeNil()
			ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Games")).toBeNil()
			ExpectFunction((discards())).toEqual({
				{ metricName = "NavigateTo_Home", reason = value.reason }
			})
			TimeToInteractiveStoreModule.trackStart("Later")
			TimeToInteractiveStoreModule.trackEnd("Later")
			ExpectFunction(statsLogged().Later).never.toBeNil()
		end
	end)
end)
DescribeFunction("stampNavigationCommit", function()
	-- upvalues: ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), GetTimeToInteractiveStoreModule (copy), StampHostNavigationCommitModule (copy), ExpectFunction (copy)
	ItFunction("stamps NavigationCommitted once on a started NavigateTo_ event, and nothing without one", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), GetTimeToInteractiveStoreModule (upval), StampHostNavigationCommitModule (upval), ExpectFunction (upval)
		v1 = Callback({ flags = Tbl })
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		StampHostNavigationCommitModule(nil, "Games")
		ExpectFunction(TimeToInteractiveStoreModule.getEvent("NavigateTo_Games")).toBeNil()
		TimeToInteractiveStoreModule.trackStart("NavigateTo_Games", true)
		StampHostNavigationCommitModule(nil, "Games")
		StampHostNavigationCommitModule(nil, "Games")
		local List = {}
		
		for _, milestone in TimeToInteractiveStoreModule.getEvent("NavigateTo_Games").milestones do
			table.insert(List, milestone.name)
		end
		ExpectFunction(List).toEqual({ "NavigationCommitted" })
	end)
end)
DescribeFunction("FFlagDebugTimeToInteractiveTracker", function()
	-- upvalues: GetTimeToInteractiveStoreModule (copy), ItFunction (copy), v1 (ref), Callback (copy), Tbl (copy), ExpectFunction (copy)
	local LogService = game:GetService("LogService")
	
	local function logged(Callback: () -> ())
		-- upvalues: LogService (copy)
		local List = {}
		local MessageOutConnection = LogService.MessageOut:Connect(function(Text: string)
			-- upvalues: List (copy)
			if string.find(Text, "[TimeToInteractiveTracker]", 1, true) then
				table.insert(List, Text)
			end
		end)
		Callback()
		task.wait()
		MessageOutConnection:Disconnect()
		
		return List
	end
	
	local function sendAndRecord()
		-- upvalues: GetTimeToInteractiveStoreModule (upval)
		local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
		TimeToInteractiveStoreModule.trackStart("Debug")
		TimeToInteractiveStoreModule.trackEnd("Debug")
		TimeToInteractiveStoreModule.recordWebViewMilestones("NeverStarted", { { name = "DataFetched", deltaMs = 5 } })
	end
	
	ItFunction("logs nothing with the flag off", function()
		-- upvalues: v1 (upval), Callback (upval), Tbl (upval), ExpectFunction (upval), logged (copy), sendAndRecord (copy)
		v1 = Callback({ flags = Tbl })
		local v10 = v1
		ExpectFunction((logged(sendAndRecord))).toEqual({})
		ExpectFunction(v10.recorded.logs).toEqual({})
	end)
	ItFunction("prints the sent stat and the missing-start warning with the flag on", function()
		-- upvalues: Tbl (upval), v1 (upval), Callback (upval), logged (copy), sendAndRecord (copy), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		Copy.FFlagDebugTimeToInteractiveTracker = true
		v1 = Callback({ flags = Copy })
		local LoggedResult = logged(sendAndRecord)
		ExpectFunction(#LoggedResult).toBe(1)
		ExpectFunction(LoggedResult[1]).toEqual(ExpectFunction.stringContaining("[TimeToInteractiveTracker][sendTTIStat] Debug"))
		ExpectFunction(v1.recorded.logs).toEqual({
			{
				level = "Warning",
				tag = "TimeToInteractiveTracker",
				message = "called before trackStart for eventName=NeverStarted",
				context = { eventName = "NeverStarted" }
			}
		})
	end)
end)