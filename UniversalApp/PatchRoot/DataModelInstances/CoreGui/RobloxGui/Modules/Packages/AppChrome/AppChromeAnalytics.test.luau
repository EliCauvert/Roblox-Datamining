local Parent = script:FindFirstAncestor("AppChrome").Parent
local AppChromeAnalyticsModule = require(script.Parent.AppChromeAnalytics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local list = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}

local function methods(p1)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		table.insert(List, `{value.method}:{value.config.eventName}`)
	end
	return List
end

DescribeFunction("AppChromeAnalytics.create", function()
	-- upvalues: ItFunction (copy), Callback (copy), AppChromeAnalyticsModule (copy), ExpectFunction (copy), methods (copy), list (copy)
	ItFunction("logs a switch once, as a stat and an event, when the drawn tab is the pressed one", function()
		-- upvalues: Callback (upval), AppChromeAnalyticsModule (upval), ExpectFunction (upval), methods (upval), list (upval)
		local CallbackResult = Callback()
		local NewAppChromeAnalytics = AppChromeAnalyticsModule.create()
		NewAppChromeAnalytics.switchTabEnd("Home")
		ExpectFunction(CallbackResult.recorded.telemetry).toEqual({})
		NewAppChromeAnalytics.switchTabStart("Home", "Chat")
		NewAppChromeAnalytics.switchTabEnd("Chat")
		ExpectFunction((methods(CallbackResult))).toEqual({ "LogStat:AppNav_SwitchTab", "LogEvent:AppNav_SwitchTab" })
		local TelemetryEntry = CallbackResult.recorded.telemetry[1]
		local TelemetryEntry1 = CallbackResult.recorded.telemetry[2]
		ExpectFunction(TelemetryEntry.data).toEqual({
			customFields = { previous_page = "Home", current_page = "Chat" }
		})
		ExpectFunction((type(TelemetryEntry.value))).toBe("number")
		local EventHasData = assert(TelemetryEntry1.data, "event has data")
		ExpectFunction(EventHasData.standardizedFields).toEqual(list)
		ExpectFunction(assert(EventHasData.customFields, "event has customFields").duration).toBe(TelemetryEntry.value)
		NewAppChromeAnalytics.switchTabEnd("Chat")
		ExpectFunction(#CallbackResult.recorded.telemetry).toBe(2)
	end)
	ItFunction("drops a switch when another tab is drawn", function()
		-- upvalues: Callback (upval), AppChromeAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local NewAppChromeAnalytics = AppChromeAnalyticsModule.create()
		NewAppChromeAnalytics.switchTabStart("Home", "Chat")
		NewAppChromeAnalytics.switchTabEnd("Home")
		NewAppChromeAnalytics.switchTabEnd("Chat")
		ExpectFunction(CallbackResult.recorded.telemetry).toEqual({})
	end)
	ItFunction("logs a visibility change when the drawn value matches", function()
		-- upvalues: Callback (upval), AppChromeAnalyticsModule (upval), ExpectFunction (upval), methods (upval), list (upval)
		local CallbackResult = Callback()
		local NewAppChromeAnalytics = AppChromeAnalyticsModule.create()
		NewAppChromeAnalytics.visibilityStart(false)
		NewAppChromeAnalytics.visibilityEnd(false)
		ExpectFunction((methods(CallbackResult))).toEqual({
			"LogStat:AppNav_IsVisibleChanged",
			"LogEvent:AppNav_IsVisibleChanged"
		})
		ExpectFunction(CallbackResult.recorded.telemetry[1].data).toEqual({ customFields = { is_visible = false } })
		ExpectFunction(assert(CallbackResult.recorded.telemetry[2].data, "event has data").standardizedFields).toEqual(list)
		table.clear(CallbackResult.recorded.telemetry)
		NewAppChromeAnalytics.visibilityStart(true)
		NewAppChromeAnalytics.visibilityEnd(false)
		NewAppChromeAnalytics.visibilityEnd(true)
		ExpectFunction(CallbackResult.recorded.telemetry).toEqual({})
	end)
	ItFunction("counts each new placement as lua-apps' Placement name", function()
		-- upvalues: Callback (upval), AppChromeAnalyticsModule (upval), ExpectFunction (upval), methods (upval)
		local CallbackResult = Callback()
		local NewAppChromeAnalytics = AppChromeAnalyticsModule.create()
		NewAppChromeAnalytics.placement("bottom")
		NewAppChromeAnalytics.placement("bottom")
		NewAppChromeAnalytics.placement("rail")
		ExpectFunction((methods(CallbackResult))).toEqual({
			"LogCounter:AppNav_PlacementChanged",
			"LogCounter:AppNav_PlacementChanged"
		})
		ExpectFunction(CallbackResult.recorded.telemetry[1].data).toEqual({ customFields = { current_placement = "Bottom" } })
		ExpectFunction(CallbackResult.recorded.telemetry[2].data).toEqual({
			customFields = {
				previous_placement = "Bottom",
				current_placement = "Left"
			}
		})
	end)
	ItFunction("carries the app's device tier on both stats, read once, and none while it reads nil", function()
		-- upvalues: Callback (upval), AppChromeAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Count = 0
		local v1 = nil
		local NewAppChromeAnalytics = AppChromeAnalyticsModule.create(function()
			-- upvalues: Count (ref), v1 (ref)
			Count += 1
			
			return v1
		end)
		NewAppChromeAnalytics.switchTabStart("Home", "Chat")
		NewAppChromeAnalytics.switchTabEnd("Chat")
		ExpectFunction(CallbackResult.recorded.telemetry[1].data).toEqual({
			customFields = { previous_page = "Home", current_page = "Chat" }
		})
		v1 = "HighEnd"
		NewAppChromeAnalytics.visibilityStart(false)
		NewAppChromeAnalytics.visibilityEnd(false)
		NewAppChromeAnalytics.switchTabStart("Chat", "Home")
		NewAppChromeAnalytics.switchTabEnd("Home")
		ExpectFunction(CallbackResult.recorded.telemetry[3].data).toEqual({
			customFields = { is_visible = false, device_tier = "HighEnd" }
		})
		ExpectFunction(assert(CallbackResult.recorded.telemetry[5].data, "stat has data").customFields).toEqual({
			previous_page = "Chat",
			current_page = "Home",
			device_tier = "HighEnd"
		})
		ExpectFunction(Count).toBe(2)
	end)
end)