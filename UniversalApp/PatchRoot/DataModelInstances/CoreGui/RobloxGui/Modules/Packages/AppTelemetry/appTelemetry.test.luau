local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local StartAppTelemetryModule = require(Parent.AppTelemetry.startAppTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local PageTelemetryModule = require(script.Parent.Generated.PageTelemetry)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local GetServiceFunction = game.GetService
local Tbl = {}
local List = {}
local v1 = nil
local List1 = {}
local config = {
	ActionTaken = function(_, p1)
		-- upvalues: Tbl (copy)
		table.insert(Tbl, p1)
	end,
	SwitchedToAppShellFeature = function(_, p1)
		-- upvalues: List1 (copy)
		table.insert(List1, p1)
	end
}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), config (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: config (upval), v1 (upval), GetServiceFunction (upval)
		return if p1 == "NotificationService" then config elseif p1 == "RunService" and v1 ~= nil then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function logged(p1, LuaPageLoad)
	-- upvalues: ExpectFunction (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == LuaPageLoad then
			ExpectFunction(value.method).toBe("LogEvent")
			ExpectFunction(value.config.backends).toEqual({ "EventIngest" })
			ExpectFunction(value.config.throttlingPercentage).toBe(10000)
			table.insert(List, (assert(value.data, "telemetry call has data")))
		end
	end
	return List
end

local function setup(p2, p3)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), Tbl (copy), List1 (copy), StartAppTelemetryModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, p3)
	local P8 = p2 or ShellTestStructureModule({
		bar = { "Home", "Games", "Moments" },
		pages = { AppLayoutsModule.page("Settings") }
	})
	local AppShellModule = CreateAppShellModule({
		registry = P8.registry,
		navigationStructure = P8.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.clear(Tbl)
	table.clear(List1)
	
	return AppShellModule, CallbackResult, Tbl, (StartAppTelemetryModule(AppShellModule))
end

local function heartbeats(p2)
	-- upvalues: logged (copy), PageTelemetryModule (copy), ExpectFunction (copy), GetPlatformTargetModule (copy)
	local List = {}
	
	for _, value in logged(p2, PageTelemetryModule.eventNames.pageHeartbeat) do
		local HeartbeatHasCustomFields = assert(value.customFields, "heartbeat has customFields")
		ExpectFunction(value).toEqual({
			eventContext = value.eventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = { url = HeartbeatHasCustomFields.url },
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
		table.insert(List, { value.eventContext, HeartbeatHasCustomFields.url })
	end
	return List
end

DescribeFunction("pageHeartbeat", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), heartbeats (copy)
	ItFunction("counts the beat time only while the app is in front", function()
		-- upvalues: setup (upval), ExpectFunction (upval), heartbeats (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult2.advance(1)
		SetupResult2.hide()
		SetupResult2.advance(60)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({})
		SetupResult2.show()
		SetupResult2.advance(0.9)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({})
		SetupResult2.advance(0.1)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({ { "heartbeat1", "Home" } })
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("beats at 2 s and 10 s after the ActivePage changes, with heartbeat<N> and url", function()
		-- upvalues: setup (upval), ExpectFunction (upval), heartbeats (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult2.advance(1.9)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({})
		SetupResult2.advance(0.1)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({ { "heartbeat1", "Home" } })
		SetupResult2.advance(8)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({ { "heartbeat1", "Home" }, { "heartbeat2", "Home" } })
		SetupResult2.advance(60)
		ExpectFunction(#heartbeats(SetupResult2)).toBe(2)
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("restarts on a page change and cancels the old page's beats", function()
		-- upvalues: setup (upval), ExpectFunction (upval), heartbeats (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult2.advance(5)
		SetupResult.commands.navigate("Settings")
		SetupResult2.advance(1.9)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({ { "heartbeat1", "Home" } })
		SetupResult2.advance(0.1)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({ { "heartbeat1", "Home" }, { "heartbeat1", "Settings" } })
		SetupResult2.advance(8)
		ExpectFunction(heartbeats(SetupResult2)[3]).toEqual({ "heartbeat2", "Settings" })
		ExpectFunction(#heartbeats(SetupResult2)).toBe(3)
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("stops beating when stopped", function()
		-- upvalues: setup (upval), ExpectFunction (upval), heartbeats (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		SetupResult4()
		SetupResult2.advance(30)
		ExpectFunction((heartbeats(SetupResult2))).toEqual({})
		SetupResult.destroy()
	end)
end)
DescribeFunction("userInteractions", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), logged (copy), PageTelemetryModule (copy), GetPlatformTargetModule (copy)
	ItFunction("fires with context luaPage on each ActivePage change after the first", function()
		-- upvalues: setup (upval), ExpectFunction (upval), logged (upval), PageTelemetryModule (upval), GetPlatformTargetModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		ExpectFunction((logged(SetupResult2, PageTelemetryModule.eventNames.userInteractions))).toEqual({})
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.goBack()
		local PlatformTargetModule = GetPlatformTargetModule()
		ExpectFunction((logged(SetupResult2, PageTelemetryModule.eventNames.userInteractions))).toEqual({
			{
				eventContext = "luaPage",
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddSessionInfo,
					Enum.TelemetryStandardizedField.AddOsInfo
				},
				legacyOverrideTargetForEventIngest = PlatformTargetModule
			},
			{
				eventContext = "luaPage",
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddSessionInfo,
					Enum.TelemetryStandardizedField.AddOsInfo
				},
				legacyOverrideTargetForEventIngest = PlatformTargetModule
			}
		})
		SetupResult4()
		SetupResult.destroy()
	end)
end)
DescribeFunction("luaPageLoad and luaPageUnload", function()
	-- upvalues: ItFunction (copy), setup (copy), logged (copy), PageTelemetryModule (copy), ExpectFunction (copy), GetPlatformTargetModule (copy)
	ItFunction("sends the load of each page and the unload of the page left, in context AppRouter", function()
		-- upvalues: setup (upval), logged (upval), PageTelemetryModule (upval), ExpectFunction (upval), GetPlatformTargetModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local RobloxLocaleId = game:GetService("LocalizationService").RobloxLocaleId
		SetupResult2.advance(3)
		SetupResult.commands.navigate("Settings")
		local LoggedResult = logged(SetupResult2, PageTelemetryModule.eventNames.luaPageLoad)
		local LoggedResult1 = logged(SetupResult2, PageTelemetryModule.eventNames.luaPageUnload)
		ExpectFunction(#LoggedResult).toBe(2)
		ExpectFunction(LoggedResult[1].eventContext).toBe("AppRouter")
		ExpectFunction(LoggedResult[1].customFields).toEqual({ page = "Home", locale = RobloxLocaleId })
		ExpectFunction(LoggedResult[2].customFields).toEqual({
			page = "Settings",
			previousPage = "Home",
			locale = RobloxLocaleId
		})
		ExpectFunction(#LoggedResult1).toBe(1)
		ExpectFunction(LoggedResult1[1].eventContext).toBe("AppRouter")
		ExpectFunction(LoggedResult1[1].legacyOverrideTargetForEventIngest).toBe(GetPlatformTargetModule())
		ExpectFunction(LoggedResult1[1].customFields).toEqual({
			page = "Home",
			nextPage = "Settings",
			timeOnPage = 3,
			locale = RobloxLocaleId
		})
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("sends the unload on an experience join and the load on its leave, with the place", function()
		-- upvalues: setup (upval), logged (upval), PageTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local RobloxLocaleId = game:GetService("LocalizationService").RobloxLocaleId
		SetupResult2.advance(2)
		SetupResult2.emit("experienceJoin", 123)
		SetupResult2.emit("experienceLeave", 123)
		local LoggedResult = logged(SetupResult2, PageTelemetryModule.eventNames.luaPageUnload)
		local LoggedResult1 = logged(SetupResult2, PageTelemetryModule.eventNames.luaPageLoad)
		ExpectFunction(#LoggedResult).toBe(1)
		ExpectFunction(LoggedResult[1].customFields).toEqual({
			page = "Home",
			nextPage = "Experience",
			nextDetail = 123,
			timeOnPage = 2,
			locale = RobloxLocaleId
		})
		ExpectFunction(#LoggedResult1).toBe(2)
		ExpectFunction(LoggedResult1[2].customFields).toEqual({
			page = "Home",
			previousPage = "Experience",
			previousDetail = 123,
			locale = RobloxLocaleId
		})
		SetupResult4()
		SetupResult.destroy()
	end)
end)
DescribeFunction("ActionTaken", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("calls the engine when a tab press navigates, not on re-tap or other navigation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		SetupResult.commands.pressTab("Games")
		ExpectFunction(SetupResult3).toEqual({ Enum.AppShellActionType.TapGamePageTab })
		SetupResult.commands.pressTab("Games")
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.pressTab("Home")
		ExpectFunction(SetupResult3).toEqual({
			Enum.AppShellActionType.TapGamePageTab,
			Enum.AppShellActionType.TapHomePageTab
		})
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("calls nothing for a tab without an action type (Moments)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		SetupResult.commands.pressTab("Moments")
		ExpectFunction(SetupResult3).toEqual({})
		SetupResult4()
		SetupResult.destroy()
	end)
	ItFunction("fires when a press pops the pages above its tab", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4 = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.pressTab("Home")
		ExpectFunction(SetupResult3).toEqual({ Enum.AppShellActionType.TapHomePageTab })
		SetupResult4()
		SetupResult.destroy()
	end)
end)
DescribeFunction("ActionTaken after a layout change", function()
	-- upvalues: ItFunction (copy), Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), Tbl (copy), StartAppTelemetryModule (copy), ExpectFunction (copy)
	ItFunction("calls nothing when only the viewport changes after a press", function()
		-- upvalues: Callback (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), Tbl (upval), StartAppTelemetryModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Games" },
			roles = {
				Home = { region = "content" },
				Games = { region = "content" }
			},
			support = { "GameDetails" }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
		table.clear(Tbl)
		local StartAppTelemetryModuleResult: () -> () = StartAppTelemetryModule(AppShellModule)
		AppShellModule.commands.navigate("GameDetails")
		AppShellModule.commands.pressTab("Games")
		AppShellModule.commands.pressTab("Home")
		local list = {
			Enum.AppShellActionType.TapGamePageTab,
			Enum.AppShellActionType.TapHomePageTab
		}
		ExpectFunction(Tbl).toEqual(list)
		local Support = AppShellModule.active(false).regions.support
		CallbackResult2.setViewportSize(Vector2.new(720, 1500))
		CallbackResult2.setViewportSize(Vector2.new(1500, 720))
		ExpectFunction(Support).never.toBeNil()
		ExpectFunction(Tbl).toEqual(list)
		StartAppTelemetryModuleResult()
		AppShellModule.destroy()
	end)
end)
DescribeFunction("ActionTaken for views", function()
	-- upvalues: setup (copy), ShellTestStructureModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function setupSubtabs()
		-- upvalues: setup (upval), ShellTestStructureModule (upval)
		return setup(ShellTestStructureModule({
			initial = "Moments",
			bar = { "Moments", "HomeContainer" },
			containers = {
				HomeContainer = {
					initial = "Home",
					views = {
						{ route = "Home", labelKey = "Feature.Home.Label.ForYou" },
						{ route = "Games", labelKey = "Feature.Home.Label.Charts" },
						{ route = "Campaign", labelKey = "Feature.Home.Label.Join" }
					}
				}
			},
			pages = {}
		}))
	end
	
	ItFunction("keys a view press by the active view; the container tab press lands on the initial view", function()
		-- upvalues: setupSubtabs (copy), ExpectFunction (upval)
		local SetupSubtabsResult, _, SetupSubtabsResult3, SetupSubtabsResult4 = setupSubtabs()
		SetupSubtabsResult.commands.pressTab("HomeContainer")
		ExpectFunction(SetupSubtabsResult3).toEqual({ Enum.AppShellActionType.TapHomePageTab })
		SetupSubtabsResult.commands.pressSubtab("Games")
		ExpectFunction(SetupSubtabsResult3).toEqual({
			Enum.AppShellActionType.TapHomePageTab,
			Enum.AppShellActionType.TapGamePageTab
		})
		SetupSubtabsResult.commands.pressSubtab("Campaign")
		ExpectFunction(#SetupSubtabsResult3).toBe(2)
		SetupSubtabsResult.commands.pressSubtab("Home")
		ExpectFunction(#SetupSubtabsResult3).toBe(3)
		ExpectFunction(SetupSubtabsResult3[3]).toBe(Enum.AppShellActionType.TapHomePageTab)
		SetupSubtabsResult4()
		SetupSubtabsResult.destroy()
	end)
	ItFunction("calls nothing on a re-press, or when a view is reached without a press", function()
		-- upvalues: setupSubtabs (copy), ExpectFunction (upval)
		local SetupSubtabsResult, _, SetupSubtabsResult3, SetupSubtabsResult4 = setupSubtabs()
		SetupSubtabsResult.commands.pressTab("HomeContainer")
		SetupSubtabsResult.commands.pressSubtab("Home")
		SetupSubtabsResult.commands.pressTab("HomeContainer")
		ExpectFunction(#SetupSubtabsResult3).toBe(1)
		SetupSubtabsResult.commands.navigate("Games")
		ExpectFunction(#SetupSubtabsResult3).toBe(1)
		SetupSubtabsResult4()
		SetupSubtabsResult.destroy()
	end)
end)
DescribeFunction("page frame time", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), v1 (ref), List (copy), setup (copy), ExpectFunction (copy)
	ItFunction("sends the frame stats of the page left, under Page_<route>", function()
		-- upvalues: DefaultHostFlagsModule (upval), v1 (upval), List (upval), setup (upval), ExpectFunction (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntIntervalPerformanceTrackerEventStream = 1001
		v1 = {
			RenderStepped = {
				Connect = function(_, p3)
					-- upvalues: List (upval)
					table.insert(List, p3)
					
					return { Disconnect = function() end }
				end
			},
			GetRobloxVersion = function(): string
				return "robloxVersion"
			end,
			GetCoreScriptVersion = function(): string
				return "coreScriptVersion"
			end
		}
		local SetupResult, SetupResult2, _, SetupResult4 = setup(nil, { flags = DefaultHostFlagsModuleResult })
		
		for _ = 1, 3 do
			SetupResult2.advance(0.02)
			
			for _, value in List do
				value()
			end
		end
		SetupResult.commands.navigate("Settings")
		local t = {}
		
		for _, value1 in SetupResult2.recorded.telemetry do
			t[value1.config.eventName] = true
		end
		ExpectFunction(t.IntervalPerformanceTracker_AverageFPS_Page_Home).toBe(true)
		SetupResult4()
		SetupResult.destroy()
		v1 = nil
		table.clear(List)
	end)
end)
DescribeFunction("SwitchedToAppShellFeature", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), List1 (copy)
	ItFunction("tells the engine the page's AppShell feature on the first page and each change of page name", function()
		-- upvalues: setup (upval), ExpectFunction (upval), List1 (upval)
		local SetupResult, _, _, SetupResult4 = setup()
		ExpectFunction(List1).toEqual({ Enum.AppShellFeature.HomePage })
		SetupResult.commands.pressTab("Games")
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.navigate("Settings")
		ExpectFunction(List1).toEqual({
			Enum.AppShellFeature.HomePage,
			Enum.AppShellFeature.GamePage,
			Enum.AppShellFeature.None
		})
		SetupResult4()
		SetupResult.destroy()
	end)
end)