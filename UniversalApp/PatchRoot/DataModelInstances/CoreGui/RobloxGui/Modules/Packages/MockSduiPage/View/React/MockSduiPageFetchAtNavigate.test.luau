local MockSduiPage = script:FindFirstAncestor("MockSduiPage")
local Parent = MockSduiPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule()
end

local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local DevPagesRootModule = require(Parent.DevPages.DevPagesRoot)
local DevPagesSubtabsModule = require(Parent.DevPages.DevPagesSubtabs)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local DevPagesStringsModule = require(Parent.DevPages.DevPagesStrings)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local ReactResult = require(MockSduiPage.MockSduiPage).react()
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
DescribeFunction("MockSduiPage fetch at navigate", function()
	-- upvalues: ItFunction (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), RecordedFixturesModule (copy), Parent (copy), Jest (copy), SetRuntimeHostFunction (copy), InstallAppSduiModule (copy), DevPagesRootModule (copy), CreateAppShellModule (copy), DevPagesSubtabsModule (copy), ExpectFunction (copy), List (copy), Callback (copy), MockSduiPage (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), GetSduiLoadTimerFunction (copy), GetLocalizationStoreFunction (copy), DevPagesStringsModule (copy), CreateTestDisplayStoreModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), AppShellRootModule (copy), ActFunction (copy)
	ItFunction("SHOULD send the page's request at navigate, and the mount SHOULD render it without sending again", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), Flags (upval), RecordedFixturesModule (upval), Parent (upval), Jest (upval), SetRuntimeHostFunction (upval), InstallAppSduiModule (upval), DevPagesRootModule (upval), CreateAppShellModule (upval), DevPagesSubtabsModule (upval), ExpectFunction (upval), List (upval), Callback (upval), MockSduiPage (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			flags = Flags,
			fixtures = RecordedFixturesModule(require(Parent.DevPages.DevPages))
		})
		local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local _ = InstallAppSduiModule()
		local AppShellModule = CreateAppShellModule({
			registry = DevPagesRootModule.create(),
			navigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches),
			display = TestRobloxAppHostModule.getDisplayStore()
		})
		AppShellModule.navigation.navigate("MockSduiPage")
		ExpectFunction(#Request.mock.calls).toBe(1)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
			overlayGui = ScreenGui,
			preferences = { reducedMotion = true }
		}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				Page = Callback(require(MockSduiPage.MockSduiPage)).element(ReactResult)
			})
		})).queryByText("Set greeting")).never.toBeNil()
		ExpectFunction(#Request.mock.calls).toBe(1)
		AppShellModule.destroy()
	end)
	
	local function boot()
		-- upvalues: CreateTestRobloxAppHostModule (upval), Flags (upval), RecordedFixturesModule (upval), Parent (upval), GetSduiLoadTimerFunction (upval), List (upval), SetRuntimeHostFunction (upval), GetLocalizationStoreFunction (upval), DevPagesStringsModule (upval), InstallAppSduiModule (upval), DevPagesRootModule (upval), CreateTestDisplayStoreModule (upval), CreateAppShellModule (upval), DevPagesSubtabsModule (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), AppShellRootModule (upval), ActFunction (upval)
		local Now = 100
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			flags = Flags,
			fixtures = RecordedFixturesModule(require(Parent.DevPages.DevPages))
		})
		TestRobloxAppHostModule.clock = {
			now = function()
				-- upvalues: Now (ref)
				return Now
			end,
			delay = TestRobloxAppHostModule.clock.delay
		}
		local Sent = {}
		local RequestFunction = TestRobloxAppHostModule.transport.request
		
		function TestRobloxAppHostModule.transport.request(p1, p2)
			-- upvalues: Sent (copy), RequestFunction (copy)
			table.insert(Sent, (string.gsub(p1.url, "^%a+://[^/]*", "")))
			
			return RequestFunction(p1, p2)
		end
		
		local List1 = {}
		local SduiLoadTimer = GetSduiLoadTimerFunction()
		local Report = SduiLoadTimer.report
		
		function SduiLoadTimer.report(Surface, _, Record)
			-- upvalues: List1 (copy)
			table.insert(List1, { surface = Surface, record = Record })
		end
		
		table.insert(List, function()
			-- upvalues: SduiLoadTimer (copy), Report (copy)
			SduiLoadTimer.report = Report
		end)
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		GetLocalizationStoreFunction().registerSource("pages", DevPagesStringsModule.load)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local _ = InstallAppSduiModule()
		local NewDevPagesRoot = DevPagesRootModule.create()
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(390, 844) })
		
		function TestRobloxAppHostModule.getDisplayStore()
			-- upvalues: TestDisplayStoreModule (copy)
			return TestDisplayStoreModule
		end
		
		local AppShellModule = CreateAppShellModule({
			registry = NewDevPagesRoot,
			navigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches),
			display = TestDisplayStoreModule
		})
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = TestDisplayStoreModule,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		
		return {
			shell = AppShellModule,
			registry = NewDevPagesRoot,
			result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
				overlayGui = ScreenGui,
				preferences = { reducedMotion = true }
			}, {
				Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
					Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule })
				})
			})),
			overlay = ReactTestingLibraryModule.within(ScreenGui),
			destroy = function()
				-- upvalues: AppShellModule (copy), ScreenGui (copy)
				AppShellModule.destroy()
				ScreenGui:Destroy()
			end,
			sent = Sent,
			recordsOf = function(Surface)
				-- upvalues: List1 (copy)
				local List = {}
				
				for _, value in List1 do
					if value.surface == Surface then
						table.insert(List, value.record)
					end
				end
				return List
			end,
			navigate = function(Initial, p1)
				-- upvalues: ActFunction (upval), AppShellModule (copy)
				ActFunction(function()
					-- upvalues: AppShellModule (upval), Initial (copy), p1 (copy)
					AppShellModule.navigation.navigate(Initial, p1)
				end)
			end,
			setNow = function(Value)
				-- upvalues: Now (ref)
				Now = Value
			end
		}
	end
	
	ItFunction("SHOULD time a page mounted in its entry on the navigate timer: one send, one record", function()
		-- upvalues: boot (copy), ExpectFunction (upval)
		local BootResult = boot()
		BootResult.navigate("MockSduiPage")
		ExpectFunction(BootResult.result.queryAllByText("Set greeting")[1]).never.toBeNil()
		ExpectFunction(#BootResult.sent).toBe(1)
		local MockSduiPage = BootResult.recordsOf("MockSduiPage")
		ExpectFunction(#MockSduiPage).toBe(1)
		ExpectFunction(MockSduiPage[1].startSource).toBe("navigate")
		BootResult.destroy()
	end)
	ItFunction("SHOULD send per data key, the mount joining its key's send, and re-time a new key", function()
		-- upvalues: boot (copy), ExpectFunction (upval)
		local BootResult = boot()
		BootResult.navigate("MockSduiPage", { id = "7" })
		ExpectFunction(BootResult.result.queryAllByText("Set greeting")[1]).never.toBeNil()
		ExpectFunction(#BootResult.sent).toBe(1)
		BootResult.navigate("MockSduiPage", { id = "8" })
		ExpectFunction(#BootResult.sent).toBe(2)
		
		for _, value in { "MockSduiPage-7", "MockSduiPage-8" } do
			local RecordsOfResult = BootResult.recordsOf(value)
			ExpectFunction(#RecordsOfResult).toBe(1)
			ExpectFunction(RecordsOfResult[1].startSource).toBe("navigate")
		end
		BootResult.destroy()
	end)
	ItFunction("SHOULD time each navigate back to the open page: from the cache, then refetched once its data is stale", function()
		-- upvalues: boot (copy), GetSduiLoadTimerFunction (upval), ExpectFunction (upval)
		local BootResult = boot()
		local SduiRequestStatus = GetSduiLoadTimerFunction().SduiRequestStatus
		BootResult.navigate("MockSduiPage")
		BootResult.navigate("MockPageDetail")
		BootResult.setNow(110)
		BootResult.navigate("MockSduiPage")
		ExpectFunction(#BootResult.sent).toBe(1)
		local MockSduiPage = BootResult.recordsOf("MockSduiPage")
		ExpectFunction(#MockSduiPage).toBe(2)
		ExpectFunction(MockSduiPage[2].startSource).toBe("navigate")
		ExpectFunction(MockSduiPage[2].startTime).toBe(110)
		ExpectFunction(MockSduiPage[2].values.requestStatus).toBe(SduiRequestStatus.LoadedFromCache)
		BootResult.navigate("MockPageDetail")
		BootResult.setNow(3710)
		BootResult.navigate("MockSduiPage")
		ExpectFunction(#BootResult.sent).toBe(2)
		local MockSduiPage1 = BootResult.recordsOf("MockSduiPage")
		ExpectFunction(#MockSduiPage1).toBe(3)
		ExpectFunction(MockSduiPage1[3].values.requestStatus).toBe(SduiRequestStatus.LoadedFromNetwork)
		BootResult.destroy()
	end)
	ItFunction("SHOULD send a Sheet's request at its request, and its mount SHOULD send nothing more", function()
		-- upvalues: boot (copy), ExpectFunction (upval)
		local BootResult = boot()
		BootResult.navigate("MockSduiSheet")
		ExpectFunction(#BootResult.sent).toBe(1)
		ExpectFunction(BootResult.overlay.queryAllByText("Set greeting")[1]).never.toBeNil()
		ExpectFunction(#BootResult.sent).toBe(1)
		local MockSduiSheet = BootResult.recordsOf("MockSduiSheet")
		ExpectFunction(#MockSduiSheet).toBe(1)
		ExpectFunction(MockSduiSheet[1].startSource).toBe("navigate")
		BootResult.destroy()
	end)
	ItFunction("SHOULD send a waiting Sheet's request at its request and time it from there when it shows", function()
		-- upvalues: boot (copy), ExpectFunction (upval), ActFunction (upval)
		local BootResult = boot()
		BootResult.navigate("MockBottomSheet")
		BootResult.setNow(110)
		BootResult.navigate("MockSduiSheet")
		ExpectFunction(#BootResult.sent).toBe(1)
		ExpectFunction(BootResult.overlay.queryAllByText("Set greeting")[1]).toBeNil()
		BootResult.setNow(115)
		ActFunction(function()
			-- upvalues: BootResult (copy)
			BootResult.shell.navigation.goBack()
		end)
		ExpectFunction(BootResult.overlay.queryAllByText("Set greeting")[1]).never.toBeNil()
		ExpectFunction(#BootResult.sent).toBe(1)
		local MockSduiSheet = BootResult.recordsOf("MockSduiSheet")
		ExpectFunction(#MockSduiSheet).toBe(1)
		ExpectFunction(MockSduiSheet[1].startTime).toBe(110)
		BootResult.destroy()
	end)
	ItFunction("SHOULD report no record for a waiting Sheet dropped before it shows", function()
		-- upvalues: boot (copy), ExpectFunction (upval)
		local BootResult = boot()
		BootResult.navigate("MockBottomSheet")
		BootResult.navigate("MockSduiSheet")
		ExpectFunction(#BootResult.sent).toBe(1)
		BootResult.navigate(BootResult.shell.navigationStructure.structure(false).initial)
		BootResult.destroy()
		ExpectFunction(#BootResult.recordsOf("MockSduiSheet")).toBe(0)
	end)
end)