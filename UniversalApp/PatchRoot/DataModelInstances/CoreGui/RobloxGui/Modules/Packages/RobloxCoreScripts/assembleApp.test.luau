local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AssembleAppModule = require(Parent.AppRoot.assembleApp)
local AfterEachFunction = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("assembleApp", function()
	-- upvalues: AfterEachFunction (copy), SetRuntimeHostFunction (copy), ItFunction (copy), CreateFakeHostModule (copy), CreateTestDisplayStoreModule (copy), Parent (copy), AssembleAppModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: SetRuntimeHostFunction (upval)
		SetRuntimeHostFunction(nil)
	end)
	ItFunction("starts an app's services after the frame and stops them before the shell", function()
		-- upvalues: CreateFakeHostModule (upval), CreateTestDisplayStoreModule (upval), SetRuntimeHostFunction (upval), Parent (upval), AssembleAppModule (upval), ExpectFunction (upval)
		local FakeHostModule = CreateFakeHostModule({
			createDisplayStore = function()
				-- upvalues: CreateTestDisplayStoreModule (upval)
				return CreateTestDisplayStoreModule()
			end
		})
		SetRuntimeHostFunction(FakeHostModule)
		local List = {}
		local v1 = require(script.Parent.createRobloxCoreScriptsAssembly)(require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot))
		
		function v1.startServices(p1)
			-- upvalues: List (copy), FakeHostModule (copy)
			table.insert(List, if p1.navigation == nil then "start before shell" else "start after shell")
			
			return function()
				-- upvalues: List (upval), FakeHostModule (upval)
				table.insert(List, if FakeHostModule.navigation == nil then "stop late" else "stop")
			end
		end
		
		local AssembleAppModuleResult = AssembleAppModule(v1)
		ExpectFunction(AssembleAppModuleResult.chrome.isNavBarVisible(false)).toBe(false)
		ExpectFunction(List).toEqual({ "start after shell" })
		AssembleAppModuleResult.destroy()
		ExpectFunction(List).toEqual({ "start after shell", "stop" })
	end)
end)