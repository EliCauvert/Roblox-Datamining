local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local PageTelemetryModule = require(Parent.AppTelemetry.Generated.PageTelemetry)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flag = false
Jest.mock(Parent.UniversalAppRoot.UniversalAppRootPatches, function()
	-- upvalues: Flag (ref)
	return table.freeze({
		HomeDebugSubtab = function()
			-- upvalues: Flag (upval)
			return Flag
		end
	})
end)
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(Object)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Object.StatusBarSize.Y)
		local Connection = Object:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: Signal2 (copy), Object (copy)
			Signal2(Object.StatusBarSize.Y)
		end)
		
		return Signal, function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	local config = { bottom = 0, right = 0 }
	
	return function()
		-- upvalues: config (copy)
		return function()
			-- upvalues: config (upval)
			return config
		end, function() end
	end
end)
local _Vector2 = Vector2.new(700, 360)
local config = { leave = Instance.new("BindableEvent"), broadcasts = {} }
local GetServiceFunction = game.GetService
local v1 = nil
local v2 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), GetServiceFunction (copy), v2 (ref), Parent (copy), v1 (ref), _Vector2 (copy), config (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: GetServiceFunction (upval), v2 (upval), Parent (upval), v1 (upval), _Vector2 (upval), config (upval)
		local Service = GetServiceFunction(game, p1)
		
		if p1 == "MessageBusService" then
			v2 = v2 or require(Parent.Dev.MessageBusDev.createFakeMessageBus)()
			
			return v2
		end
		if p1 ~= "GuiService" then
			return Service
		end
		if v1 == nil then
			v1 = require(Parent.Dev.HostDev.withServiceFallback)({
				GetInsetArea = function(): Rect
					-- upvalues: _Vector2 (upval)
					return Rect.new(Vector2.zero, _Vector2)
				end,
				ShowLeaveConfirmation = config.leave.Event,
				BroadcastNotification = function(_, _, p2)
					-- upvalues: config (upval)
					table.insert(config.broadcasts, p2)
				end
			}, Service)
		end
		return v1
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local config1 = { soundManagers = 0, interactionFeedbacks = 0 }
Jest.mock(Parent.SoundManager.createSoundManager, function()
	-- upvalues: Jest (copy), Parent (copy), config1 (copy)
	local RequireActualResult = Jest.requireActual(Parent.SoundManager.createSoundManager)
	
	return function(p1)
		-- upvalues: config1 (upval), RequireActualResult (copy)
		config1.soundManagers += 1
		
		return RequireActualResult(p1)
	end
end)
Jest.mock(Parent.InteractionFeedback.createInteractionFeedback, function()
	-- upvalues: Jest (copy), Parent (copy), config1 (copy)
	local RequireActualResult = Jest.requireActual(Parent.InteractionFeedback.createInteractionFeedback)
	
	return function(p1, p2)
		-- upvalues: config1 (upval), RequireActualResult (copy)
		config1.interactionFeedbacks += 1
		
		return RequireActualResult(p1, p2)
	end
end)
local Callback = nil
Jest.mock(Parent.PageRuntime.createViewModelParent, function()
	-- upvalues: Jest (copy), Parent (copy), Callback (ref)
	local RequireActualResult = Jest.requireActual(Parent.PageRuntime.createViewModelParent)
	
	return function(p1)
		-- upvalues: Callback (upval), RequireActualResult (copy)
		return if Callback then Callback(RequireActualResult, p1) else RequireActualResult(p1)
	end
end)
local Callback1 = nil
Jest.mock(Parent.AppChrome.createScrollAway, function()
	-- upvalues: Jest (copy), Parent (copy), Callback1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.AppChrome.createScrollAway)
	
	return function(p1)
		-- upvalues: Callback1 (upval), RequireActualResult (copy)
		return if Callback1 then Callback1(RequireActualResult, p1) else RequireActualResult(p1)
	end
end)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local GetContentSourcesFunction = require(Parent.SduiBuilder.getContentSources).getContentSources
local GetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).getSduiAppFunctions
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local PagesStringsModule = require(Parent.Pages.PagesStrings)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local PagesTabsModule = require(Parent.Pages.PagesTabs)
local TabsEnabledModule = require(Parent.AppPolicy.tabsEnabled)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local List = {}
AfterEachFunction(function()
	-- upvalues: v2 (ref), List (copy)
	v2 = nil
	
	for i = #List, 1, -1 do
		List[i].destroy()
	end
	table.clear(List)
end)
local Callback2 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function displayOptions()
	-- upvalues: _Vector2 (copy)
	return {
		viewport = _Vector2,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}
end

local config2 = { _FullscreenTestGui = true, _DeviceTestGui = true }

local function _(): number
	-- upvalues: config2 (copy)
	local Count = 0
	
	for _, child in game:GetService("CoreGui"):GetChildren() do
		if config2[child.Name] then
			Count += 1
		end
	end
	return Count
end

local function enabledTabs(p1)
	-- upvalues: PagesTabsModule (copy), TabsEnabledModule (copy), HostFlagsModule (copy), PagesRootModule (copy)
	local EnabledByIdResult = PagesTabsModule.enabledById(TabsEnabledModule(p1.experiments, p1.getDisplayStore().getDevice(false), HostFlagsModule(p1)))
	local List = {}
	
	for _, value in PagesRootModule.createNavigationStructure({
		HomeDebugSubtab = function(): boolean
			return false
		end
	}).bar do
		if EnabledByIdResult[value.id] then
			table.insert(List, value)
		end
	end
	return List
end

local _ = function()
	-- upvalues: PagesStringsModule (copy)
	return table.clone(assert(PagesStringsModule.load("en-us")))
end

local function create()
	-- upvalues: Parent (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), PagesRootModule (copy), PagesStringsModule (copy), List (copy)
	local RuntimeHost = require(Parent.Host.RuntimeHost).getRuntimeHost()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	local AppModule = CreateAppModule({
		registry = PagesRootModule,
		pageStrings = PagesStringsModule
	})
	table.insert(List, AppModule)
	
	return AppModule
end

DescribeFunction("createApp", function()
	-- upvalues: ItFunction (copy), Callback2 (copy), displayOptions (copy), PagesStringsModule (copy), create (copy), ExpectFunction (copy), enabledTabs (copy), Parent (copy), AwaitFontsPreloadedModule (copy), PagesRootModule (copy), CreateAppModule (copy), List (copy), Flag (ref), Callback (ref), Callback1 (ref), DescribeFunction (copy), DeliverSignalsModule (copy), PageTelemetryModule (copy), v2 (ref), config1 (copy), GetSduiAppFunctionsFunction (copy), GetContentSourcesFunction (copy), config2 (copy), config (copy)
	ItFunction("builds the chrome before anything mounts and hands navigation to the host", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), PagesStringsModule (upval), create (upval), ExpectFunction (upval), enabledTabs (upval)
		local CallbackResult = Callback2(displayOptions(), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		local CreateResult = create()
		ExpectFunction(CallbackResult.navigation).toBe(CreateResult.shell.navigation)
		ExpectFunction(CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false).visible).toBe(true)
		ExpectFunction(CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false).titleKey).toBe("CommonUI.Features.Label.Home")
		ExpectFunction(#CreateResult.chrome.navItems(false)).toBe(#enabledTabs(CallbackResult))
		ExpectFunction(CreateResult.chrome.insetsOf(CreateResult.chrome.activeHeaderKey(false))(false).top >= 20).toBe(true)
		ExpectFunction(CreateResult.layout).toBeDefined()
		ExpectFunction(CreateResult.scrollAway).toBeDefined()
	end)
	ItFunction("shows the Home sub-tabs the app policy enables, and a hidden one is a page that stays a route", function()
		-- upvalues: Parent (upval), Callback2 (upval), displayOptions (upval), create (upval), ExpectFunction (upval)
		local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
		Flags.FFlagEnableIsChartsInSubTab = true
		Flags.FFlagSubTabHideChartsForNonArgo = true
		Callback2(displayOptions(), { flags = Flags })
		local CreateResult = create()
		local List = {}
		
		for _, value in CreateResult.shell.visibleSubtabs("HomeContainer") do
			table.insert(List, value.route)
		end
		ExpectFunction(List).toEqual({ "Home" })
		ExpectFunction(CreateResult.shell.navigationStructure.lookup(false).viewContainers.Games).toBeNil()
		local ActiveHeaderKeyResult = CreateResult.chrome.activeHeaderKey(false)
		ExpectFunction(CreateResult.shell.commands.navigate("Games")).toBe(true)
		ExpectFunction(CreateResult.chrome.activeHeaderKey(false)).never.toBe(ActiveHeaderKeyResult)
		ExpectFunction(CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe(CreateResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false).leadingAction)
		local ActiveResult = CreateResult.shell.active(false)
		ExpectFunction(ActiveResult.activePage.name).toBe("Games")
		ExpectFunction(ActiveResult.subtab and ActiveResult.subtab.name).toBe("Home")
	end)
	ItFunction("draws a bar with Back and the Top/Games/People row on the search results route", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), PagesStringsModule (upval), create (upval), ExpectFunction (upval)
		local CallbackResult = Callback2(displayOptions(), {
			localeTables = {
				["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
			}
		})
		local CreateResult = create()
		ExpectFunction(CallbackResult.navigation).toBe(CreateResult.shell.navigation)
		ExpectFunction(CreateResult.shell.commands.navigate("SearchResultsContainer", {
			searchKeyword = "obby",
			searchUuid = "u",
			searchType = "TopResults",
			globalSessionId = "g",
			topResultsSearchUuid = "t",
			gamesSearchUuid = "ga",
			playersSearchUuid = "p",
			subtab = "SearchPage"
		})).toBe(true)
		local ActiveHeaderKeyResult = CreateResult.chrome.activeHeaderKey(false)
		local v3 = CreateResult.chrome.headerBarOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v3.visible).toBe(true)
		ExpectFunction(v3.leadingAction).toBe("back")
		ExpectFunction(CreateResult.shell.active(false).activePage.name).toBe("SearchPage")
		ExpectFunction(CreateResult.chrome.insetsOf(ActiveHeaderKeyResult)(false).subtab > 0).toBe(true)
	end)
	ItFunction("shows a sub-tab whose id the app policy's map does not name", function()
		-- upvalues: Parent (upval), Callback2 (upval), displayOptions (upval), AwaitFontsPreloadedModule (upval), PagesRootModule (upval), CreateAppModule (upval), PagesStringsModule (upval), List (upval), ExpectFunction (upval)
		local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
		Flags.FFlagEnableIsChartsInSubTab = true
		Flags.FFlagSubTabHideChartsForNonArgo = true
		local CallbackResult = Callback2(displayOptions(), { flags = Flags })
		AwaitFontsPreloadedModule(CallbackResult.getDisplayStore(), CallbackResult)
		local AppModule = CreateAppModule({
			registry = {
				create = PagesRootModule.create,
				createNavigationStructure = function(p2)
					-- upvalues: PagesRootModule (upval)
					local NavigationStructure = PagesRootModule.createNavigationStructure(p2)
					local HomeContainer = NavigationStructure.containers.HomeContainer
					local Copy = table.clone(HomeContainer.subtabs)
					table.insert(Copy, {
						id = "debugSettings",
						route = "DebugSettings",
						labelKey = "LuaAppsNext.DebugSettings.Title"
					})
					NavigationStructure.containers.HomeContainer = { subtabs = Copy, initial = HomeContainer.initial }
					
					return NavigationStructure
				end
			},
			pageStrings = PagesStringsModule
		})
		table.insert(List, AppModule)
		local List1 = {}
		
		for _, value in AppModule.shell.visibleSubtabs("HomeContainer") do
			table.insert(List1, value.route)
		end
		ExpectFunction(List1).toEqual({ "Home", "DebugSettings" })
	end)
	ItFunction("lists a sub-tab a patch adds only while its patch is on, through createApp's registry call", function()
		-- upvalues: Parent (upval), Callback2 (upval), displayOptions (upval), AwaitFontsPreloadedModule (upval), Flag (upval), CreateAppModule (upval), PagesRootModule (upval), PagesStringsModule (upval), List (upval), ExpectFunction (upval)
		for _, value in { false, true } do
			local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
			Flags.FFlagEnableIsChartsInSubTab = true
			Flags.FFlagSubTabHideChartsForNonArgo = true
			local CallbackResult = Callback2(displayOptions(), { flags = Flags })
			AwaitFontsPreloadedModule(CallbackResult.getDisplayStore(), CallbackResult)
			Flag = value
			local AppModule = CreateAppModule({
				registry = PagesRootModule,
				pageStrings = PagesStringsModule
			})
			table.insert(List, AppModule)
			local List1 = {}
			
			for _, value1 in AppModule.shell.visibleSubtabs("HomeContainer") do
				table.insert(List1, value1.route)
			end
			Flag = false
			ExpectFunction(table.find(List1, "DebugSettings") ~= nil).toBe(value)
		end
	end)
	ItFunction("owns the ViewModel tree's app root (the app chrome's ViewModels) and disposes it on destroy", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), Parent (upval), CreateAppModule (upval), PagesRootModule (upval), PagesStringsModule (upval), ExpectFunction (upval)
		Callback2((displayOptions()))
		local APPVIEWMODELROOTModule = require(Parent.PageRuntime.APP_VIEW_MODEL_ROOT)
		local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
		local AppModule = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		local RootsFunction = GetFunction().roots
		ExpectFunction(RootsFunction()[APPVIEWMODELROOTModule]).never.toBeNil()
		AppModule.destroy()
		ExpectFunction(RootsFunction()[APPVIEWMODELROOTModule]).toBeNil()
	end)
	ItFunction("attaches a header key's chrome ViewModels only while it owns the live bar and that bar shows at all", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), Callback (upval), Callback1 (upval), create (upval), ExpectFunction (upval)
		Callback2((displayOptions()))
		local Attached = nil
		local t = {}
		
		Callback = function(Callback, p2)
			-- upvalues: Attached (ref)
			local CallbackResult, CallbackResult2 = Callback(p2)
			local Copy = table.clone(CallbackResult)
			
			function Copy.createChildren(p3, p4)
				-- upvalues: Attached (upval), CallbackResult (copy)
				local Definition = p4.definition
				
				if type(Definition) ~= "table" or Definition.name ~= "HeaderBar" and (Definition.name ~= "NavigationBar" and (Definition.name ~= "NavigationRail" and Definition.name ~= "StudioCta")) then
					Attached = p4.attached
				end
				return CallbackResult.createChildren(p3, p4)
			end
			
			return Copy, CallbackResult2
		end
		
		Callback1 = function(Callback, p2)
			-- upvalues: t (copy)
			local CallbackResult = Callback(p2)
			
			function CallbackResult.headerRatioOf(p3)
				-- upvalues: t (upval)
				return function()
					-- upvalues: t (upval), p3 (copy)
					return t[p3] or 1
				end
			end
			
			return CallbackResult
		end
		
		local CreateResult = create()
		Callback = nil
		Callback1 = nil
		local Callback3 = Attached
		local ActiveHeaderKeyResult = CreateResult.chrome.activeHeaderKey(false)
		ExpectFunction(Callback3(ActiveHeaderKeyResult, false)).toBe(true)
		t[ActiveHeaderKeyResult] = 0
		ExpectFunction(Callback3(ActiveHeaderKeyResult, false)).toBe(false)
		t[ActiveHeaderKeyResult] = 0.5
		ExpectFunction(Callback3(ActiveHeaderKeyResult, false)).toBe(true)
		CreateResult.shell.commands.navigate("GamesList", { sortId = "sample" })
		local ActiveHeaderKeyResult1 = CreateResult.chrome.activeHeaderKey(false)
		ExpectFunction(Callback3(ActiveHeaderKeyResult, false)).toBe(false)
		ExpectFunction(Callback3(ActiveHeaderKeyResult1, false)).toBe(true)
	end)
	DescribeFunction("a pushed page's top bar", function()
		-- upvalues: ItFunction (upval), Callback2 (upval), displayOptions (upval), create (upval), ExpectFunction (upval), PagesStringsModule (upval), DeliverSignalsModule (upval)
		local function pushedBar(p2)
			p2.shell.commands.navigate("GamesList", { sortId = "sample" })
			
			return p2.chrome.headerBarOf(p2.chrome.activeHeaderKey(false))(false)
		end
		
		ItFunction("is titled by the policy, and shows Search only under the SearchBar policy", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), pushedBar (copy), create (upval), ExpectFunction (upval)
			Callback2((displayOptions()))
			local PushedBarResult = pushedBar((create()))
			ExpectFunction(PushedBarResult.titleKey).toBe("CommonUI.Features.Label.Charts")
			ExpectFunction(table.find(PushedBarResult.actions, "search")).toBeNil()
			Callback2(displayOptions(), {
				policies = { GamesPageCreationCenterTitle = true, SearchBar = true }
			})
			local PushedBarResult1 = pushedBar((create()))
			ExpectFunction(PushedBarResult1.titleKey).toBe("CommonUI.Features.Label.CreationCenter")
			ExpectFunction(table.find(PushedBarResult1.actions, "search")).never.toBeNil()
			ExpectFunction(table.find(PushedBarResult1.actions, "buyRobux")).never.toBeNil()
		end)
		ItFunction("follows a policy write in its title and Search, and keeps the tab set", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), PagesStringsModule (upval), create (upval), pushedBar (copy), ExpectFunction (upval)
			local CallbackResult = Callback2(displayOptions(), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { CanSeeChatTab2 = true }
			})
			local CreateResult = create()
			local Count = #CreateResult.chrome.navItems(false)
			local PushedBarResult = pushedBar(CreateResult)
			ExpectFunction(PushedBarResult.titleKey).toBe("CommonUI.Features.Label.Charts")
			ExpectFunction(table.find(PushedBarResult.actions, "search")).toBeNil()
			CallbackResult.set.policies({ GamesPageCreationCenterTitle = true, SearchBar = true })
			local v3 = CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false)
			ExpectFunction(v3.titleKey).toBe("CommonUI.Features.Label.CreationCenter")
			ExpectFunction(table.find(v3.actions, "search")).never.toBeNil()
			ExpectFunction(#CreateResult.chrome.navItems(false)).toBe(Count)
		end)
		ItFunction("follows sign-in in its tab set: the signed-in user's policy at the move, not a later write", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), PagesStringsModule (upval), create (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback2(displayOptions(), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				},
				policies = { CanSeeChatTab2 = false }
			})
			CallbackResult.set.identity(nil, "signedOut")
			local CreateResult = create()
			local Count = #CreateResult.chrome.navItems(false)
			CallbackResult.set.identity(1, "signedIn")
			DeliverSignalsModule()
			ExpectFunction(#CreateResult.chrome.navItems(false)).toBe(Count)
			CallbackResult.set.policyUserId(1, { CanSeeChatTab2 = true })
			DeliverSignalsModule()
			ExpectFunction(#CreateResult.chrome.navItems(false)).toBe(Count + 1)
			CallbackResult.set.policies({ CanSeeChatTab2 = false })
			DeliverSignalsModule()
			ExpectFunction(#CreateResult.chrome.navItems(false)).toBe(Count + 1)
		end)
		ItFunction("builds the Studio CTA item when ShowStudioCTA turns on mid-session and drops it when it turns off", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), PagesStringsModule (upval), create (upval), ExpectFunction (upval)
			local CallbackResult = Callback2(displayOptions(), {
				localeTables = {
					["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
				}
			})
			local CreateResult = create()
			ExpectFunction(CreateResult.chromeViewModels.studioCta(false)).toBeNil()
			CallbackResult.set.policies({ ShowStudioCTA = true })
			task.wait()
			ExpectFunction(CreateResult.chrome.navigationContributions(false).hasTrailing).toBe(true)
			ExpectFunction(CreateResult.chromeViewModels.studioCta(false)).never.toBeNil()
			CallbackResult.set.policies({ ShowStudioCTA = false })
			task.wait()
			ExpectFunction(CreateResult.chromeViewModels.studioCta(false)).toBeNil()
		end)
		ItFunction("has Back and no split-pane button on a window that cannot split", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), pushedBar (copy), create (upval), ExpectFunction (upval)
			Callback2(displayOptions(), { policies = { Notifications = true } })
			local PushedBarResult = pushedBar((create()))
			ExpectFunction(PushedBarResult.leadingAction).toBe("back")
			ExpectFunction(table.find(PushedBarResult.actions, "notifications")).never.toBeNil()
			ExpectFunction(table.find(PushedBarResult.actions, "splitPane")).toBeNil()
		end)
		ItFunction("has no split-pane button on a wide window while the app has no support content", function()
			-- upvalues: displayOptions (upval), Callback2 (upval), create (upval), ExpectFunction (upval)
			local DisplayOptionsResult = displayOptions()
			DisplayOptionsResult.viewport = Vector2.new(1000, 600)
			Callback2(DisplayOptionsResult)
			local CreateResult = create()
			ExpectFunction(CreateResult.shell.layoutMode.splitAvailable(false)).toBe(true)
			CreateResult.shell.layoutMode.setSupportPaneMode("collapsed")
			ExpectFunction(table.find(CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false).actions, "splitPane")).toBeNil()
			CreateResult.shell.layoutMode.setSupportPaneMode("normal")
			ExpectFunction(table.find(CreateResult.chrome.headerBarOf(CreateResult.chrome.activeHeaderKey(false))(false).actions, "splitPane")).toBeNil()
		end)
	end)
	ItFunction("gives the host the analytics route's names, root first, following a pushed page", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), create (upval), ExpectFunction (upval)
		local CallbackResult = Callback2((displayOptions()))
		local CreateResult = create()
		local Callback = assert(CreateResult.analyticsRoute)
		
		local function namesOf()
			-- upvalues: Callback (copy)
			local List = {}
			
			for _, value in Callback(false) do
				table.insert(List, value.identity.name)
			end
			return List
		end
		
		local AnalyticsRouteNamesResult = CallbackResult.navigation.analyticsRouteNames(false)
		ExpectFunction(#AnalyticsRouteNamesResult).toBe(1)
		ExpectFunction(AnalyticsRouteNamesResult).toEqual((namesOf()))
		CreateResult.shell.commands.navigate("GamesList", { sortId = "sample" })
		local AnalyticsRouteNamesResult1 = CallbackResult.navigation.analyticsRouteNames(false)
		ExpectFunction(#AnalyticsRouteNamesResult1).toBe(2)
		ExpectFunction(AnalyticsRouteNamesResult1[1]).toBe(AnalyticsRouteNamesResult[1])
		ExpectFunction(AnalyticsRouteNamesResult1).toEqual((namesOf()))
	end)
	ItFunction("starts the page analytics: the launch page's luaPageLoad and its heartbeat", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), create (upval), ExpectFunction (upval), PageTelemetryModule (upval)
		local CallbackResult = Callback2((displayOptions()))
		create()
		CallbackResult.advance(3)
		local EventNames = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toContain(PageTelemetryModule.eventNames.luaPageLoad)
		ExpectFunction(EventNames).toContain(PageTelemetryModule.eventNames.pageHeartbeat)
	end)
	ItFunction("starts the ToastNotification protocol on mount and stops it on destroy", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), create (upval), v2 (upval), ExpectFunction (upval)
		Callback2((displayOptions()))
		local CreateResult = create()
		local MessageBusService = v2
		ExpectFunction(#MessageBusService.publishedTo((MessageBusService:GetMessageId("ToastNotifications", "initializeToastNotifications")))).toBe(1)
		CreateResult.destroy()
		MessageBusService:Publish(MessageBusService:GetMessageId("ToastNotifications", "displayToastNotification"), { content = { id = "x" } })
		MessageBusService.flush()
		ExpectFunction(#MessageBusService.published).toBe(2)
	end)
	DescribeFunction("the Squads party data layer", function()
		-- upvalues: Parent (upval), Callback2 (upval), displayOptions (upval), DeliverSignalsModule (upval), ItFunction (upval), create (upval), v2 (upval), ExpectFunction (upval)
		local function inviteBody(State)
			return {
				createdAtTime = "2024-01-01T00:00:00Z",
				experienceInviteId = "invite-1",
				inviterId = 7,
				membershipEntityId = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
				totalSpots = 6,
				spotsTaken = 2,
				versionId = 1,
				experienceDetail = { placeId = 1818, gameInstanceId = "instance-1" },
				state = State,
				votes = {
					{
						userId = 1,
						voteIdentifier = "device-1",
						voteType = "Accept"
					}
				}
			}
		end
		
		local function installSquadHost(State)
			-- upvalues: Parent (upval), Callback2 (upval), displayOptions (upval), inviteBody (copy)
			local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
			Flags.isSquadEnabled = true
			Flags.FFlagEnablePrivatePartyAcceptInvite = true
			local CallbackResult = Callback2(displayOptions(), { flags = Flags })
			CallbackResult.set.userId(1)
			CallbackResult.storageValues.BrowserTrackerId = "device-1"
			CallbackResult.storageValues.ActivePartyId = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa"
			local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
			CallbackResult.respond(function(p2)
				-- upvalues: inviteBody (upval), State (copy), EncodeJsonModule (copy)
				return {
					ok = true,
					status = 200,
					body = EncodeJsonModule(if string.find(p2.url, "platform-chat-api/v1/metadata", 1, true) then { isChatEnabled = true } elseif string.find(p2.url, "active-status", 1, true) then {
						groupUp = {
							groupUpId = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
							initiatorId = 1,
							createdAtTime = "2024-01-01T00:00:00Z",
							updatedAtTime = "2024-01-01T00:00:10Z",
							parentChannelId = "channel-1",
							members = { { userId = 1 }, { userId = 7 } },
							invitees = {}
						}
					} elseif string.find(p2.url, "get-experience-invite-status", 1, true) then inviteBody(State) else {}),
					headers = {}
				}
			end)
			
			return CallbackResult
		end
		
		local function _(p2, p3)
			-- upvalues: DeliverSignalsModule (upval)
			p2.advance(p3)
			DeliverSignalsModule()
		end
		
		local function receiveInviteToast(MessageBusService)
			-- upvalues: Parent (upval), DeliverSignalsModule (upval)
			MessageBusService:Publish(MessageBusService:GetMessageId("ToastNotifications", "displayToastNotification"), {
				notificationId = "notification-1",
				notificationType = "SquadExperienceInvitation",
				lifecycleData = require(Parent.HttpClient.encodeJson)({
					experienceInviteId = "invite-1",
					membershipEntityId = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa",
					isInviter = false
				})
			})
			MessageBusService.flush()
			DeliverSignalsModule()
		end
		
		ItFunction("hands the app's toast API to the party data layer", function()
			-- upvalues: installSquadHost (copy), create (upval), v2 (upval), receiveInviteToast (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
			local Active = installSquadHost("Active")
			local CreateResult = create()
			local MessageBusService = v2
			receiveInviteToast(MessageBusService)
			Active.advance(4.5)
			DeliverSignalsModule()
			MessageBusService.flush()
			local PublishedToResult = MessageBusService.publishedTo(MessageBusService:GetMessageId("ToastNotifications", "updateToastNotificationState"))
			ExpectFunction(PublishedToResult[#PublishedToResult]).toEqual({ notificationId = "notification-1", stateName = "waiting" })
			CreateResult.destroy()
		end)
		ItFunction("launches an accepted invite through host.launchExperience", function()
			-- upvalues: installSquadHost (copy), create (upval), v2 (upval), receiveInviteToast (copy), DeliverSignalsModule (upval), ExpectFunction (upval)
			local ReservationSuccessful = installSquadHost("ReservationSuccessful")
			local CreateResult = create()
			receiveInviteToast(v2)
			ReservationSuccessful.advance(4.5)
			DeliverSignalsModule()
			ReservationSuccessful.advance(1.5)
			DeliverSignalsModule()
			local List = {}
			
			for _, call in ReservationSuccessful.calls do
				if call.hostInterface == "launch" then
					table.insert(List, call.arguments)
				end
			end
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1][1]).toBe(1818)
			local Entry = List[1][2]
			ExpectFunction(Entry.gameInstanceId).toBe("instance-1")
			ExpectFunction(Entry.isPrivateServer).toBe(false)
			ExpectFunction(Entry.joinAttemptOrigin).toBe("SquadExperienceInviteFromUA")
			ExpectFunction((type(Entry.joinAttemptId))).toBe("string")
			CreateResult.destroy()
		end)
	end)
	ItFunction("registers the app's SDUI types first, at app start, before any page fetch", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), CreateAppModule (upval), PagesRootModule (upval), PagesStringsModule (upval), List (upval), ExpectFunction (upval)
		local CallbackResult = Callback2((displayOptions()))
		local Count = 0
		CallbackResult.respond(function(_)
			-- upvalues: Count (ref)
			Count += 1
			
			return { ok = false, status = 503, body = "", headers = {} }
		end)
		local v3 = nil
		table.insert(List, (CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule,
			sduiRegistrations = function()
				-- upvalues: v3 (ref), Count (ref)
				v3 = Count
			end
		})))
		ExpectFunction(v3).toBe(0)
	end)
	ItFunction("installs SDUI on the first read, once: Home, the launch page, is an SDUI page and reads it as it is built", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), config1 (upval), create (upval), ExpectFunction (upval), GetSduiAppFunctionsFunction (upval), GetContentSourcesFunction (upval)
		Callback2((displayOptions()))
		config1.soundManagers = 0
		config1.interactionFeedbacks = 0
		create()
		ExpectFunction(config1.soundManagers).toBe(1)
		ExpectFunction(config1.interactionFeedbacks).toBe(1)
		GetSduiAppFunctionsFunction()
		GetSduiAppFunctionsFunction()
		GetContentSourcesFunction()
		ExpectFunction(config1.soundManagers).toBe(1)
		ExpectFunction(config1.interactionFeedbacks).toBe(1)
	end)
	DescribeFunction("the launch template pre-warm", function()
		-- upvalues: Parent (upval), ItFunction (upval), Callback2 (upval), displayOptions (upval), create (upval), ExpectFunction (upval), DeliverSignalsModule (upval), List (upval)
		local SduiProtoModule = require(Parent.SduiPage.sduiProto)
		local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
		local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
		
		local function templatesBody(): string
			-- upvalues: ServiceContractsProtoModule (copy)
			return buffer.tostring(ServiceContractsProtoModule.apppageplatform.templates.template_api_messages.GetTemplatesResponse.jsonDecode({
				templates = {
					["charts-warm-1"] = {
						roblox_component = "ChartsHeader",
						template = {
							text = {
								shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
								props = {}
							}
						}
					}
				},
				component_mappings = {
					{
						display_location = "DISPLAY_LOCATION_CHARTS",
						roblox_component_to_template_id = { ChartsHeader = "charts-warm-1" }
					}
				}
			}):encode())
		end
		
		local function sentTo(p2, Pattern, p3, p4)
			-- upvalues: SduiProtoModule (copy)
			local ResolveMessageResult = SduiProtoModule.resolveMessage(p3, p4)
			local DecodeResults = {}
			
			for _, call in p2.calls do
				if call.hostInterface == "transport" and string.find(call.arguments[1].url, Pattern, 1, true) then
					table.insert(DecodeResults, ResolveMessageResult.decode(buffer.fromstring(call.arguments[1].body)))
				end
			end
			return DecodeResults
		end
		
		local function _(p5)
			-- upvalues: sentTo (copy)
			return (sentTo(p5, "/landing-page-api/v1/templates", "apppageplatform.templates.template_api_messages", "GetTemplatesRequest"))
		end
		
		ItFunction("sends one Template API request for the listed surfaces once the app is interactive, and none after destroy", function()
			-- upvalues: Callback2 (upval), displayOptions (upval), templatesBody (copy), create (upval), ExpectFunction (upval), sentTo (copy), DeliverSignalsModule (upval), GetSduiTemplateStoreModule (copy), List (upval)
			local CallbackResult = Callback2((displayOptions()))
			CallbackResult.respond(function(p5)
				-- upvalues: templatesBody (upval)
				return if string.find(p5.url, "/landing-page-api/v1/templates", 1, true) then {
					ok = true,
					status = 200,
					body = templatesBody(),
					headers = {}
				} else { ok = false, status = 503, body = "", headers = {} }
			end)
			local CreateResult = create()
			ExpectFunction(#sentTo(CallbackResult, "/landing-page-api/v1/templates", "apppageplatform.templates.template_api_messages", "GetTemplatesRequest")).toBe(0)
			CreateResult.shell.reportSettled(CreateResult.shell.active(false).activePage.key)
			DeliverSignalsModule()
			ExpectFunction(CreateResult.shell.isInteractive(false)).toBe(true)
			local Templates = sentTo(CallbackResult, "/landing-page-api/v1/templates", "apppageplatform.templates.template_api_messages", "GetTemplatesRequest")
			ExpectFunction(#Templates).toBe(1)
			ExpectFunction(Templates[1].display_locations).toEqual({ "DISPLAY_LOCATION_CHARTS" })
			ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("Games")).toEqual({ ChartsHeader = "charts-warm-1" })
			CreateResult.shell.commands.pressTab("Games")
			DeliverSignalsModule()
			local ChartsPage = sentTo(CallbackResult, "/charts-api/v1/charts-page", "apppageplatform.charts.charts_page", "GetChartsPageRequest")
			ExpectFunction(#ChartsPage >= 1).toBe(true)
			ExpectFunction(ChartsPage[1].cached_roblox_component_to_template_id).toEqual({ ChartsHeader = "charts-warm-1" })
			CreateResult.destroy()
			table.clear(List)
			CallbackResult.set.identity(nil, "signedOut")
			CallbackResult.set.identity(2, "signedIn")
			DeliverSignalsModule()
			ExpectFunction(#sentTo(CallbackResult, "/landing-page-api/v1/templates", "apppageplatform.templates.template_api_messages", "GetTemplatesRequest")).toBe(1)
		end)
	end)
	ItFunction("removes the safe area's CoreGui probe ScreenGuis on destroy", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), config2 (upval), CreateAppModule (upval), PagesRootModule (upval), PagesStringsModule (upval), ExpectFunction (upval)
		Callback2((displayOptions()))
		local Count = 0
		
		for _, child in game:GetService("CoreGui"):GetChildren() do
			if config2[child.Name] then
				Count += 1
			end
		end
		local AppModule = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		local Count1 = 0
		
		for _, child1 in game:GetService("CoreGui"):GetChildren() do
			if config2[child1.Name] then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(Count + 2)
		AppModule.destroy()
		local Count2 = 0
		
		for _, child2 in game:GetService("CoreGui"):GetChildren() do
			if config2[child2.Name] then
				Count2 += 1
			end
		end
		ExpectFunction(Count2).toBe(Count)
	end)
	ItFunction("binds system back: unconsumed at the root it broadcasts, destroy unbinds", function()
		-- upvalues: Callback2 (upval), displayOptions (upval), CreateAppModule (upval), PagesRootModule (upval), PagesStringsModule (upval), config (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
		Callback2((displayOptions()))
		local AppModule = CreateAppModule({
			registry = PagesRootModule,
			pageStrings = PagesStringsModule
		})
		table.clear(config.broadcasts)
		config.leave:Fire()
		DeliverSignalsModule()
		ExpectFunction(config.broadcasts).toEqual({ 7 })
		AppModule.destroy()
		config.leave:Fire()
		DeliverSignalsModule()
		ExpectFunction(config.broadcasts).toEqual({ 7 })
	end)
end)