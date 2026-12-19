local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local ObserveFocusEventsModule = require(Parent.AppTelemetry.observeFocusEvents)
local ObserveShellEventsModule = require(Parent.AppTelemetry.observeShellEvents)
local StartAppTelemetryModule = require(Parent.AppTelemetry.startAppTelemetry)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)

return function(p1, p2, Display)
	-- upvalues: GetInputStoreModule (copy), ObserveFocusEventsModule (copy), GetFocusManagerFunction (copy), ObserveShellEventsModule (copy), StartAppTelemetryModule (copy)
	local InputStoreModule = GetInputStoreModule()
	local ObserveFocusEventsModuleResult = ObserveFocusEventsModule({
		manager = GetFocusManagerFunction(),
		inputStore = InputStoreModule,
		currentPage = p1.navigation.currentRoute,
		openSurfaces = p2.openSurfaces
	})
	local ObserveShellEventsModuleResult = ObserveShellEventsModule({
		currentPage = p1.navigation.currentRoute,
		display = Display,
		inputStore = InputStoreModule
	})
	local StartAppTelemetryModuleResult = StartAppTelemetryModule(p1)
	
	return function()
		-- upvalues: StartAppTelemetryModuleResult (copy), ObserveFocusEventsModuleResult (copy), ObserveShellEventsModuleResult (copy)
		StartAppTelemetryModuleResult()
		ObserveFocusEventsModuleResult()
		ObserveShellEventsModuleResult()
	end
end