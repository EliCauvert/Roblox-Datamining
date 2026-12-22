local NotificationsTelemetryModule = require(script.Parent.Generated.NotificationsTelemetry)
local GetRuntimeHostFunction = require(script:FindFirstAncestor("NotificationsHeaderWidget").Parent.Host.RuntimeHost).getRuntimeHost

local function _(): string
	-- upvalues: GetRuntimeHostFunction (copy)
	return table.concat(GetRuntimeHostFunction().navigation.analyticsRouteNames(false), "/")
end

return table.freeze({
	logOpenContent = function(CountOfUnreadNotification)
		-- upvalues: NotificationsTelemetryModule (copy), GetRuntimeHostFunction (copy)
		NotificationsTelemetryModule.sendNsOpenContent("click", {
			sendrVersion = 0,
			streamContext = "InApp",
			countOfUnreadNotification = CountOfUnreadNotification,
			entryPoint = table.concat(GetRuntimeHostFunction().navigation.analyticsRouteNames(false), "/")
		})
	end,
	logOpenCTAShown = function(Count)
		-- upvalues: NotificationsTelemetryModule (copy), GetRuntimeHostFunction (copy)
		NotificationsTelemetryModule.sendNsOpenCTAShown("seen", {
			sendrVersion = 0,
			streamContext = "InApp",
			count = Count,
			entryPoint = table.concat(GetRuntimeHostFunction().navigation.analyticsRouteNames(false), "/")
		})
	end
})