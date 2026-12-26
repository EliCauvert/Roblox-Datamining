-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local _ = require(Parent.AppSplitView)
local Action = { Launch = 1, Toggle = 2, ViewportChanged = 3 }
local Data = {
	eventName = "splitPaneViewChange",
	description = "Resolved split pane visibility at user-session launch, explicit control activation, or viewport change.",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("SplitPaneViewChangeTelemetryThrottleHundredthsPercent", 1),
	lastUpdated = { 2026, 10, 12 }
}
local Data1 = {
	eventName = "appLaunchViewport",
	description = "Initial resolved user-session viewport in design-space pixels.",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("AppLaunchViewportTelemetryThrottleHundredthsPercent", 10),
	lastUpdated = { 2026, 10, 12 }
}
local Data2 = {
	eventName = "SplitPane_StateChanged",
	description = "Resolved pane mode at user-session launch and changes from toggles or viewport changes.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 12 }
}
local Data3 = {
	eventName = "SplitPane_PaneControlPressed",
	description = "Activations of the support host Back, Expand/Restore, and Close controls.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 12 }
}
local Data4 = {
	eventName = "SplitPane_SupportRouteOpened",
	description = "Root support pane transitions from zero routes to one or more, including remounts and fallback returns.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 12 }
}
local Map = {
	[Action.Launch] = "launch",
	[Action.Toggle] = "toggle",
	[Action.ViewportChanged] = "viewport_changed"
}

local function getIsViewportReady(p1): boolean --[[ Line: 73 | Recovered 2 calls inlined by the compiler ]]
	local Number: number? = tonumber(p1.userId)
	
	return Number ~= nil and (Number > 0 and p1.viewportSize ~= nil)
end

return {
	View = { Shown = 1, Hidden = 2 },
	Action = Action,
	Control = { Back = "back", Expand = "expand", Close = "close" },
	getTelemetryStateFromMode = function(p1)
		return p1 or "inactive"
	end,
	logStateChanged = function(To_state, p1)
		-- upvalues: TelemetryService (copy), Data2 (copy), Map (copy)
		TelemetryService:LogCounter(Data2, { customFields = { to_state = To_state, cause = Map[p1] } }, 1)
	end,
	logPaneControlPressed = function(Control)
		-- upvalues: TelemetryService (copy), Data3 (copy)
		TelemetryService:LogCounter(Data3, { customFields = { control = Control } }, 1)
	end,
	logSupportRouteOpened = function()
		-- upvalues: TelemetryService (copy), Data4 (copy)
		TelemetryService:LogCounter(Data4, {}, 1)
	end,
	logSplitPaneViewChange = function(p1, Action): boolean
		-- upvalues: TelemetryService (copy), Data (copy), getIsViewportReady (copy)
		if getIsViewportReady(p1) then
			local ViewportSize = p1.viewportSize
			TelemetryService:LogEvent(Data, {
				customFields = {
					view = p1.view,
					action = Action,
					viewport_width = ViewportSize.X,
					viewport_height = ViewportSize.Y
				}
			})
			
			return true
		else
			return false
		end
	end,
	logAppLaunchViewport = function(p1): boolean
		-- upvalues: TelemetryService (copy), Data1 (copy), getIsViewportReady (copy)
		if getIsViewportReady(p1) then
			local ViewportSize = p1.viewportSize
			TelemetryService:LogEvent(Data1, {
				customFields = {
					viewport_width = ViewportSize.X,
					viewport_height = ViewportSize.Y,
					is_landscape = p1.isLandscape
				}
			})
			
			return true
		else
			return false
		end
	end
}