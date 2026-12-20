local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local TestIdEndingWithFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).testIdEndingWith
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), function() end
	end
end)
local v1 = 0
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy), v1 (ref)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), v1 (upval)
		return SignalsModule.createSignal(v1), function() end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	return function()
		return function()
			return { bottom = 0, right = 0 }
		end, function() end
	end
end)
local v2 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v2 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return (setmetatable({
		FoundationProvider = function(Tbl)
			-- upvalues: v2 (upval), TypedReactModule (copy), RequireActualResult (copy)
			local Copy = table.clone(Tbl)
			Copy.overlayGui = Copy.overlayGui or v2
			local Copy1 = table.clone(Copy.preferences or {})
			Copy1.reducedMotion = true
			Copy.preferences = Copy1
			
			return TypedReactModule.createElement(RequireActualResult.FoundationProvider, Copy)
		end
	}, { __index = RequireActualResult }))
end)
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: Parent (copy)
	return function()
		-- upvalues: Parent (upval)
		return require(Parent.Dev.SquadsDev.createFakeSquads)()
	end
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsWithDisplayModule: (any) -> () = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local RobloxCoreScriptsCasesModule = require(script.Parent.Parent.RobloxCoreScriptsCases)
local RobloxCoreScriptsPagesModule = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPages)
local ActFunction = ReactTestingLibraryModule.act
local list = {
	{ name = "compact 500x900", size = Vector2.new(500, 900) },
	{ name = "wide 1200x800", size = Vector2.new(1200, 800) }
}
local List = {}
local List1 = {}
local Size = list[2].size
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())

local function createRobloxAppHost(p1)
	-- upvalues: AllOnHostFlagsModuleResult (copy), RecordedFixturesModule (copy), RobloxCoreScriptsPagesModule (copy), CreateTestDisplayStoreModule (copy), Size (ref), List1 (copy), CreateTestRobloxAppHostModule (copy), List (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(RobloxCoreScriptsPagesModule)
	
	function Copy.createDisplayStore()
		-- upvalues: CreateTestDisplayStoreModule (upval), Size (upval), List1 (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({
			viewport = Size,
			guiService = game:GetService("GuiService")
		})
		table.insert(List1, TestDisplayStoreModule)
		
		return TestDisplayStoreModule
	end
	
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule(Copy)
	table.insert(List, TestRobloxAppHostModule2)
	
	return TestRobloxAppHostModule
end

Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: createRobloxAppHost (copy)
	return function(p1)
		-- upvalues: createRobloxAppHost (upval)
		return (createRobloxAppHost(p1))
	end
end)

local function launch()
	-- upvalues: Parent (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), TypedReactModule (copy)
	local RobloxCoreScripts = require(Parent.RobloxCoreScripts.RobloxCoreScripts).createRobloxCoreScripts({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
		pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
	})
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	
	return {
		app = RobloxCoreScripts.app,
		element = TypedReactModule.createElement(require(Parent.RobloxCoreScripts.View.React.RobloxCoreScriptsReact), { app = RobloxCoreScripts }),
		destroy = RobloxCoreScripts.destroy
	}
end

local List2 = {}
local List3 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List2 (copy), List3 (copy), List (copy), List1 (copy), v1 (ref), RuntimeHostModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List2 do
		pcall(value.launched.destroy)
	end
	table.clear(List2)
	
	for _, value1 in List3 do
		value1:Destroy()
	end
	table.clear(List3)
	
	for _, value2 in List do
		value2.stop()
	end
	table.clear(List)
	table.clear(List1)
	v1 = 0
	RuntimeHostModule.setRuntimeHost(nil)
end)
FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountAt(Vector, p1)
	-- upvalues: Size (ref), List3 (copy), v2 (ref), launch (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List1 (copy), ReactTestingLibraryModule (copy), List2 (copy)
	Size = Vector
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List3, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Vector.X, Vector.Y)
	Frame.BackgroundTransparency = 1
	Frame.ClipsDescendants = true
	Frame.Parent = ScreenGui
	local Frame1 = if p1 == nil or p1.overlay == nil then Frame else p1.overlay
	v2 = Frame1
	local LaunchResult = launch()
	local Element = TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame1 }, {
		OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = Frame1 }),
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Vector.X, Vector.Y)
		}, { App = LaunchResult.element })
	})
	local v3 = nil
	v3 = {
		result = nil,
		launched = LaunchResult,
		holder = Frame,
		root = Frame:FindFirstChild("Root"),
		store = List1[#List1],
		headerFitOf = function(p2)
			-- upvalues: LaunchResult (copy)
			local Items = {}
			
			for _, value in LaunchResult.app.chrome.headerFitOf(p2).items(false) do
				table.insert(Items, {
					drawn = true,
					id = value.id,
					widths = { min = value.width, max = value.width }
				})
			end
			return { items = Items }
		end,
		render = function()
			-- upvalues: v3 (ref), ReactTestingLibraryModule (upval), Element (copy), Frame (copy)
			v3.result = ReactTestingLibraryModule.render(Element, { container = Frame })
			v3.root = Frame:FindFirstChild("Root")
		end
	}
	table.insert(List2, v3)
	
	if p1 == nil or not p1.isRenderDeferred then
		v3.render()
	end
	return v3
end

local function open(App, p2)
	-- upvalues: RuntimeHostModule (copy)
	if p2.open == "dialog" then
		RuntimeHostModule.getRuntimeHost().showDialog({ route = p2.route, routeParameters = p2.routeParameters })
		
		return
	else
		App.shell.commands.navigate(p2.route, p2.routeParameters)
	end
end

local list1 = {
	"--close-affordance",
	"--gripper",
	"--actions--back",
	"--actions--close"
}

local function _(p2)
	-- upvalues: list1 (copy), TestIdEndingWithFunction (copy)
	local TestIdEndingWithResult = nil
	for _, value in list1 do
		TestIdEndingWithResult = TestIdEndingWithFunction(p2, value)
		
		if TestIdEndingWithResult ~= nil then
			return TestIdEndingWithResult
		end
	end
	return nil
end

local list2 = {
	"--foundation-header-bar--actions--back",
	"--foundation-header-bar--actions--close"
}
local Callback = CreateSettleModule(ReactTestingLibraryModule.waitFor)
DescribeFunction("RobloxCoreScripts visible back", function()
	-- upvalues: list (copy), RobloxCoreScriptsCasesModule (copy), ItFunction (copy), mountAt (copy), ActFunction (copy), open (copy), Callback (copy), list2 (copy), ExpectFunction (copy), list1 (copy), TestIdEndingWithFunction (copy)
	local Count = 0
	
	for _, value in list do
		for _, cas in RobloxCoreScriptsCasesModule.cases do
			if cas.open == "push" or cas.open == "present" or cas.open == "dialog" then
				Count += 1
				ItFunction(`{cas.route} ({cas.open}, {value.name}) draws {if cas.topBarBack then "a back or close" else "no top-bar back"}`, function()
					-- upvalues: mountAt (upval), value (copy), ActFunction (upval), open (upval), cas (copy), Callback (upval), list2 (upval), ExpectFunction (upval), list1 (upval), TestIdEndingWithFunction (upval)
					local MountAtResult = mountAt(value.size)
					ActFunction(function()
						-- upvalues: open (upval), MountAtResult (copy), cas (upval)
						open(MountAtResult.launched.app, cas)
					end)
					Callback(function()
						-- upvalues: cas (upval), MountAtResult (copy), list2 (upval), ExpectFunction (upval), list1 (upval), TestIdEndingWithFunction (upval)
						if cas.open == "push" then
							local QueryByTestIdResult = MountAtResult.result.queryByTestId(list2[1]) or MountAtResult.result.queryByTestId(list2[2])
							
							if cas.topBarBack then
								ExpectFunction(QueryByTestIdResult).never.toBeNil()
								
								return
							else
								ExpectFunction(QueryByTestIdResult).toBeNil()
								
								return
							end
						else
							if cas.dismissible ~= false then
								local Holder = MountAtResult.holder
								local v4 = nil
								local TestIdEndingWithResult = nil
								
								for _, value in list1 do
									TestIdEndingWithResult = TestIdEndingWithFunction(Holder, value)
									
									if TestIdEndingWithResult ~= nil then
										v4 = TestIdEndingWithResult
										break
									end
								end
								ExpectFunction(v4).never.toBeNil()
							end
						end
					end)
				end)
			end
		end
	end
	if Count == 0 then
		ItFunction.skip("has no route with a leading control in this patch state", function() end)
	end
end)