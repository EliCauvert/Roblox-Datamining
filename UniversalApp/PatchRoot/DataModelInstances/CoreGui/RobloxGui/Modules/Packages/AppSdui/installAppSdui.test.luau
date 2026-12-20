local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetGridDiagnosticsFunction = require(Parent.CollectionLayout.gridDiagnostics).getGridDiagnostics
local GetContentSourcesModule = require(Parent.SduiBuilder.getContentSources)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiDefaultActionHandlerModule = require(Parent.SduiBuilder.getSduiDefaultActionHandler)
local GetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).getSduiAppFunctions
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local InstallAppSduiModule = require(AppSdui.installAppSdui)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function _()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
end

ItFunction("SHOULD register SDUI analytics and the content sources", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), ExpectFunction (copy), GetSduiDefaultActionHandlerModule (copy), GetContentSourcesModule (copy), InstallAppSduiModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	ExpectFunction(GetSduiDefaultActionHandlerModule().get()).toBeNil()
	ExpectFunction(GetContentSourcesModule.getContentSources().get("responsive")).toBeNil()
	InstallAppSduiModule()
	ExpectFunction(GetSduiDefaultActionHandlerModule().get()).never.toBeNil()
	ExpectFunction(GetContentSourcesModule.getClientSource("responsive")).never.toBeNil()
	ExpectFunction(GetContentSourcesModule.getClientSource("policy")).never.toBeNil()
	ExpectFunction(GetContentSourcesModule.getClientSource("capability")).never.toBeNil()
	ExpectFunction(GetContentSourcesModule.getHydrationSource("universe")).never.toBeNil()
end)
ItFunction("SHOULD set the app functions again on a second call, with a default handler still registered", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), ExpectFunction (copy), GetSduiAppFunctionsFunction (copy), GetSduiDefaultActionHandlerModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	local InstallAppSduiModuleResult = InstallAppSduiModule()
	local InstallAppSduiModuleResult1 = InstallAppSduiModule()
	ExpectFunction(InstallAppSduiModuleResult1).never.toBe(InstallAppSduiModuleResult)
	ExpectFunction(GetSduiAppFunctionsFunction()).toBe(InstallAppSduiModuleResult1)
	ExpectFunction(GetSduiDefaultActionHandlerModule().get()).never.toBeNil()
end)
ItFunction("SHOULD NOT set the default action handler when the type registrations run at app start", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), AppSdui (copy), ExpectFunction (copy), GetSduiDefaultActionHandlerModule (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	require(AppSdui.Generated.SduiTypeRegistrations)()
	ExpectFunction(GetSduiDefaultActionHandlerModule().get()).toBeNil()
end)
ItFunction("SHOULD give the SDUI context the builder's logger as its dependencies", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), ExpectFunction (copy), GetSduiLoggerFunction (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	ExpectFunction(InstallAppSduiModule().getDependencies("Home").logger).toBe(GetSduiLoggerFunction())
end)
ItFunction("SHOULD fill collection-layout's grid diagnostics slot with discovery analytics' sender", function()
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), ExpectFunction (copy), GetGridDiagnosticsFunction (copy), Parent (copy)
	Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	InstallAppSduiModule()
	ExpectFunction(GetGridDiagnosticsFunction()).toBe(require(Parent.DiscoveryAnalytics.discoveryGridDiagnostics))
end)