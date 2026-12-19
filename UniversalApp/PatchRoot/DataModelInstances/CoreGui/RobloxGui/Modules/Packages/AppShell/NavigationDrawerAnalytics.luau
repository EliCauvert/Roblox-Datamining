local Parent = script:FindFirstAncestor("AppShell").Parent
local NavigationDrawerTelemetryModule = require(script.Parent.Generated.NavigationDrawerTelemetry)
local SendCoreuiFlyoutSidePanelCloseFunction = NavigationDrawerTelemetryModule.sendCoreui_flyout_side_panel_close
local SendCoreuiFlyoutSidePanelOpenFunction = NavigationDrawerTelemetryModule.sendCoreui_flyout_side_panel_open
local SendLuaPageLoadFunction = NavigationDrawerTelemetryModule.sendLuaPageLoad

return table.freeze({
	logOpen = function(RootPageTitle)
		-- upvalues: SendLuaPageLoadFunction (copy), SendCoreuiFlyoutSidePanelOpenFunction (copy), Parent (copy)
		SendLuaPageLoadFunction({
			page = "more",
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			rootPageTitle = RootPageTitle
		})
		SendCoreuiFlyoutSidePanelOpenFunction({
			integration_id = "",
			source = RootPageTitle,
			local_timestamp = math.floor(require(Parent.Host.RuntimeHost).getRuntimeHost().clock.wallTimeMillis() / 1000)
		})
	end,
	logClose = function(Source)
		-- upvalues: SendCoreuiFlyoutSidePanelCloseFunction (copy), Parent (copy)
		SendCoreuiFlyoutSidePanelCloseFunction({
			integration_id = "",
			source = Source,
			local_timestamp = math.floor(require(Parent.Host.RuntimeHost).getRuntimeHost().clock.wallTimeMillis() / 1000)
		})
	end
})