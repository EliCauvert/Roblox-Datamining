local Parent = script:FindFirstAncestor("SduiPage").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local IsInFlightModule = require(Parent.SduiPage.isInFlight)
local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
local PageResourcesModule = require(script.Parent.pageResources)
local MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: Callback (copy), MockImplementationResult (copy)
	Callback()
	MockImplementationResult.mockClear()
end)
DescribeFunction("refreshSduiPageFromApi", function()
	-- upvalues: ItFunction (copy), PageResourcesModule (copy), PromiseModule (copy), RefreshSduiPageFromApiModule (copy), ExpectFunction (copy), MockImplementationResult (copy), IsInFlightModule (copy)
	ItFunction("SHOULD refresh the page registered under the configKey as a store refresh on the action's timer", function()
		-- upvalues: PageResourcesModule (upval), PromiseModule (upval), RefreshSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval), IsInFlightModule (upval)
		local List = {}
		local v1 = "Resolved"
		local Flag = false
		PageResourcesModule.register("RefreshedKey", {
			surfaceKey = "RefreshedSurface",
			entryKey = "Refreshed-1",
			resource = {
				refresh = function(p1)
					-- upvalues: List (copy), PromiseModule (upval)
					table.insert(List, p1)
					
					return PromiseModule.resolve()
				end,
				uiStatus = function()
					-- upvalues: v1 (ref)
					return v1
				end,
				isInFlight = function()
					-- upvalues: Flag (ref)
					return Flag
				end
			}
		}, { onDispose = function() end })
		local Timer = {}
		local _, v2 = RefreshSduiPageFromApiModule({
			configKey = "RefreshedKey",
			loadTimer = { timer = Timer }
		}):await()
		v1 = "Error"
		local _, v3 = RefreshSduiPageFromApiModule({
			configKey = "RefreshedKey",
			loadTimer = { timer = Timer }
		}):await()
		ExpectFunction(List).toEqual({
			{ cause = "store", timer = Timer },
			{ cause = "store", timer = Timer }
		})
		ExpectFunction(v2).toEqual({ isOk = true })
		ExpectFunction(v3).toEqual({ isOk = false })
		ExpectFunction(MockImplementationResult).never.toHaveBeenCalled()
		ExpectFunction(IsInFlightModule("RefreshedKey")).toBe(false)
		Flag = true
		ExpectFunction(IsInFlightModule("RefreshedKey")).toBe(true)
		ExpectFunction(IsInFlightModule("Unknown")).toBe(false)
	end)
	ItFunction("SHOULD hand the caller's input to the page's refresh, for the request hooks", function()
		-- upvalues: PageResourcesModule (upval), PromiseModule (upval), RefreshSduiPageFromApiModule (upval), ExpectFunction (upval)
		local List = {}
		PageResourcesModule.register("InputKey", {
			surfaceKey = "InputSurface",
			entryKey = "Input-1",
			resource = {
				refresh = function(p1)
					-- upvalues: List (copy), PromiseModule (upval)
					table.insert(List, p1)
					
					return PromiseModule.resolve()
				end,
				uiStatus = function(): string
					return "Resolved"
				end,
				isInFlight = function(): boolean
					return false
				end
			}
		}, { onDispose = function() end })
		local Timer = {}
		RefreshSduiPageFromApiModule({
			configKey = "InputKey",
			cause = "refresh",
			loadTimer = { timer = Timer },
			input = { requestIntent = "optionSelector" }
		}):await()
		ExpectFunction(List).toEqual({
			{
				cause = "refresh",
				timer = Timer,
				input = { requestIntent = "optionSelector" }
			}
		})
	end)
	ItFunction("SHOULD report FailedToFetchPage when no page has the configKey", function()
		-- upvalues: RefreshSduiPageFromApiModule (upval), ExpectFunction (upval), MockImplementationResult (upval)
		RefreshSduiPageFromApiModule({ configKey = "Unknown", loadTimer = {} })
		ExpectFunction(MockImplementationResult).toHaveBeenCalledWith("FailedToFetchPage", { message = "No requestData for refresh: Unknown" }, "unknown")
	end)
end)