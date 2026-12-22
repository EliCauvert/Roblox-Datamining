local Parent = script:FindFirstAncestor("Components").Parent.Parent
local NavigationAnalyticsModule = require(Parent.AppShell.NavigationAnalytics)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)

return function(p1)
	-- upvalues: Parent (copy), RuntimeHostModule (copy), NavigationAnalyticsModule (copy)
	local GetResult = require(Parent.BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get()
	p1.whileAttached(function(_)
		-- upvalues: GetResult (copy)
		GetResult.load()
	end)
	
	return {
		showBadge = GetResult.getShowBadge,
		onActivated = function()
			-- upvalues: RuntimeHostModule (upval), NavigationAnalyticsModule (upval), GetResult (copy)
			local RuntimeHost = RuntimeHostModule.getRuntimeHost()
			
			if RuntimeHost.experiments.policy("DisableIAPEntryPoint", false) == true then
				RuntimeHost.showSnackbar({
					title = "CommonUI.Messages.Label.ActionNotAvailableOnVRHeadsetDevice",
					isLocalized = false
				})
			else
				RuntimeHost.showDialog({
					route = "PortPlaceholder",
					routeParameters = { surface = "PurchaseRobux" }
				})
			end
			NavigationAnalyticsModule.logButtonClick(RuntimeHost.navigation.analyticsRouteNames(false)[1] or "", "robux")
			GetResult.acknowledge()
		end
	}
end