-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("SplitPane").Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local DisplayModule = require(Parent.Display)
local ResponsiveModule = require(Parent.Responsive)
local EndReason = {
	TooltipHiddenTimeout = 1,
	UserChanged = 2,
	HostUnmounted = 3,
	BreakpointLost = 4,
	DeepLink = 5
}
local Config = { Collapsed = 1, Open = 2 }
local Config1 = { Pointer = 1, Touch = 2, Gamepad = 3 }
local Map = {
	[1] = "delivered",
	[2] = "started",
	[3] = "step_shown",
	[4] = "step_advanced",
	[5] = "skipped",
	[6] = "completed",
	[7] = "abandoned",
	[8] = "interrupted",
	[9] = "restarted"
}
local Map1 = {
	[EndReason.TooltipHiddenTimeout] = "tooltip_hidden_timeout",
	[EndReason.UserChanged] = "user_changed",
	[EndReason.HostUnmounted] = "host_unmounted",
	[EndReason.BreakpointLost] = "breakpoint_lost",
	[EndReason.DeepLink] = "deep_link"
}
local Data = {
	eventName = "splitPaneTourEvent",
	description = "Split Pane educational tour lifecycle, from delivery through its ending.",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("SplitPaneTourEventTelemetryThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 10, 13 }
}
local Data1 = {
	eventName = "SplitPane_TourEvent",
	description = "Split Pane educational tour lifecycle events by type and end reason.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 13 }
}
local StandardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
local Data2 = nil

local function getInputMode(): number
	-- upvalues: ResponsiveModule (copy)
	local PreferredInputType = ResponsiveModule.GetInputModeStore(false).getPreferredInputType(false)
	
	return if PreferredInputType == ResponsiveModule.Input.Directional then 3 elseif PreferredInputType == ResponsiveModule.Input.Touch then 2 else 1
end

local function getPaneState(p1): number
	return if p1 then 1 else 2
end

local function getOrCreateRun() --[[ Line: 95 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Data2 (ref), HttpService (copy)
	if Data2 == nil then
		Data2 = {
			hasStarted = false,
			didTourOpenPane = false,
			id = HttpService:GenerateGUID(false)
		}
	end
	return Data2
end

local function log(Event_type, Tbl)
	-- upvalues: Data2 (ref), HttpService (copy), DisplayModule (copy), ResponsiveModule (copy), Config1 (copy), TelemetryService (copy), Data (copy), StandardizedFields (copy), Data1 (copy), Map (copy), Map1 (copy), getOrCreateRun (copy)
	local OrCreateRun = getOrCreateRun()
	local DisplayStore = DisplayModule.GetDisplayStore(false)
	local PlatformScale: number = DisplayStore.getPlatformScale(false)
	local Copy = table.clone(Tbl)
	Copy.tour_run_id = OrCreateRun.id
	Copy.event_type = Event_type
	local PreferredInputType = ResponsiveModule.GetInputModeStore(false).getPreferredInputType(false)
	Copy.input_mode = if PreferredInputType == ResponsiveModule.Input.Directional then Config1.Gamepad elseif PreferredInputType == ResponsiveModule.Input.Touch then Config1.Touch else Config1.Pointer
	Copy.start_pane_state = OrCreateRun.startPaneState
	Copy.viewport_width = math.round((DisplayStore.getDesignSpaceViewportWidth(false)))
	Copy.viewport_height = math.round(DisplayStore.getViewportSize(false).Y / (if PlatformScale and PlatformScale > 0 then PlatformScale else 1))
	TelemetryService:LogEvent(Data, {
		standardizedFields = StandardizedFields,
		customFields = Copy
	})
	TelemetryService:LogCounter(Data1, {
		customFields = {
			event_type = Map[Event_type],
			end_reason = if Tbl.end_reason == nil then "none" else Map1[Tbl.end_reason]
		}
	}, 1)
end

local function getStepDurationMs() --[[ Line: 128 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Data2 (ref)
	local StepShownAt = if Data2 == nil then nil else Data2.stepShownAt
	
	return if StepShownAt == nil then nil else math.round((os.clock() - StepShownAt) * 1000)
end

return {
	EndReason = EndReason,
	logDelivered = function(Total_steps)
		-- upvalues: Data2 (ref), log (copy)
		if Data2 == nil or not Data2.hasStarted then
			Data2 = nil
			log(1, { total_steps = Total_steps })
		end
	end,
	logStepShown = function(Step_index, Total_steps, p1)
		-- upvalues: Data2 (ref), HttpService (copy), Config (copy), log (copy), getOrCreateRun (copy)
		local OrCreateRun = getOrCreateRun()
		
		if Step_index == 1 and not OrCreateRun.hasStarted then
			OrCreateRun.hasStarted = true
			OrCreateRun.startPaneState = if p1 then Config.Collapsed else Config.Open
			log(2, { step_index = Step_index, total_steps = Total_steps })
		elseif Step_index == 1 and OrCreateRun.interruptedAtStep ~= nil then
			log(9, {
				step_index = Step_index,
				total_steps = Total_steps,
				interrupted_at_step = OrCreateRun.interruptedAtStep
			})
		end
		OrCreateRun.interruptedAtStep = nil
		OrCreateRun.stepShownAt = os.clock()
		log(3, { step_index = Step_index, total_steps = Total_steps })
	end,
	logStepAdvanced = function(Step_index, Total_steps, p1)
		-- upvalues: Data2 (ref), HttpService (copy), log (copy), getStepDurationMs (copy)
		if p1 then
			if Data2 == nil then
				Data2 = {
					hasStarted = false,
					didTourOpenPane = false,
					id = HttpService:GenerateGUID(false)
				}
			end
			Data2.didTourOpenPane = true
		end
		log(4, {
			step_index = Step_index,
			total_steps = Total_steps,
			step_duration_ms = getStepDurationMs()
		})
	end,
	logInterrupted = function(InterruptedAtStep, Total_steps)
		-- upvalues: Data2 (ref), log (copy)
		if Data2 ~= nil and Data2.hasStarted then
			local Data = Data2
			Data.interruptedAtStep = InterruptedAtStep
			Data.stepShownAt = nil
			log(8, {
				step_index = InterruptedAtStep,
				total_steps = Total_steps,
				interrupted_at_step = InterruptedAtStep
			})
		end
	end,
	logUserEnded = function(p1, Step_index, Total_steps, p2)
		-- upvalues: log (copy), Data2 (ref), Config (copy), HttpService (copy), getOrCreateRun (copy), getStepDurationMs (copy)
		local Event_type: number = if p1 then 6 else 5
		local Data = {
			step_index = Step_index,
			total_steps = Total_steps,
			step_duration_ms = getStepDurationMs(),
			end_pane_state = if p2 then Config.Collapsed else Config.Open
		}
		Data.did_tour_open_pane = getOrCreateRun().didTourOpenPane
		log(Event_type, Data)
		Data2 = nil
	end,
	logAbandoned = function(End_reason, p1: number, Total_steps, p2)
		-- upvalues: Data2 (ref), log (copy), Config (copy)
		if Data2 ~= nil then
			log(7, {
				step_index = if p1 > 0 then p1 else nil,
				total_steps = Total_steps,
				end_pane_state = if p2 then Config.Collapsed else Config.Open,
				end_reason = End_reason,
				did_tour_open_pane = Data2.didTourOpenPane,
				interrupted_at_step = Data2.interruptedAtStep
			})
			Data2 = nil
		end
	end
}