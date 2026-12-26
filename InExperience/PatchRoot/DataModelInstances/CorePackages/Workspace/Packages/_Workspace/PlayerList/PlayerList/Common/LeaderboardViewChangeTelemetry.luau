-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local TelemetryService = game:GetService("TelemetryService")
local PlayerListReskinViewChangeTelemetryThrottleHundredthsPercent = game:DefineFastInt("PlayerListReskinViewChangeTelemetryThrottleHundredthsPercent", 10000)
local LastUpdated = { 2026, 8, 13 }
local Data = {
	eventName = "coreui_playerlist_leaderboard_view_change",
	description = "Fired when the leaderboard is shown, hidden, the user switches tabs, a Friends/Global tab fails to load, or the user retries after a load error.",
	backends = { "EventIngest" },
	throttlingPercentage = PlayerListReskinViewChangeTelemetryThrottleHundredthsPercent,
	lastUpdated = LastUpdated
}
local Data1 = {
	eventName = "coreui_playerlist_leaderboard_view_change",
	description = "Counter for leaderboard show / hide / tab-switch / load-error / retry-error view changes.",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PlayerListReskinViewChangeTelemetryThrottleHundredthsPercent,
	lastUpdated = LastUpdated
}
local CurrentTab = nil
local Flag = false
local Flag1 = false

local function log(Action, Tab)
	-- upvalues: TelemetryService (ref), Data (copy), Data1 (copy)
	local StandardizedFields = {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddSessionInfo,
		Enum.TelemetryStandardizedField.AddPlaySessionId
	}
	local CustomFields = { action = Action }
	
	if Tab ~= nil then
		CustomFields.tab = Tab
	end
	local Data2 = {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	}
	TelemetryService:LogEvent(Data, Data2)
	TelemetryService:LogCounter(Data1, Data2, 1)
end

return {
	logSwitchTab = function(Tab)
		-- upvalues: CurrentTab (ref), Flag (ref), log (copy)
		CurrentTab = Tab
		Flag = true
		log("switch_tab", Tab)
	end,
	logVisibility = function(p1, p2)
		-- upvalues: Flag (ref), Flag1 (ref), log (copy), CurrentTab (ref)
		if p1 and p2 and not Flag then
			Flag1 = true
		else
			Flag1 = false
			log(if p1 then "show_leaderboard" else "hide_leaderboard", CurrentTab)
		end
	end,
	logLoadError = function(Tab)
		-- upvalues: log (copy)
		log("load_error", Tab)
	end,
	logRetryError = function(Tab)
		-- upvalues: log (copy)
		log("retry_error", Tab)
	end,
	setCurrentTab = function(Value)
		-- upvalues: CurrentTab (ref), Flag (ref), Flag1 (ref), log (copy)
		CurrentTab = Value
		Flag = true
		
		if Flag1 then
			Flag1 = false
			log("show_leaderboard", CurrentTab)
		end
	end,
	clearCurrentTab = function()
		-- upvalues: CurrentTab (ref), Flag (ref)
		CurrentTab = nil
		Flag = false
	end,
	_setServicesForTesting = function(p1)
		-- upvalues: TelemetryService (ref), CurrentTab (ref), Flag (ref), Flag1 (ref)
		TelemetryService = p1
		CurrentTab = nil
		Flag = false
		Flag1 = false
	end
}