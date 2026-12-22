local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
ItFunction("SHOULD close an app-wide Dialog by its entry key and leave the page opened after it current", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		pages = { AppLayoutsModule.page("Settings") },
		transients = { AppLayoutsModule.transient("Ask", { dialog = {} }) }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local List = {}
	CallbackResult.showDialog({
		route = "Ask",
		isAppWide = true,
		onDismissed = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
	})
	CallbackResult.navigation.navigate("Settings")
	local AppLayerResult = AppShellModule.appLayer(false)
	ExpectFunction(#AppLayerResult).toBe(1)
	local Key = AppLayerResult[1].entry.key
	ExpectFunction(AppLayerResult[1].entry.name).toBe("Ask")
	ExpectFunction(AppShellModule.navigation.dismiss(Key)).toBe(true)
	ExpectFunction(#AppShellModule.appLayer(false)).toBe(0)
	ExpectFunction(AppShellModule.navigation.currentRoute(false)).toBe("Settings")
	ExpectFunction(List).toEqual({ "owner" })
	ExpectFunction(AppShellModule.navigation.dismiss(Key)).toBe(false)
	AppShellModule.destroy()
end)