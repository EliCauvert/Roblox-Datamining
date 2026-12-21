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

local function open(p2, Vector, p3, p4)
	-- upvalues: createTestApp (copy), ShowDialogResults (copy), RuntimeHostModule (copy), ExpectFunction (copy), routes (copy), DevRouteCasesModule (copy)
	local TestApp = createTestApp(Vector, p3, p4)
	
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

local function mount(App, Vector)
	-- upvalues: _Vector2 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppModule (copy)
	local Vector1 = Vector or _Vector2
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(Vector1.X, Vector1.Y),
			[TypedReactModule.Tag] = "data-testid=ConformanceRoot"
		}, {
			App = TypedReactModule.createElement(AppModule, { app = App })
		})
	}))
end

local _Vector2_1 = Vector2.new(1000, 700)
local _Vector2_2 = Vector2.new(500, 700)
local list = { "pointer", "keyboard", "gamepad" }

local _ = function(p5): string
	-- upvalues: routes (copy)
	local v3 = "%* drawerOpen=%*"
	local ConcatFunction = table.concat
	local RoutesResult = routes(p5)
	
	for _, value in p5.shell.appLayer(false) do
		table.insert(RoutesResult, value.entry.name)
	end
	return (v3:format(ConcatFunction(RoutesResult, ","), (tostring(p5.shell.requests.drawerOpen(false)))))
end

local config = {
	keyboard = {
		Enum.KeyCode.Up,
		Enum.KeyCode.Down,
		Enum.KeyCode.Left,
		Enum.KeyCode.Right
	},
	gamepad = {
		Enum.KeyCode.DPadUp,
		Enum.KeyCode.DPadDown,
		Enum.KeyCode.DPadLeft,
		Enum.KeyCode.DPadRight
	}
}

local function directionalPath(At, Callback, List)
	-- upvalues: v1 (copy), DeliverSignalsModule (copy), ActFunction (copy)
	local config = { [At] = true }
	local List1 = { { at = At, path = {} } }
	local Count = 1
	local Entry = nil
	while Count <= #List1 do
		Entry = List1[Count]
		Count += 1
		
		if Entry.at == Callback() then
			return Entry.path
		end
		local Copy = nil
		for _, value in List do
			v1.coreGui.setSelection(Entry.at)
			DeliverSignalsModule()
			ActFunction(function()
				-- upvalues: v1 (upval), value (copy)
				v1.coreGui.navigate(value)
			end)
			DeliverSignalsModule()
			local Selection = v1.coreGui.getSelection()
			
			if Selection ~= nil and not config[Selection] then
				config[Selection] = true
				Copy = table.clone(Entry.path)
				table.insert(Copy, value)
				
				if Selection == Callback() then
					return Copy
				end
				table.insert(List1, { at = Selection, path = Copy })
			end
		end
	end
	return nil
end

local function findControl(Callback, ConformanceRootByTestId, p6)
	-- upvalues: v1 (copy)
	local List = {}
	
	for _, value in { p6, `--foundation-header-bar--actions--{p14}` } do
		for _, value1 in Callback(value) do
			table.insert(List, value1)
		end
	end
	for _, value2 in v1.coreGui.navigable(ConformanceRootByTestId) do
		for _, Ancestor in List do
			if value2 == Ancestor or value2:IsDescendantOf(Ancestor) then
				return value2
			end
		end
	end
	return nil
end

local function installInput(p7, Vector)
	-- upvalues: v2 (copy), _Vector2_2 (copy)
	local InstallResult = v2.install()
	
	if p7 ~= "pointer" then
		InstallResult.setLastInputMode("Focus")
	end
	if p7 == "gamepad" then
		InstallResult.setPreferredInput("Directional")
		InstallResult.setLastInput("Directional")
	end
	if Vector == _Vector2_2 then
		InstallResult.setTouchEnabled(true)
	end
end

local function textChange(List, List1): string
	local t = {}
	
	for _, value in List do
		t[value] = (t[value] or 0) - 1
	end
	for _, value1 in List1 do
		t[value1] = (t[value1] or 0) + 1
	end
	local List2 = {}
	
	for i, value2 in t do
		if value2 ~= 0 then
			table.insert(List2, `{if value2 > 0 then "+" else "-"}{math.abs(value2)} {i}`)
		end
	end
	table.sort(List2)
	
	return table.concat(List2, "|")
end

local function pressBy(p7, p8, Vector, p9)
	-- upvalues: ReactTestingLibraryModule (copy), installInput (copy), open (copy), mount (copy), Callback1 (copy), findControl (copy), FirstNotTakingInputFunction (copy), ActFunction (copy), DeliverSignalsModule (copy), routes (copy), v1 (copy), Callback2 (copy), config (copy), directionalPath (copy), textChange (copy)
	ReactTestingLibraryModule.cleanup()
	installInput(p9, Vector)
	local OpenResult = open(p7, Vector, true, false)
	local MountResult = mount(OpenResult, Vector)
	local ConformanceRootByTestId = MountResult.getByTestId("ConformanceRoot")
	local v4 = nil
	Callback1(function()
		-- upvalues: v4 (ref), findControl (upval), MountResult (copy), ConformanceRootByTestId (copy), p8 (copy), p7 (copy), Vector (copy), p9 (copy), FirstNotTakingInputFunction (upval)
		v4 = findControl(function(p10)
			-- upvalues: MountResult (upval)
			return MountResult.queryAllByTestId(p10)
		end, ConformanceRootByTestId, p8)
		
		if v4 == nil then
			error(`{p7.route}: header action {p8} is not drawn or not reachable by keys or pad at {Vector.X}x{Vector.Y} ({p9})`)
		end
		local FirstNotTakingInputResult = FirstNotTakingInputFunction(v4)
		
		if FirstNotTakingInputResult ~= nil then
			error(`{FirstNotTakingInputResult} is not yet interactable`)
		end
	end)
	local v5 = v4
	
	local function drawnTexts()
		-- upvalues: MountResult (copy)
		local StickyShortcutBar = MountResult.queryAllByTestId("StickyShortcutBar")
		local List = {}
		
		for _, value in MountResult.queryAllByText(function(_): boolean
			return true
		end, {}) do
			local ClassName = value.ClassName
			
			if ClassName == "TextLabel" or ClassName == "TextButton" or ClassName == "TextBox" then
				local v6 = false
				
				for _, value1 in StickyShortcutBar do
					v6 = v6 or value:IsDescendantOf(value1)
				end
				if not v6 then
					table.insert(List, value.Text)
				end
			end
		end
		return List
	end
	
	local function settledTexts()
		-- upvalues: drawnTexts (copy), ActFunction (upval), DeliverSignalsModule (upval)
		local Joined = table.concat(drawnTexts(), "\n")
		
		for _ = 1, 10 do
			ActFunction(function()
				-- upvalues: DeliverSignalsModule (upval)
				DeliverSignalsModule()
			end)
			local Joined1 = table.concat(drawnTexts(), "\n")
			
			if Joined1 == Joined then break end
			Joined = Joined1
		end
		return (drawnTexts())
	end
	
	local SettledTextsResult = settledTexts()
	local v7 = "%* drawerOpen=%*"
	local ConcatFunction = table.concat
	local RoutesResult = routes(OpenResult)
	
	for _, value in OpenResult.shell.appLayer(false) do
		table.insert(RoutesResult, value.entry.name)
	end
	local FormatResult: string = v7:format(ConcatFunction(RoutesResult, ","), (tostring(OpenResult.shell.requests.drawerOpen(false))))
	local List = {}
	local ActivatedConnection = v1.coreGui.Activated:Connect(function(p10)
		-- upvalues: List (copy)
		table.insert(List, p10)
	end)
	
	if p9 == "pointer" then
		Callback2(v5)
	else
		local NavigableResult = v1.coreGui.navigable(ConformanceRootByTestId)
		local Selection = v1.coreGui.getSelection()
		local NavigableResultEntry = if Selection == nil or not Selection:IsDescendantOf(ConformanceRootByTestId) then NavigableResult[1] else Selection
		local Entry = config[p9]
		local Selection1 = NavigableResultEntry
		local Selection11 = v5
		
		local function find()
			-- upvalues: Selection11 (ref), findControl (upval), MountResult (copy), ConformanceRootByTestId (copy), p8 (copy)
			Selection11 = findControl(function(p10)
				-- upvalues: MountResult (upval)
				return MountResult.queryAllByTestId(p10)
			end, ConformanceRootByTestId, p8) or Selection11
			
			return Selection11
		end
		
		local List1 = {}
		
		for _ = 1, 4 do
			local DirectionalPathResult = if Selection1 == nil then nil else directionalPath(Selection1, find, Entry)
			
			if Selection1 == nil or DirectionalPathResult == nil then
				error(`{p7.route}: {p8} is not reachable by {if p9 == "keyboard" then "the arrow keys" else "the directional pad"} from {if Selection1 == nil then "no selection" else Selection1:GetFullName()} after: {table.concat(List1, "; ")}`)
			end
			v1.coreGui.setSelection(Selection1)
			DeliverSignalsModule()
			
			for _, value1 in DirectionalPathResult do
				ActFunction(function()
					-- upvalues: v1 (upval), value1 (copy)
					v1.coreGui.navigate(value1)
				end)
				DeliverSignalsModule()
				Selection1 = v1.coreGui.getSelection()
				table.insert(List1, `{value1.Name} to {if Selection1 == nil then "nothing" else Selection1:GetFullName()}`)
			end
			Selection11 = findControl(function(p10)
				-- upvalues: MountResult (copy)
				return MountResult.queryAllByTestId(p10)
			end, ConformanceRootByTestId, p8) or Selection11
			
			if Selection1 == Selection11 then break end
		end
		Selection11 = findControl(function(p10)
			-- upvalues: MountResult (copy)
			return MountResult.queryAllByTestId(p10)
		end, ConformanceRootByTestId, p8) or Selection11
		
		if Selection1 ~= Selection11 then
			error(`{p7.route}: {p8} by {p9}: the keys ended elsewhere than {Selection11:GetFullName()}: {table.concat(List1, "; ")}`)
		end
		SettledTextsResult = settledTexts()
		ActFunction(function()
			-- upvalues: p9 (copy), v1 (upval)
			if p9 == "keyboard" then
				v1.coreGui.press(Enum.KeyCode.Return, Enum.UserInputType.Keyboard)
				
				return
			else
				v1.coreGui.press(Enum.KeyCode.ButtonA, Enum.UserInputType.Gamepad1)
			end
		end)
		DeliverSignalsModule()
		
		for _, value2 in List do
			Callback2(value2)
		end
	end
	ActivatedConnection:Disconnect()
	local config1 = { activations = #List, before = FormatResult }
	local v8 = "%* drawerOpen=%*"
	local ConcatFunction1 = table.concat
	local RoutesResult1 = routes(OpenResult)
	
	for _, value3 in OpenResult.shell.appLayer(false) do
		table.insert(RoutesResult1, value3.entry.name)
	end
	config1.after = v8:format(ConcatFunction1(RoutesResult1, ","), (tostring(OpenResult.shell.requests.drawerOpen(false))))
	config1.textChange = textChange(SettledTextsResult, (drawnTexts()))
	
	return config1
end

local function checkAction(p10, p11, p12)
	-- upvalues: pressBy (copy), list (copy)
	local Pointer = pressBy(p10, p11, p12, "pointer")
	
	if Pointer.after == Pointer.before and Pointer.textChange == "" then
		error(`{p10.route}: header action {p11} changed nothing by pointer ({string.sub(Pointer.after, 1, 200)})`)
	end
	for _, value in list do
		if value ~= "pointer" then
			local PressByResult = pressBy(p10, p11, p12, value)
			
			if PressByResult.activations ~= 1 then
				error(`{p10.route}: header action {p11} did not activate once by {value} ({PressByResult.activations})`)
			end
			if PressByResult.after ~= Pointer.after or PressByResult.textChange ~= Pointer.textChange then
				error(`{p10.route}: header action {p11} by {value} ends in {PressByResult.after} (text {PressByResult.textChange}), the pointer in {Pointer.after} (text {Pointer.textChange})`)
			end
		end
	end
end

local Copy = table.clone(DevRouteCasesModule.cases)

if DevRouteCasesModule.initialCase ~= nil then
	table.insert(Copy, 1, DevRouteCasesModule.initialCase)
end
DescribeFunction("header action input", function()
	-- upvalues: Copy (copy), ItFunction (copy), checkAction (copy), _Vector2_2 (copy), _Vector2_1 (copy)
	local Count = 0
	
	for _, value in Copy do
		local HeaderActions = value.headerActions or {}
		for _, headerAction in HeaderActions do
			Count += 1
			ItFunction(`{value.route}: {headerAction} takes pointer, keyboard and gamepad`, function()
				-- upvalues: checkAction (upval), value (copy), headerAction (copy), _Vector2_2 (upval), _Vector2_1 (upval)
				checkAction(value, headerAction, if headerAction == "search" then _Vector2_2 else _Vector2_1)
			end)
		end
		if value.leadingAction == "navigationDrawer" then
			Count += 1
			ItFunction(`{value.route}: the navigation drawer button takes pointer, keyboard and gamepad`, function()
				-- upvalues: checkAction (upval), value (copy), _Vector2_2 (upval)
				checkAction(value, "navigationDrawer", _Vector2_2)
			end)
		end
	end
	if Count == 0 then
		ItFunction.skip("has no header action to press in this patch state", function() end)
	end
end)