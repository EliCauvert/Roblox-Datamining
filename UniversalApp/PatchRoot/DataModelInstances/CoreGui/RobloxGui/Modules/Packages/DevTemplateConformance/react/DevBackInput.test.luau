local Parent = script:FindFirstAncestor("DevTemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local v2 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v2 (copy)
	return function()
		-- upvalues: v2 (upval)
		return v2.getInputStore()
	end
end)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FirstNotTakingInputFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).firstNotTakingInput
local DevRouteCasesModule = require(script.Parent.Parent.DevRouteCases)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ActFunction = ReactTestingLibraryModule.act
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local Callback1 = require(Parent.Dev.HostDev.createSettleWithAct)(ActFunction)

local function _(p1)
	-- upvalues: FirstNotTakingInputFunction (copy)
	local FirstNotTakingInputResult = FirstNotTakingInputFunction(p1)
	
	if FirstNotTakingInputResult ~= nil then
		error(`{FirstNotTakingInputResult} is not yet interactable`)
	end
end

local _Vector2 = Vector2.new(700, 360)
local ShowDialogResults = {}
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), ShowDialogResults (copy), v1 (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value.destroy()
	end
	table.clear(List)
	table.clear(ShowDialogResults)
	v1.coreGui.setSelection(nil)
	v1.notConsumed = 0
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function createTestApp(p1, Enabled1, Enabled)
	-- upvalues: v2 (copy), Callback (copy), _Vector2 (copy), CreateTransientRequestsModule (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), List (copy)
	if Enabled == true then
		v2.install().setTouchEnabled(true)
	end
	Callback({ viewport = p1 or _Vector2 }, {
		createTransientRequests = CreateTransientRequestsModule,
		policies = if Enabled1 == true then {
			SearchBar = true,
			UseGridPageLayout = true,
			Notifications = true
		} else nil
	})
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	local AppModule = CreateAppModule({
		registry = require(Parent.DevPages.DevPagesRoot),
		pageStrings = require(Parent.DevPages.DevPagesStrings)
	})
	table.insert(List, AppModule)
	
	return AppModule
end

local function routes(App)
	local ActiveContextResult = App.shell.state.activeContext(false)
	local List = {}
	
	for _, value in ActiveContextResult.pageStack do
		table.insert(List, value.name)
	end
	for _, transient in ActiveContextResult.transients do
		table.insert(List, transient.name)
	end
	return List
end

local _ = function(p1)
	-- upvalues: routes (copy)
	local RoutesResult = routes(p1)
	
	for _, value in p1.shell.appLayer(false) do
		table.insert(RoutesResult, value.entry.name)
	end
	return RoutesResult
end

local function open(p2, p3, p4, p5)
	-- upvalues: createTestApp (copy), ShowDialogResults (copy), RuntimeHostModule (copy), ExpectFunction (copy), routes (copy), DevRouteCasesModule (copy)
	local TestApp = createTestApp(p3, p4, p5)
	
	if p2.open == "dialog" then
		ShowDialogResults[TestApp] = RuntimeHostModule.getRuntimeHost().showDialog({ route = p2.route, routeParameters = p2.routeParameters })
		local RoutesResult = routes(TestApp)
		
		for _, value in TestApp.shell.appLayer(false) do
			table.insert(RoutesResult, value.entry.name)
		end
		ExpectFunction(RoutesResult).toEqual({ DevRouteCasesModule.initial, p2.route })
		
		return TestApp
	elseif p2.open == "initial" then
		ExpectFunction((routes(TestApp))).toEqual({ p2.route })
		
		return TestApp
	else
		TestApp.shell.commands.navigate(p2.route, p2.routeParameters)
		local RoutesResult = routes(TestApp)
		ExpectFunction(RoutesResult[#RoutesResult]).toBe(p2.route)
		
		return TestApp
	end
end

local function mount(App, p6)
	-- upvalues: _Vector2 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppModule (copy)
	local P9 = p6 or _Vector2
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(P9.X, P9.Y),
			[TypedReactModule.Tag] = "data-testid=ConformanceRoot"
		}, {
			App = TypedReactModule.createElement(AppModule, { app = App })
		})
	}))
end

local list = {
	"--foundation-header-bar--actions--back",
	"--foundation-header-bar--actions--close"
}

local function press(App, p6)
	-- upvalues: mount (copy), v1 (copy), DeliverSignalsModule (copy), ActFunction (copy)
	v1.coreGui.setSelection(mount(App).getByTestId("ContentPane"))
	DeliverSignalsModule()
	ActFunction(function()
		-- upvalues: v1 (upval), p6 (copy)
		v1.coreGui.press(p6)
	end)
end

DescribeFunction("back input", function()
	-- upvalues: ItFunction (copy), createTestApp (copy), v1 (copy), DeliverSignalsModule (copy), ExpectFunction (copy), routes (copy), DevRouteCasesModule (copy), DescribeFunction (copy), open (copy), mount (copy), list (copy), Callback1 (copy), FirstNotTakingInputFunction (copy), Callback2 (copy), press (copy), ShowDialogResults (copy)
	ItFunction("system back at the initial Screen is not consumed", function()
		-- upvalues: createTestApp (upval), v1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval), routes (upval), DevRouteCasesModule (upval)
		local TestApp = createTestApp()
		v1.showLeaveConfirmation:Fire()
		DeliverSignalsModule()
		ExpectFunction(v1.notConsumed).toBe(1)
		ExpectFunction((routes(TestApp))).toEqual({ DevRouteCasesModule.initial })
	end)
	
	for _, cas in DevRouteCasesModule.cases do
		DescribeFunction(`{cas.route} ({cas.open})`, function()
			-- upvalues: ItFunction (upval), cas (copy), open (upval), ExpectFunction (upval), mount (upval), list (upval), Callback1 (upval), FirstNotTakingInputFunction (upval), Callback2 (upval), routes (upval), DevRouteCasesModule (upval), press (upval), v1 (upval), DeliverSignalsModule (upval), ShowDialogResults (upval)
			ItFunction(if cas.topBarBack then "returns by the top-bar back press" else "shows no top-bar back", function()
				-- upvalues: open (upval), cas (upval), ExpectFunction (upval), mount (upval), list (upval), Callback1 (upval), FirstNotTakingInputFunction (upval), Callback2 (upval), routes (upval), DevRouteCasesModule (upval)
				local OpenResult = open(cas)
				
				if cas.open == "dialog" then
					ExpectFunction(mount(OpenResult).queryByTestId(list[1])).toBeNil()
					
					return
				end
				local MountResult = mount(OpenResult)
				local QueryByTestIdResult = MountResult.queryByTestId(list[1]) or MountResult.queryByTestId(list[2])
				
				if cas.topBarBack then
					ExpectFunction(QueryByTestIdResult).never.toBeNil()
					Callback1(function()
						-- upvalues: QueryByTestIdResult (copy), FirstNotTakingInputFunction (upval)
						local FirstNotTakingInputResult = FirstNotTakingInputFunction(QueryByTestIdResult)
						
						if FirstNotTakingInputResult ~= nil then
							error(`{FirstNotTakingInputResult} is not yet interactable`)
						end
					end)
					Callback2(QueryByTestIdResult)
					ExpectFunction((routes(OpenResult))).toEqual({ DevRouteCasesModule.initial })
					
					return
				else
					ExpectFunction(QueryByTestIdResult).toBeNil()
				end
			end)
			local IsNotDismissible = cas.dismissible == false
			local IsSwitch = cas.open == "switch"
			for _, value in { Enum.KeyCode.ButtonB, Enum.KeyCode.Escape } do
				ItFunction(`{if IsNotDismissible then `{value.Name} is consumed and the gate stays open` elseif IsSwitch then `leaves a bare Screen by {value.Name} as is (NAV-051)` else `returns by {value.Name}`} released with a selection`, function()
					-- upvalues: open (upval), cas (upval), routes (upval), press (upval), value (copy), ExpectFunction (upval), IsNotDismissible (copy), IsSwitch (copy), DevRouteCasesModule (upval)
					local OpenResult = open(cas)
					local RoutesResult = routes(OpenResult)
					
					for _, value1 in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult, value1.entry.name)
					end
					press(OpenResult, value)
					local RoutesResult1 = routes(OpenResult)
					
					for _, value2 in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult1, value2.entry.name)
					end
					ExpectFunction(RoutesResult1).toEqual(if IsNotDismissible or IsSwitch then RoutesResult else { DevRouteCasesModule.initial })
				end)
			end
			if IsSwitch then
				ItFunction("leaves system back unconsumed on a bare Screen (NAV-051)", function()
					-- upvalues: open (upval), cas (upval), routes (upval), v1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval)
					local OpenResult = open(cas)
					local RoutesResult = routes(OpenResult)
					
					for _, value in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult, value.entry.name)
					end
					v1.showLeaveConfirmation:Fire()
					DeliverSignalsModule()
					ExpectFunction(v1.notConsumed).toBe(1)
					local RoutesResult1 = routes(OpenResult)
					
					for _, value1 in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult1, value1.entry.name)
					end
					ExpectFunction(RoutesResult1).toEqual(RoutesResult)
				end)
				
				return
			else
				ItFunction(if IsNotDismissible then "consumes system back; owner closes it" else "returns by system back", function()
					-- upvalues: open (upval), cas (upval), routes (upval), v1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval), IsNotDismissible (copy), DevRouteCasesModule (upval), ShowDialogResults (upval)
					local OpenResult = open(cas)
					local RoutesResult = routes(OpenResult)
					
					for _, value in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult, value.entry.name)
					end
					v1.showLeaveConfirmation:Fire()
					DeliverSignalsModule()
					ExpectFunction(v1.notConsumed).toBe(0)
					local RoutesResult1 = routes(OpenResult)
					
					for _, value1 in OpenResult.shell.appLayer(false) do
						table.insert(RoutesResult1, value1.entry.name)
					end
					ExpectFunction(RoutesResult1).toEqual(if IsNotDismissible then RoutesResult else { DevRouteCasesModule.initial })
					
					if IsNotDismissible then
						if cas.open == "dialog" then
							ShowDialogResults[OpenResult]()
						else
							OpenResult.shell.commands.goBack()
						end
						local RoutesResult2 = routes(OpenResult)
						
						for _, value2 in OpenResult.shell.appLayer(false) do
							table.insert(RoutesResult2, value2.entry.name)
						end
						ExpectFunction(RoutesResult2).toEqual({ DevRouteCasesModule.initial })
					end
					v1.showLeaveConfirmation:Fire()
					DeliverSignalsModule()
					ExpectFunction(v1.notConsumed).toBe(1)
				end)
			end
		end)
	end
end)