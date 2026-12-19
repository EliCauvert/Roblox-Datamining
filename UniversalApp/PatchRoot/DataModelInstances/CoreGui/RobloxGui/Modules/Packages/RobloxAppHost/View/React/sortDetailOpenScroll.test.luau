local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local DevPagesModule = require(Parent.DevPages.DevPages)
local FoundationModule = require(Parent.Foundation)
local GuiService = game:GetService("GuiService")
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local Callback = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local InstallFunction = v1.install
local _Vector2 = Vector2.new(800, 600)
local Closes = {}
AfterEachFunction(function()
	-- upvalues: Closes (copy), GuiService (copy), ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for i = #Closes, 1, -1 do
		Closes[i]()
	end
	table.clear(Closes)
	GuiService.SelectedCoreObject = nil
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
ItFunction("opens the sort detail at the top with the first tile selected", function()
	-- upvalues: DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule (copy), CreateTestDisplayStoreModule (copy), _Vector2 (copy), SetRuntimeHostFunction (copy), InstallFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), Callback (copy), ExpectFunction (copy), GetFocusManagerFunction (copy), Closes (copy), GuiService (copy)
	local Fixtures = DevPagesModule.MockSortDetailList.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule({
			MockSortDetailList = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = Fixtures.load
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	local InstallResult = InstallFunction()
	InstallResult.setPreferredInput("Directional")
	InstallResult.setLastInputMode("Focus")
	TestRobloxAppHostModule.navigation.navigate("MockSortDetailList", { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	local v2 = nil
	InstallAppSduiModule()
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Window = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
		}, {
			Page = Callback1(DevPagesModule.MockSortDetailList.load(), {
				name = "MockSortDetailList",
				routeParameters = { sortId = "top-playing-now" },
				defaultFocusRef = function(p1)
					-- upvalues: v2 (ref)
					v2 = p1
				end
			}).element(require(Parent.MockSortDetailList.MockSortDetailListPage).react(), {})
		})
	}))
	Callback(function()
		-- upvalues: ExpectFunction (upval), v2 (ref)
		ExpectFunction(v2).never.toBeNil()
	end)
	local v3 = v2
	local ScreenGui = v3:FindFirstAncestorOfClass("ScreenGui") or RenderResult.container
	table.insert(Closes, GetFocusManagerFunction().openScope({
		autoFocus = true,
		root = ScreenGui,
		targets = function()
			-- upvalues: v3 (copy), ScreenGui (copy)
			return { v3, ScreenGui }
		end
	}).close)
	local SyntheticGameEntry = RenderResult.queryAllByText("Synthetic game 1", {})[1]
	ExpectFunction(SyntheticGameEntry).never.toBeNil()
	Callback(function()
		-- upvalues: ExpectFunction (upval), GuiService (upval)
		ExpectFunction(GuiService.SelectedCoreObject).never.toBeNil()
	end)
	local Y = nil
	local Count = 0
	Callback(function()
		-- upvalues: GuiService (upval), Y (ref), Count (ref), ExpectFunction (upval)
		local ScrollingFrame = GuiService.SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame")
		
		if ScrollingFrame.CanvasPosition.Y == Y then
			Count += 1
		else
			Count = 0
			Y = ScrollingFrame.CanvasPosition.Y
		end
		ExpectFunction(Count >= 5).toBe(true)
	end)
	local SelectedCoreObject = GuiService.SelectedCoreObject
	ExpectFunction(SyntheticGameEntry:IsDescendantOf(SelectedCoreObject)).toBe(true)
	ExpectFunction(SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame").CanvasPosition.Y).toBe(0)
end, 30000)