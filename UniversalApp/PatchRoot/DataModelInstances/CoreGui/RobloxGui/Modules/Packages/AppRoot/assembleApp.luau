local Parent = script:FindFirstAncestor("AppRoot").Parent
local SignalsModule = require(Parent.Signals)
local PreloadFontsModule = require(Parent.LayoutCore.preloadFonts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local AnalyticsNameOfModule = require(Parent.Sessionization.analyticsNameOf)
local AnalyticsRouteNamesOfModule = require(Parent.Sessionization.analyticsRouteNamesOf)
local CreateAnalyticsRouteModule = require(Parent.Sessionization.createAnalyticsRoute)
local SessionizationTelemetryModule = require(Parent.Sessionization.Generated.SessionizationTelemetry)
local RegisterAppSduiFunction = require(Parent.SduiBuilder.AppSduiInstaller).registerAppSdui
local AssembleFrameModule = require(script.Parent.assembleFrame)

local function isSubtabVisibleOf(SubtabsEnabled, NavigationStructure)
	if SubtabsEnabled == nil then
		return nil
	end
	local t = {}
	
	for i, container in NavigationStructure.containers do
		local SubtabsEnabledEntry = SubtabsEnabled[i]
		
		if SubtabsEnabledEntry ~= nil then
			for _, subtab in container.subtabs do
				if SubtabsEnabledEntry[subtab.id] == false then
					t[subtab.route] = true
				end
			end
		end
	end
	return function(p1): boolean
		-- upvalues: t (copy)
		return t[p1] == nil
	end
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), RegisterAppSduiFunction (copy), Parent (copy), CreateAppShellModule (copy), AnalyticsNameOfModule (copy), CreateAnalyticsRouteModule (copy), SessionizationTelemetryModule (copy), AnalyticsRouteNamesOfModule (copy), isSubtabVisibleOf (copy), PreloadFontsModule (copy), AssembleFrameModule (copy), SignalsModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local DisplayStore = RuntimeHost.getDisplayStore()
	local v1 = nil
	local v2 = nil
	RegisterAppSduiFunction(function()
		-- upvalues: p1 (copy), v2 (ref), Parent (upval), v1 (ref)
		local TriggerFeedback = nil
		
		if p1.interactionFeedbackConfigs then
			local SoundLibraryFunction = p1.soundLibrary
			
			if SoundLibraryFunction then
				v2 = require(Parent.SoundManager.createSoundManager)(SoundLibraryFunction())
			end
			local v3 = require(Parent.InteractionFeedback.createInteractionFeedback)(p1.interactionFeedbackConfigs(), v2)
			v1 = v3
			TriggerFeedback = v3.triggerFeedback
		end
		require(Parent.AppSdui.installAppSdui)({ triggerFeedback = TriggerFeedback })
	end)
	
	if p1.sduiRegistrations then
		p1.sduiRegistrations()
	end
	local Registry = p1.createRegistry()
	local OnBackUnconsumedFunction = p1.onBackUnconsumed
	local SessionRoutes = p1.sessionRoutes
	local NavigationStructure = p1.createNavigationStructure()
	local AnalyticsRoute = nil
	local AppShellModule = CreateAppShellModule({
		registry = Registry,
		navigationStructure = NavigationStructure,
		display = DisplayStore,
		analyticsNameOf = if SessionRoutes then function(p2, p3)
			-- upvalues: AnalyticsNameOfModule (upval), SessionRoutes (copy)
			return AnalyticsNameOfModule(SessionRoutes, p2, p3)
		end else nil,
		analyticsRouteNames = if SessionRoutes then function(p2)
			-- upvalues: CreateAnalyticsRouteModule (upval), SessionRoutes (copy), SessionizationTelemetryModule (upval), AnalyticsRoute (ref), AnalyticsRouteNamesOfModule (upval)
			local AnalyticsRouteModule = CreateAnalyticsRouteModule(p2, SessionRoutes, {
				onUnmapped = function(Route)
					-- upvalues: SessionizationTelemetryModule (upval)
					SessionizationTelemetryModule.sendLuaAppNavigation_AnalyticsUnmapped({ route = Route })
				end
			})
			AnalyticsRoute = AnalyticsRouteModule
			
			return AnalyticsRouteNamesOfModule(AnalyticsRouteModule)
		end else nil,
		policy = p1.policy,
		shouldOpenPagesInWindows = p1.shell.shouldOpenPagesInWindows,
		isSubtabVisible = isSubtabVisibleOf(p1.subtabsEnabled, NavigationStructure),
		tabsEnabled = p1.tabsEnabled,
		onBackUnconsumed = if OnBackUnconsumedFunction then function()
			-- upvalues: OnBackUnconsumedFunction (copy), RuntimeHost (copy)
			return OnBackUnconsumedFunction(RuntimeHost)
		end else nil,
		startup = if p1.shell.startup then {
			startupRoute = p1.shell.startup.startupRoute,
			landingRoute = p1.shell.startup.landingRoute,
			ready = PreloadFontsModule(DisplayStore, RuntimeHost)
		} else nil
	})
	RuntimeHost.navigation = AppShellModule.navigation
	local AssembleFrameModuleResult = AssembleFrameModule(p1, {
		display = DisplayStore,
		shell = AppShellModule,
		registry = Registry
	})
	local TelemetryResult = if p1.telemetry then p1.telemetry(AppShellModule, AssembleFrameModuleResult.shellFocus, DisplayStore) else nil
	local StartServicesResult = if p1.startServices then p1.startServices(RuntimeHost) else nil
	local Callback = nil
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Callback (ref), AppShellModule (copy), Parent (upval)
		if Callback == nil and AppShellModule.isInteractive(p2) then
			Callback = require(Parent.AppSdui.Generated.SduiLaunchPrewarm)(AppShellModule.isInteractive)
			
			return
		end
	end)
	
	return {
		shell = AppShellModule,
		analyticsRoute = AnalyticsRoute,
		layout = AssembleFrameModuleResult.layout,
		chrome = AssembleFrameModuleResult.chrome,
		scrollAway = AssembleFrameModuleResult.scrollAway,
		bumpers = AssembleFrameModuleResult.bumpers,
		viewModels = AssembleFrameModuleResult.viewModels,
		headerBarWidgets = AssembleFrameModuleResult.headerBarWidgets,
		searchFieldViewModel = AssembleFrameModuleResult.searchFieldViewModel,
		stickyShortcutBar = AssembleFrameModuleResult.stickyShortcutBar,
		chromeViewModels = AssembleFrameModuleResult.chromeViewModels,
		destroy = function()
			-- upvalues: v1 (ref), v2 (ref), StartServicesResult (copy), TelemetryResult (ref), Effect (copy), Callback (ref), AssembleFrameModuleResult (copy), AppShellModule (copy)
			if v1 ~= nil then
				v1.destroy()
			end
			if v2 ~= nil then
				v2.destroy()
			end
			if StartServicesResult then
				StartServicesResult()
			end
			if TelemetryResult then
				TelemetryResult()
			end
			Effect()
			
			if Callback then
				Callback()
			end
			AssembleFrameModuleResult.destroy()
			AppShellModule.destroy()
		end
	}
end