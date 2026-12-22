local _ = script:FindFirstAncestor("AppTelemetry").Parent
local ObservePageAnalyticsModule = require(script.Parent.observePageAnalytics)
local ObserveShellFeatureModule = require(script.Parent.observeShellFeature)
local ObserveTabActionsModule = require(script.Parent.observeTabActions)

return function(p1)
	-- upvalues: ObservePageAnalyticsModule (copy), ObserveTabActionsModule (copy), ObserveShellFeatureModule (copy)
	local ObservePageAnalyticsModuleResult = ObservePageAnalyticsModule(p1)
	local NotificationService = game:GetService("NotificationService")
	local ObserveTabActionsModuleResult = ObserveTabActionsModule(p1, NotificationService)
	local ObserveShellFeatureModuleResult = ObserveShellFeatureModule(p1, NotificationService)
	
	return function()
		-- upvalues: ObservePageAnalyticsModuleResult (copy), ObserveTabActionsModuleResult (copy), ObserveShellFeatureModuleResult (copy)
		ObservePageAnalyticsModuleResult()
		ObserveTabActionsModuleResult()
		ObserveShellFeatureModuleResult()
	end
end