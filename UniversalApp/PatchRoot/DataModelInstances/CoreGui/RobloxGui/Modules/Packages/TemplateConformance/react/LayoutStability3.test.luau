local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
local Input = nil
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: Input (ref), v1 (copy)
	return function()
		-- upvalues: Input (upval), v1 (upval)
		return Input or v1.getInputStore()
	end
end)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Insets = { left = 0, top = 0, right = 0, bottom = 0 }
local Insets1 = Insets
local Tbl = {}
local config = { bottom = 0, right = 0 }
local Count = 0
local v2 = nil
local v3 = 0
local Tbl1 = {}
local config1 = {
	Connect = function(_, Key)
		-- upvalues: Tbl1 (copy), Count (ref)
		Tbl1[Key] = true
		Count += 1
		local Flag = true
		
		return {
			Disconnect = function()
				-- upvalues: Flag (ref), Tbl1 (upval), Key (copy), Count (upval)
				if Flag then
					Flag = false
					Tbl1[Key] = nil
					Count -= 1
				end
			end
		}
	end
}
local v4 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
v2 = v4
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v4 (copy), config1 (copy)
	local Copy = table.clone(v4.module)
	
	function Copy.heartbeat()
		-- upvalues: config1 (upval)
		return config1
	end
	
	return Copy
end)
local Flag = false
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy), Insets1 (ref), Tbl (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), Insets1 (upval), Tbl (upval)
		local Signal, Signal2 = SignalsModule.createSignal(Insets1)
		
		local function onChange()
			-- upvalues: Signal2 (copy), Insets1 (upval)
			Signal2(Insets1)
		end
		
		Tbl[onChange] = true
		
		return Signal, function()
			-- upvalues: Tbl (upval), onChange (copy)
			Tbl[onChange] = nil
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	-- upvalues: config (ref)
	return function()
		-- upvalues: config (upval)
		return function()
			-- upvalues: config (upval)
			return config
		end, function() end
	end
end)
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: Parent (copy)
	local v5 = nil
	
	return function()
		-- upvalues: v5 (ref), Parent (upval)
		if v5 == nil then
			v5 = require(Parent.Dev.SquadsDev.createFakeSquads)()
		end
		return v5
	end
end)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local FindHiddenContentModule = require(Parent.Dev.LayoutCoreDev.findHiddenContent)
local IsTestIdVisibleInFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).isTestIdVisibleIn
local MissingLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).missingLayout
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local SampleLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).sampleLayout
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local WatchScrollerMotionModule = require(Parent.Dev.LayoutCoreDev.watchScrollerMotion)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local LayoutCasesModule = require(script.Parent.Parent.LayoutCases)
local RouteSelectionModule = require(script.Parent.Parent.RouteSelection)
local LayoutCases = RouteSelectionModule.layoutCases


local function describeIn(p1: number, Title, p2)
	-- upvalues: DescribeFunction (copy)
	if (p1 - 1) % 5 + 1 == 3 then
		DescribeFunction(Title, p2)
	end
end

local function describeInAnyOf(List, p1, p2)
	-- upvalues: DescribeFunction (copy)
	for _, value in List do
		if (value - 1) % 5 + 1 == 3 then
			DescribeFunction(p1, p2)
			break
		end
	end
end


local function describeIfInitial(p3: number, p4, p5)
	-- upvalues: RouteSelectionModule (copy), DescribeFunction (copy)
	if RouteSelectionModule.isInitialSelected() and (p3 - 1) % 5 + 1 == 3 then
		DescribeFunction(p4, p5)
	end
end

local LayoutComparisonModule = require(script.Parent.LayoutComparison)
local ScrollCasesModule = require(script.Parent.Parent.ScrollCases)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local TypedReactModule = require(Parent.TypedReact.TypedReact)
_G.RTL_SKIP_AUTO_CLEANUP = true
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
_G.RTL_SKIP_AUTO_CLEANUP = nil
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local CollectionService = game:GetService("CollectionService")
local ActFunction = ReactTestingLibraryModule.act
local Callback = require(Parent.Dev.LayoutCoreDev.clickInMeasuredFrame)(ReactTestingLibraryModule.fireEvent)
local WaitFrame = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local InstallFunction = v1.install
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local DevAnimationStepSignal = require(Parent.Otter).__devAnimationStepSignal
local ConnectFunction = DevAnimationStepSignal.Connect

function DevAnimationStepSignal.Connect(p3, p4)
	-- upvalues: ConnectFunction (copy), Count (ref)
	local ConnectResult = ConnectFunction(p3, p4)
	Count += 1
	local Flag = true
	
	return {
		Disconnect = function()
			-- upvalues: Flag (ref), Count (upval), ConnectResult (copy)
			if Flag then
				Flag = false
				Count -= 1
			end
			ConnectResult:Disconnect()
		end
	}
end


local ShellFrameTestIdsModule = require(Parent.Dev.AppShellDev.shellFrameTestIds)
local Tbl2 = {
	statusBar = 0,
	systemBottom = 0,
	touch = true,
	inputMode = "Touch",
	viewport = Vector2.new(500, 900),
	orientation = Enum.ScreenOrientation.Portrait,
	insets = Insets
}
local Tbl3 = {
	statusBar = 0,
	systemBottom = 0,
	touch = false,
	inputMode = "Cursor",
	viewport = Vector2.new(1200, 800),
	orientation = Enum.ScreenOrientation.LandscapeLeft,
	insets = Insets
}


local function nameOf(Inputs): string
	local Insets = Inputs.insets
	
	return `{Inputs.viewport.X}x{Inputs.viewport.Y} {Inputs.orientation.Name} insets {Insets.left},{Insets.top},{Insets.right},{Insets.bottom} bar {Inputs.statusBar},{Inputs.systemBottom} touch {tostring(Inputs.touch)} {Inputs.inputMode}` .. (if Inputs.textSize == nil then "" else ` text {Inputs.textSize.Name}`)
end

local Insets2 = { left = 44, top = 0, right = 0, bottom = 21 }
local Insets3 = { left = 0, top = 0, right = 44, bottom = 21 }
local Copy = table.clone(Tbl3)

for i4, value5 in { viewport = Vector2.new(1200, 900) } do
	Copy[i4] = value5
end
local Copy4 = table.clone(Tbl2)

for i5, value6 in {
	viewport = Vector2.new(900, 500),
	orientation = Enum.ScreenOrientation.LandscapeLeft
} do
	Copy4[i5] = value6
end
local t1 = {}
local config4 = { name = "width 500 -> 1200", from = Tbl2, to = Copy }
local config5 = {
	name = "rotation portrait -> landscape",
	from = Tbl2,
	to = Copy4
}
local config6 = { name = "landscape left -> right", from = Tbl3 }
local Copy1 = table.clone(Tbl3)

for i6, value7 in { orientation = Enum.ScreenOrientation.LandscapeRight } do
	Copy1[i6] = value7
end
config6.to = Copy1
local config7 = { name = "safe area none -> notch left", from = Tbl3 }
local Copy2 = table.clone(Tbl3)

for i7, value8 in { insets = Insets2 } do
	Copy2[i7] = value8
end
config7.to = Copy2
local config8 = { name = "safe area notch left -> notch right" }
local Copy3 = table.clone(Tbl3)

for i8, value9 in { insets = Insets2 } do
	Copy3[i8] = value9
end
config8.from = Copy3
local Copy5 = table.clone(Tbl3)

for i9, value10 in {
	insets = Insets3,
	orientation = Enum.ScreenOrientation.LandscapeRight
} do
	Copy5[i9] = value10
end
config8.to = Copy5
local config9 = { name = "touch on -> off (compact)", from = Tbl2 }
local Copy6 = table.clone(Tbl2)

for i10, value11 in { touch = false, inputMode = "Cursor" } do
	Copy6[i10] = value11
end
config9.to = Copy6
local config10 = { name = "touch off -> on (wide)", from = Tbl3 }
local Copy7 = table.clone(Tbl3)

for i3, value4 in { touch = true, inputMode = "Touch" } do
	Copy7[i3] = value4
end
config10.to = Copy7
local config11 = { name = "Cursor -> Focus (compact)" }
local Copy8 = table.clone(Tbl2)

for i11, value13 in { touch = false, inputMode = "Cursor" } do
	Copy8[i11] = value13
end
config11.from = Copy8
local Copy9 = table.clone(Tbl2)

for i2, value3 in { touch = false, inputMode = "Focus" } do
	Copy9[i2] = value3
end
config11.to = Copy9
local config12 = { name = "Cursor -> Focus (wide)", from = Tbl3 }
local Copy10 = table.clone(Tbl3)

for i12, value14 in { inputMode = "Focus" } do
	Copy10[i12] = value14
end
config12.to = Copy10
t1[1] = config4
t1[2] = config5
t1[3] = config6
t1[4] = config7
t1[5] = config8
t1[6] = config9
t1[7] = config10
t1[8] = config11
t1[9] = config12
local t = {}
local config3 = { name = "compact portrait touch with a notch" }
local Copy21 = table.clone(Tbl2)

for i13, value15 in { statusBar = 44, systemBottom = 34 } do
	Copy21[i13] = value15
end
config3.inputs = Copy21
local config13 = { name = "compact Cursor" }
local Copy51 = table.clone(Tbl2)

for i14, value16 in { touch = false, inputMode = "Cursor" } do
	Copy51[i14] = value16
end
config13.inputs = Copy51
local config2 = { name = "wide landscape touch" }
local Copy11 = table.clone(Tbl3)

for i15, value17 in { touch = true, inputMode = "Touch" } do
	Copy11[i15] = value17
end
config2.inputs = Copy11
local config14 = { name = "wide Cursor", inputs = Tbl3 }
local config15 = { name = "wide Focus" }
local Copy61 = table.clone(Tbl3)

for i, value1 in { inputMode = "Focus" } do
	Copy61[i] = value1
end
config15.inputs = Copy61
t[1] = config3
t[2] = config13
t[3] = config2
t[4] = config14
t[5] = config15
local Apps = {}
local Mounts = 0
local List = {}
local List1 = {}




local t2 = {}

local function devFixtures()
	-- upvalues: t2 (copy), Flag (ref), Parent (copy), RecordedFixturesModule (copy)
	local Entry = t2[Flag]
	
	if Entry == nil then
		local Copy = table.clone(require(Parent.PageFixtures.PageFixtures))
		
		if Flag then
			for i, value in require(Parent.DevPages.DevPages) do
				Copy[i] = value
			end
		end
		Entry = RecordedFixturesModule(Copy)
		t2[Flag] = Entry
	end
	return Entry
end

local function MotionProvider(p3)
	-- upvalues: TypedReactModule (copy), Parent (copy), FoundationModule (copy)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
	
	function p3.control.reduce()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end
	
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		overlayGui = p3.overlayGui,
		preferences = {
			reducedMotion = UseStateResult,
			preferredTextSize = require(Parent.Adaptivity.View.React.usePreferredTextSize)()
		}
	}, p3.children)
end

local function isOverlayScroller(Object): boolean
	return Object:FindFirstAncestor("Root") == nil
end

local function mount(Inputs)
	-- upvalues: v2 (ref), Insets1 (ref), Tbl (copy), config (ref), InstallFunction (copy), List1 (copy), Parent (copy), devFixtures (copy), CreateTestDisplayStoreModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModuleResult (copy), v3 (ref), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Flag (ref), Apps (copy), Mounts (ref), List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), MotionProvider (copy), AppModule (copy)
	if v2 ~= nil then
		v2.coreGui.setSelection(nil)
	end
	Insets1 = Inputs.insets
	
	for i in table.clone(Tbl) do
		i()
	end
	config = { right = 0, bottom = Inputs.systemBottom }
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(Inputs.touch)
	InstallResult.setLastInputMode(Inputs.inputMode)
	InstallResult.setPreferredInput(if Inputs.inputMode == "Focus" then "Directional" else "Pointer")
	
	if Inputs.textSize ~= nil then
		table.insert(List1, require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)(Inputs.textSize))
	end
	local DevFixturesResult = devFixtures()
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({
		viewport = Inputs.viewport,
		orientation = Inputs.orientation,
		userInputService = { StatusBarSize = Vector2.new(0, Inputs.statusBar) },
		guiService = game:GetService("GuiService")
	})
	
	if Inputs.tokenScale ~= nil then
		TestDisplayStoreModule.setTokenScale(Inputs.tokenScale)
	end
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModuleResult,
		fixtures = DevFixturesResult,
		createDisplayStore = function()
			-- upvalues: TestDisplayStoreModule (copy)
			return TestDisplayStoreModule
		end
	})
	table.insert(List1, TestRobloxAppHostModule2.stop)
	local Pending = {}
	local Held = {}
	local Hold = { active = false }
	local Unanswered = {}
	local Requested = {}
	local StepRequests = {}
	local RequestFunction = TestRobloxAppHostModule.transport.request
	TestRobloxAppHostModule.transport = table.clone(TestRobloxAppHostModule.transport)
	
	function TestRobloxAppHostModule.transport.request(p3, Callback, ...)
		-- upvalues: Requested (copy), StepRequests (copy), DevFixturesResult (copy), Unanswered (copy), RequestFunction (copy), v3 (upval), TestRobloxAppHostModule (copy), Pending (copy), Hold (copy), Held (copy)
		local Replaced = string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", "")
		local Text: string = `{p3.method} {Replaced}`
		Requested[Text] = (Requested[Text] or 0) + 1
		StepRequests[Text] = (StepRequests[Text] or 0) + 1
		
		if DevFixturesResult[Replaced] == nil then
			local Text1: string = `{p3.method} {Replaced}`
			Unanswered[Text1] = (Unanswered[Text1] or 0) + 1
		end
		return RequestFunction(p3, function(p4)
			-- upvalues: v3 (upval), TestRobloxAppHostModule (upval), Pending (upval), Callback (copy), Hold (upval), Held (upval)
			local Flag = v3 <= 0
			
			if not Flag then
				TestRobloxAppHostModule.clock.delay(v3, function()
					-- upvalues: Flag (ref)
					Flag = true
				end)
			end
			local function deliver()
				-- upvalues: Flag (ref), Pending (upval), deliver (copy), Callback (upval), p4 (copy)
				if Flag then
					Callback(p4)
					
					return
				else
					table.insert(Pending, deliver)
				end
			end
			
			table.insert(if Hold.active then Held else Pending, deliver)
		end, ...)
	end
	
	RuntimeHostModule.setRuntimeHost(TestRobloxAppHostModule)
	AwaitFontsPreloadedModule(TestRobloxAppHostModule.getDisplayStore(), TestRobloxAppHostModule)
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = if Flag then require(Parent.DevPages.DevPagesRoot) else require(Parent.Pages.PagesRoot),
		pageStrings = if Flag then require(Parent.DevPages.DevPagesStrings) else require(Parent.Pages.PagesStrings)
	})
	table.insert(Apps, AppModule1)
	Mounts += 1
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Inputs.viewport.X, Inputs.viewport.Y)
	Frame.BackgroundTransparency = 1
	Frame.ClipsDescendants = true
	Frame.Parent = ScreenGui
	local Control = { reduce = nil }
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(MotionProvider, { overlayGui = Frame, control = Control }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(Inputs.viewport.X, Inputs.viewport.Y),
			BackgroundTransparency = 1,
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		})
	}), { container = Frame })
	
	return {
		stepRequestCap = nil,
		reduced = false,
		app = AppModule1,
		host = TestRobloxAppHostModule,
		root = RenderResult.getByTestId("Root"),
		holder = Frame,
		result = RenderResult,
		store = TestDisplayStoreModule,
		input = InstallResult,
		pending = Pending,
		held = Held,
		hold = Hold,
		unanswered = Unanswered,
		requested = Requested,
		stepRequests = StepRequests,
		motion = Control,
		inputs = Inputs,
		pendingTimers = TestRobloxAppHostModule2.pending
	}
end

local v5 = nil
local Destroyed = 0
local List2 = {}

local function destroy()
	-- upvalues: ReactTestingLibraryModule (copy), Apps (copy), Destroyed (ref), List2 (copy), List (copy), List1 (copy), RuntimeHostModule (copy), Insets1 (ref), Insets (copy), config (ref), Input (ref), v5 (ref)
	ReactTestingLibraryModule.cleanup()
	
	for _, app in Apps do
		local Success, Result = pcall(app.destroy)
		
		if Success then
			Destroyed += 1
		else
			table.insert(List2, (tostring(Result)))
		end
	end
	table.clear(Apps)
	
	for _, value in List do
		value:Destroy()
	end
	table.clear(List)
	
	for _, value1 in List1 do
		value1()
	end
	table.clear(List1)
	RuntimeHostModule.setRuntimeHost(nil)
	Insets1 = Insets
	config = { bottom = 0, right = 0 }
	Input = nil
	local v6 = v5
	
	if v6 ~= nil then
		v6.m = nil
		v5 = nil
	end
end

AfterEachFunction(function()
	-- upvalues: v5 (ref), destroy (copy), Flag (ref)
	local v7 = v5
	
	if v7 == nil or v7.inUse then
		destroy()
		Flag = false
		
		return
	end
end)
AfterAllFunction(function()
	-- upvalues: destroy (copy), List2 (copy), Destroyed (ref), Mounts (ref), Jest (copy)
	destroy()
	
	if #List2 > 0 then
		error(`{#List2} app destroys threw: {table.concat(List2, "; ")}`, 0)
	end
	if Destroyed ~= Mounts then
		error(`{Mounts - Destroyed} of the file's {Mounts} app mounts were never destroyed`, 0)
	end
	Jest.resetModules()
end)
BeforeAllFunction(function()
	-- upvalues: mount (copy), Tbl3 (copy), destroy (copy)
	mount(Tbl3)
	task.wait()
	destroy()
end)
local Tbl4 = {}

local function recordScrollers(Holder)
	-- upvalues: CollectionService (copy), Tbl4 (copy), LayoutComparisonModule (copy)
	local TestIdOfResult = nil
	for _, value in CollectionService:GetTagged("data-testid=PageScroller") do
		if Tbl4[value] == nil and value:IsDescendantOf(Holder) then
			local Parent = value.Parent
			while Parent do
				TestIdOfResult = LayoutComparisonModule.testIdOf(Parent)
				
				if TestIdOfResult == nil or string.sub(TestIdOfResult, 1, 8) ~= "Surface-" then
					Parent = Parent.Parent
					continue
				end
				Tbl4[value] = string.sub(TestIdOfResult, 9)
				break
			end
		end
	end
end

local Tbl5 = {}
local Tbl6 = {}

local function releaseRuns()
	-- upvalues: Tbl4 (copy), LayoutComparisonModule (copy), Tbl5 (copy), Tbl6 (copy)
	table.clear(Tbl4)
	table.clear(LayoutComparisonModule.ancestorTestIds)
	table.clear(LayoutComparisonModule.recordedParent)
	table.clear(LayoutComparisonModule.recordedFrom)
	table.clear(Tbl5)
	table.clear(Tbl6)
end

AfterEachFunction(function()
	-- upvalues: v5 (ref), releaseRuns (copy)
	local v7 = v5
	
	if v7 == nil or v7.inUse then
		releaseRuns()
		
		return
	end
end)
AfterAllFunction(releaseRuns)

local function isRouteHeld(Holder, Text): boolean
	local Flag = false
	local Flag1 = nil
	
	for _, Gui in Holder:GetDescendants() do
		if Gui:IsA("GuiObject") and string.match(Gui.Name, "^" .. Text .. "%-%d+$") then
			Flag = true
			Flag1 = true
			local Gui1 = Gui
			while Gui1 ~= nil and Gui1 ~= Holder do
				if not Gui1:IsA("GuiObject") or Gui1.Visible then
					Gui1 = Gui1.Parent
					continue
				end
				Flag1 = false
				break
			end
			if Flag1 then
				return false
			end
		end
	end
	return Flag
end

local function advance(PushAndPop, p3, ShouldIncludeHidden, Draws, Route)
	-- upvalues: WatchScrollerMotionModule (copy), isOverlayScroller (copy), RunLayoutFramesFunction (copy), WaitFrame (copy), ActFunction (copy), recordScrollers (copy), LayoutComparisonModule (copy), DevAnimationStepSignal (copy), Tbl1 (copy), Count (ref), IsTestIdVisibleInFunction (copy), isRouteHeld (copy), Tbl6 (copy), Tbl5 (copy)
	local WatchScrollerMotionModuleResult = WatchScrollerMotionModule(PushAndPop.holder, isOverlayScroller)
	local Flag = false
	table.clear(PushAndPop.stepRequests)
	
	local function checkRequestCap()
		-- upvalues: PushAndPop (copy)
		local StepRequestCap = PushAndPop.stepRequestCap
		
		if StepRequestCap == nil then return end
		for i, stepRequest in PushAndPop.stepRequests do
			if StepRequestCap < stepRequest then
				error(`request loop: {i} sent {stepRequest} times in one navigation (at most {StepRequestCap})`)
			end
		end
	end
	
	local RunLayoutFramesResult = RunLayoutFramesFunction(PushAndPop.holder, {
		maxFrames = 120,
		waitFrame = WaitFrame,
		step = function()
			-- upvalues: p3 (copy), ActFunction (upval)
			if p3 then
				ActFunction(p3)
			end
		end,
		deliver = function(): number
			-- upvalues: recordScrollers (upval), PushAndPop (copy), LayoutComparisonModule (upval), ActFunction (upval)
			recordScrollers(PushAndPop.holder)
			LayoutComparisonModule.recordAncestors(PushAndPop.holder)
			local Copy = table.clone(PushAndPop.pending)
			table.clear(PushAndPop.pending)
			
			if #Copy > 0 then
				ActFunction(function()
					-- upvalues: Copy (copy)
					for _, value in Copy do
						value()
					end
				end)
			end
			return #Copy
		end,
		shouldIncludeHidden = ShouldIncludeHidden,
		tick = function()
			-- upvalues: ActFunction (upval), DevAnimationStepSignal (upval), Tbl1 (upval), Count (upval), checkRequestCap (copy), WatchScrollerMotionModuleResult (copy), Flag (ref), PushAndPop (copy), Draws (copy), IsTestIdVisibleInFunction (upval), Route (copy), isRouteHeld (upval), recordScrollers (upval), LayoutComparisonModule (upval)
			ActFunction(function() end)
			DevAnimationStepSignal:Fire(0.016666666666666666)
			
			for i in table.clone(Tbl1) do
				i(0.016666666666666666)
			end
			local IsCountAbove = Count > 0
			checkRequestCap()
			local WatchScrollerMotionModuleResultResult, WatchScrollerMotionModuleResultResult2 = WatchScrollerMotionModuleResult()
			
			if WatchScrollerMotionModuleResultResult then
				IsCountAbove = true
			end
			if WatchScrollerMotionModuleResultResult2 and not Flag and PushAndPop.motion.reduce ~= nil then
				Flag = true
				PushAndPop.reduced = true
				ActFunction(PushAndPop.motion.reduce)
			end
			if Draws ~= nil and not IsCountAbove then
				IsCountAbove = not IsTestIdVisibleInFunction(PushAndPop.holder, Draws)
			end
			if Route ~= nil and not IsCountAbove then
				IsCountAbove = isRouteHeld(PushAndPop.holder, Route)
			end
			recordScrollers(PushAndPop.holder)
			LayoutComparisonModule.recordAncestors(PushAndPop.holder)
			
			return IsCountAbove
		end
	})
	checkRequestCap()
	recordScrollers(PushAndPop.holder)
	LayoutComparisonModule.recordAncestors(PushAndPop.holder)
	local Frames = {}
	Tbl6[RunLayoutFramesResult] = RunLayoutFramesResult.frames
	
	for _, frame in RunLayoutFramesResult.frames do
		table.insert(Frames, LayoutComparisonModule.withoutUnfixedContainers(frame))
	end
	RunLayoutFramesResult.frames = Frames
	Tbl5[RunLayoutFramesResult] = RunLayoutFramesResult.settled
	RunLayoutFramesResult.settled = LayoutComparisonModule.withoutUnfixedContainers(RunLayoutFramesResult.settled)
	
	return RunLayoutFramesResult
end


local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")

if not PlatformFlagsAllOnProbe then
	error("PlatformFlagsAllOnProbe is not readable: the flag mode cannot be told")
end
local AllOn: string = if PlatformFlagsAllOnProbe2 == true then "allOn" else "default"


local function unstableStory(p4, Value)
	-- upvalues: LayoutCases (copy), LayoutComparisonModule (copy), AllOn (copy)
	local Flag = nil
	for _, storyTy in LayoutCases.storyTies do
		if storyTy.testId ~= nil and LayoutComparisonModule.UNFIXED_CONTAINERS[storyTy.testId] then
			local TestId = storyTy.testId
			Flag = false
			
			for _, value in p4.byInstance do
				if value.testId == TestId then
					Flag = true
					break
				end
			end
			if Flag then
				local Unstable = storyTy.unstable or {}
				for _, value1 in Unstable do
					if (value1.modes == nil or table.find(value1.modes, AllOn) ~= nil) and table.find(value1.changes or {}, Value) then
						return value1.story
					end
				end
			end
		end
	end
	return nil
end

local function caseTie(Value)
	-- upvalues: LayoutCases (copy), LayoutComparisonModule (copy), AllOn (copy)
	for _, storyTy in LayoutCases.storyTies do
		if LayoutComparisonModule.tieIsOpen(storyTy) then
			local Tied = storyTy.tied or {}
			for _, value in Tied do
				if (value.modes == nil or table.find(value.modes, AllOn) ~= nil) and table.find(value.cases or {}, Value) then
					return value.story, true
				end
			end
			local Unstable = storyTy.unstable or {}
			for _, value1 in Unstable do
				if (value1.modes == nil or table.find(value1.modes, AllOn) ~= nil) and table.find(value1.cases or {}, Value) then
					return value1.story, false
				end
			end
		end
	end
	return nil, false
end

local Count1 = 0

local function settleCase(Message, p5)
	-- upvalues: caseTie (copy), ExpectFunction (copy), Count1 (ref)
	local CaseTieResult, CaseTieResult2 = caseTie(Message)
	
	if CaseTieResult == nil then
		ExpectFunction(p5).toEqual({})
		
		return
	end
	Count1 += 1
	
	if CaseTieResult2 and #p5 == 0 then
		error(`stale tie: "{Message}" is tied to {CaseTieResult}, but this tied case passed: move it to \`unstable\` (it is flaky), don't re-tie it`)
	end
	print(`{Message}: tied to {CaseTieResult} ({if #p5 == 0 then "passed this run" else `{#p5} hits`})`)
end

local function shellFrame(p6): boolean
	-- upvalues: ShellFrameTestIdsModule (copy)
	local TestId: string = p6.testId
	
	return TestId ~= nil and (ShellFrameTestIdsModule[TestId] == true or string.sub(TestId, 1, 8) == "Surface-")
end

local function zoomStart(p6, List): number?
	local t = {}
	
	for _, value in List do
		if value.kind == "zoom" then
			t[value.testId] = true
		end
	end
	if next(t) == nil then
		return 1
	end
	local Flag = nil
	for i = 1, #p6.frames - 1 do
		Flag = true
		
		for _, value1 in p6.settled.byInstance do
			if value1.testId and t[value1.testId] then
				local ByInstanceEntry = p6.frames[i].byInstance[value1.instance]
				
				if ByInstanceEntry == nil or ByInstanceEntry.rect.width ~= value1.rect.width or ByInstanceEntry.rect.height ~= value1.rect.height then
					Flag = false
					break
				end
			end
		end
		if Flag then
			return i
		end
	end
	return nil
end


local function contentHits(List, ContentName, p7, p8, List1)
	-- upvalues: Tbl5 (copy), FindHiddenContentModule (copy)
	local _Rect = Rect.new(p7.holder.AbsolutePosition, p7.holder.AbsolutePosition + p7.holder.AbsoluteSize)
	
	for _, value in List1 do
		local Entry = Tbl5[p8] or p8.settled
		for _, value1 in Entry.byPath do
			if value1.testId == value then
				for _, value2 in FindHiddenContentModule(value1.instance, { screen = _Rect }) do
					local _Rect1 = value2.rect
					local ParentRect = value2.parentRect
					table.insert(List, `{ContentName}: {value2.kind} {value2.path} at {`{_Rect1.Min.X},{_Rect1.Min.Y} {_Rect1.Width}x{_Rect1.Height}`} within {`{ParentRect.Min.X},{ParentRect.Min.Y} {ParentRect.Width}x{ParentRect.Height}`}`)
				end
			end
		end
	end
end

local function openHits(List, OpenName, PushAndPop, Tbl, p9, p10, Draws)
	-- upvalues: zoomStart (copy), LayoutComparisonModule (copy), Tbl5 (copy), Parent (copy)
	if not Tbl.isSettledInFrames then
		table.insert(List, `{OpenName}: never settled in {120} frames`)
	end
	local CountFrames = 1
	
	if Draws then
		CountFrames = #Tbl.frames
		local Flag = nil
		
		for i, frame in Tbl.frames do
			Flag = false
			
			for _, value in frame.byInstance do
				if value.testId == Draws then
					Flag = true
					break
				end
			end
			if Flag then
				CountFrames = i
				break
			end
		end
		if CountFrames > 7 then
			table.insert(List, `{OpenName}: {Draws} first shown on frame {CountFrames}, past the step's bound of {7}`)
		end
	end
	local ZoomStartResult = zoomStart(Tbl, p9) or #Tbl.frames
	local Tbl1 = Tbl
	
	if ZoomStartResult > 1 then
		Tbl1 = table.clone(Tbl)
		Tbl1.frames = table.move(Tbl.frames, ZoomStartResult, #Tbl.frames, 1, {})
	end
	local BothResult = if p10 then LayoutComparisonModule.both(LayoutComparisonModule.notSlot, p10) else LayoutComparisonModule.notSlot
	for i1 = 1, #Tbl1.frames - 1 do
		LayoutComparisonModule.sameFrame(List, `{OpenName} F{i1} vs settled`, Tbl1.frames[i1], Tbl1.settled, if Draws == nil or ZoomStartResult - 1 + i1 >= CountFrames then BothResult else LayoutComparisonModule.both(BothResult, function(p11): boolean
			-- upvalues: LayoutComparisonModule (upval), Draws (copy)
			return not LayoutComparisonModule.isIn(p11.instance, Draws)
		end), p9, LayoutComparisonModule.containsSlot(Tbl1.frames[i1], Tbl1.settled))
	end
	LayoutComparisonModule.checkSlot(List, OpenName, Tbl1, p9, p10)
	LayoutComparisonModule.add(List, `{OpenName} unstable read`, Tbl1.unstable)
	local List1 = {}
	
	for _, value2 in Tbl1.oscillating do
		local Match: string = string.match(value2, "^(.*) Absolute%a+$") or value2
		local ByPathEntry = Tbl1.settled.byPath[Match]
		
		if (ByPathEntry ~= nil or (Tbl5[Tbl1] or Tbl1.settled).byPath[Match] == nil) and (ByPathEntry == nil or not LayoutComparisonModule.inMotion(ByPathEntry, p9)) then
			table.insert(List1, value2)
		end
	end
	LayoutComparisonModule.add(List, `{OpenName} oscillates`, List1)
	
	for i2, value3 in PushAndPop.unanswered do
		table.insert(List, `{OpenName}: {value3} request(s) with no fixture: {i2}`)
	end
	if PushAndPop.inputs.textSize ~= nil then
		for _, value1 in require(Parent.Dev.LayoutCoreDev.findOverflow)(PushAndPop.holder) do
			table.insert(List, `{OpenName} settled: {value1.kind} {value1.path} {tostring(value1.rect)} in {tostring(value1.parentRect)}{if value1.other then ` vs {value1.other}` else ""}`)
		end
	end
end




local function openAt(p11, Inputs)
	-- upvalues: mount (copy), advance (copy)
	local MountResult = mount(Inputs)
	local AdvanceResult = advance(MountResult, nil)
	local Case = p11.case
	
	if Case ~= nil and Case.open ~= "initial" then
		AdvanceResult = advance(MountResult, function()
			-- upvalues: MountResult (copy), Case (copy)
			if Case.open ~= "initial" then
				MountResult.app.shell.commands.navigate(Case.route, Case.routeParameters)
			end
		end, nil, nil, Case.route)
	end
	return MountResult, AdvanceResult
end

local Segments = {
	"HeaderBar",
	"AppTopBar",
	"AppNavRail",
	"AppBottomBar",
	"SupportPane"
}

local function inChrome(Frame): boolean
	-- upvalues: LayoutComparisonModule (copy), Segments (copy)
	local Parent = Frame
	while Parent do
		local TestIdOfResult: string = LayoutComparisonModule.testIdOf(Parent)
		
		for _, segment in Segments do
			if string.sub(Parent.Name, 1, #segment) == segment or TestIdOfResult ~= nil and string.sub(TestIdOfResult, 1, #segment) == segment then
				return true
			end
		end
		Parent = Parent.Parent
	end
	return false
end

local function contentSelectables(p11): number
	-- upvalues: v2 (ref), inChrome (copy)
	local Count = 0
	
	for _, Frame in v2.coreGui.navigable(p11.holder) do
		if Frame.AbsoluteSize.X > 0 and not inChrome(Frame) then
			Count += 1
		end
	end
	return Count
end

local function afterAutoFocus(p12, To, p13)
	-- upvalues: contentSelectables (copy), WaitUntilModule (copy), v2 (ref), WaitFrame (copy), advance (copy)
	if To.inputMode == "Focus" and contentSelectables(p12) ~= 0 then
		WaitUntilModule(function()
			-- upvalues: v2 (upval), p12 (copy)
			local Selection = v2.coreGui.getSelection()
			
			return Selection ~= nil and Selection:IsDescendantOf(p12.holder)
		end, "auto-focus's selection in the content", nil, WaitFrame)
		local Copy = table.clone((advance(p12, nil)))
		Copy.isSettledInFrames = p13.isSettledInFrames and Copy.isSettledInFrames
		
		return Copy
	else
		return p13
	end
end

local function motionOf(Case)
	-- upvalues: LayoutCases (copy)
	local Copy = table.clone(LayoutCases.shellMotion)
	table.move(Case.motion or {}, 1, #(Case.motion or {}), #Copy + 1, Copy)
	
	return Copy
end

local t3 = {}
local Copy71 = table.clone(Tbl2)

for i17, value19 in { textSize = Enum.PreferredTextSize.Largest } do
	Copy71[i17] = value19
end
local Copy81 = table.clone(Tbl3)

for i18, value20 in { textSize = Enum.PreferredTextSize.Largest } do
	Copy81[i18] = value20
end
t3[1] = Tbl2
t3[2] = Tbl3
t3[3] = Copy71
t3[4] = Copy81


local function hoverInputOf(Press)
	-- upvalues: GetFunction (copy)
	local function find(p12)
		-- upvalues: Press (copy), find (copy)
		local ViewModel = p12.viewModel
		
		if ViewModel ~= nil and typeof(ViewModel.hoverTestId) == "function" and ViewModel.hoverTestId(false) == Press and typeof(ViewModel.onMouseEnter) == "function" and typeof(ViewModel.onMouseLeave) == "function" then
			return ViewModel
		end
		local FindResult = nil
		for _, child in p12.children do
			FindResult = find(child)
			
			if FindResult then
				return FindResult
			end
		end
		return nil
	end
	
	local RootsResult = GetFunction().roots()
	local List = {}
	
	for i in RootsResult do
		table.insert(List, i)
	end
	table.sort(List)
	local FindResult = nil
	
	for _, value in List do
		FindResult = find(RootsResult[value])
		
		if FindResult then
			return FindResult
		end
	end
	return nil
end

local t4 = {}
local Copy91 = table.clone(Tbl3)

for i19, value21 in { viewport = Vector2.new(1000, 700) } do
	Copy91[i19] = value21
end
local Copy101 = table.clone(Tbl3)

for i16, value18 in { viewport = Vector2.new(1000, 400) } do
	Copy101[i16] = value18
end
local Copy111 = table.clone(Tbl3)

for i20, value22 in {
	statusBar = 24,
	viewport = Vector2.new(1000, 700),
	insets = { left = 0, top = 58, right = 0, bottom = 0 }
} do
	Copy111[i20] = value22
end
local Copy31 = table.clone(Tbl3)

for i21, value23 in { tokenScale = 1.5, viewport = Vector2.new(1000, 700) } do
	Copy31[i21] = value23
end
t4[1] = Tbl2
t4[2] = Copy91
t4[3] = Copy101
t4[4] = Copy111
t4[5] = Copy31

local function matrixName(Inputs): string
	return `{Inputs.viewport.X}x{Inputs.viewport.Y}` .. (if Inputs.insets.top > 0 then ` top inset {Inputs.insets.top}` else "") .. (if Inputs.tokenScale == nil then "" else ` scale {Inputs.tokenScale}`)
end

local function scrollLow(p13, Frame: Frame): boolean
	-- upvalues: advance (copy)
	local ScrollingFrame = Frame:FindFirstAncestorWhichIsA("ScrollingFrame")
	while ScrollingFrame ~= nil and ScrollingFrame.AbsoluteCanvasSize.Y <= ScrollingFrame.AbsoluteSize.Y do
		if ScrollingFrame.Parent then
			ScrollingFrame = ScrollingFrame.Parent:FindFirstAncestorWhichIsA("ScrollingFrame")
		else
			ScrollingFrame = nil
		end
	end
	if ScrollingFrame == nil then
		return false
	else
		local Y: number = Frame.AbsolutePosition.Y
		local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + (Y - p13.holder.AbsolutePosition.Y - p13.holder.AbsoluteSize.Y * 0.7), 0, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteSize.Y)
		advance(p13, function()
			-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
			ScrollingFrame.CanvasPosition = Vector2.new(ScrollingFrame.CanvasPosition.X, ClampedValue)
		end)
		
		return Y + 1 < Frame.AbsolutePosition.Y
	end
end

local function opensRun(Opens, Route, p14, X, p15, p16)
	-- upvalues: LayoutComparisonModule (copy), scrollLow (copy), hoverInputOf (copy), advance (copy), Callback (copy), Tbl5 (copy), openHits (copy), contentHits (copy)
	local Press = p14.press or p14.hover
	local List = {}
	local v7 = nil
	local v8 = nil
	
	for _, value in LayoutComparisonModule.sampled(Opens.holder).byPath do
		if value.testId == Press and LayoutComparisonModule.isIn(value.instance, `Surface-{Route}`) and (v8 == nil or value.rect.y < v8.rect.y or value.rect.y == v8.rect.y and value.rect.x < v8.rect.x) then
			v8 = value
			v7 = value.instance
		end
	end
	local Frame = v7
	
	if Frame == nil then
		table.insert(List, `{p14.name} {X}: no visible {Press} in Surface-{Route}`)
		
		return List
	end
	if p16 and not scrollLow(Opens, Frame) then
		return List
	end
	local HoverInputOfResult = if p14.hover then hoverInputOf(Press) else nil
	
	if p14.hover and HoverInputOfResult == nil then
		table.insert(List, `{p14.name} {X}: no ViewModel declares hoverTestId {Press}`)
		
		return List
	end
	local AdvanceResult = advance(Opens, function()
		-- upvalues: HoverInputOfResult (copy), Callback (upval), Frame (copy)
		if HoverInputOfResult then
			HoverInputOfResult.onMouseEnter()
			
			return
		else
			Callback(Frame)
		end
	end, nil, if p14.hover then p14.draws else nil)
	
	if HoverInputOfResult then
		HoverInputOfResult.onMouseLeave()
	end
	local Draws = p14.draws
	local Flag = false
	
	for _, value1 in (Tbl5[AdvanceResult] or AdvanceResult.settled).byInstance do
		if value1.testId == Draws then
			Flag = true
			break
		end
	end
	if not Flag then
		table.insert(List, `{p14.name} {X}: {p14.draws} is not drawn once opened`)
	end
	openHits(List, `{p14.name} {X}`, Opens, AdvanceResult, p15, nil, if p14.hover then p14.draws else nil)
	contentHits(List, `{p14.name} {X} content`, Opens, AdvanceResult, { p14.draws })
	
	return List
end




local t5 = {}
local RelativeToRegionsResults = {}
local t6 = {}


local function openStart(Start, Inputs)
	-- upvalues: openAt (copy), afterAutoFocus (copy), nameOf (copy), t5 (copy), LayoutComparisonModule (copy), RelativeToRegionsResults (copy), motionOf (copy), LayoutCases (copy), t6 (copy)
	local OpenAtResult, OpenAtResult2 = openAt(Start, Inputs)
	local AfterAutoFocusResult = afterAutoFocus(OpenAtResult, Inputs, OpenAtResult2)
	local Text: string = `{Start.key}|{if Inputs.tokenScale == nil then nameOf(Inputs) else `{nameOf(Inputs)} scale {Inputs.tokenScale}`}`
	
	if t5[Text] == nil then
		local VirtualizedByVisibleResult, VirtualizedByVisibleResult2 = LayoutComparisonModule.virtualizedByVisible(AfterAutoFocusResult.settled)
		t5[Text] = VirtualizedByVisibleResult
		local Case = Start.case
		RelativeToRegionsResults[Text] = LayoutComparisonModule.relativeToRegions(VirtualizedByVisibleResult, if Case == nil then table.clone(LayoutCases.shellMotion) else motionOf(Case))
		t6[Text] = VirtualizedByVisibleResult2
	end
	return OpenAtResult, OpenAtResult2, AfterAutoFocusResult
end



local config16 = { TextLabel = true, TextButton = true, TextBox = true }

local function resetStateOf(M)
	-- upvalues: LayoutComparisonModule (copy), SampleLayoutFunction (copy), config16 (copy), GetFunction (copy), Tbl1 (copy), Count (ref), v2 (ref), nameOf (copy), Insets1 (ref), config (ref)
	local AttachedNames = {}
	local VirtualizedByVisibleResult = LayoutComparisonModule.virtualizedByVisible(SampleLayoutFunction(M.holder, { shouldIncludeHidden = true }))
	local VirtualizedByVisibleResult1, VirtualizedByVisibleResult2 = LayoutComparisonModule.virtualizedByVisible(SampleLayoutFunction(M.holder))
	
	for i, value in VirtualizedByVisibleResult2 do
		AttachedNames[`list {i}`] = value
	end
	for i1, value1 in VirtualizedByVisibleResult.byPath do
		local _Instance = value1.instance
		local VisibleName: string = `{value1.key or "-"} visible {tostring(_Instance.Visible)}`
		
		if config16[_Instance.ClassName] then
			VisibleName ..= ` text {_Instance.Text}`
		end
		local ByPathEntry = VirtualizedByVisibleResult1.byPath[i1]
		
		if ByPathEntry ~= nil then
			local ByPathEntryRect = ByPathEntry.rect
			VisibleName ..= ` at {ByPathEntryRect.x},{ByPathEntryRect.y} {ByPathEntryRect.width}x{ByPathEntryRect.height}`
			
			if _Instance:IsA("ScrollingFrame") then
				VisibleName ..= ` canvas {_Instance.CanvasPosition} of {_Instance.AbsoluteCanvasSize}`
			end
		end
		AttachedNames[`element {i1}`] = VisibleName
	end
	local function walkTree(p17, p18)
		-- upvalues: AttachedNames (copy), walkTree (copy)
		local AttachedFunction = p17.attached
		AttachedNames[`viewModel {p18}`] = `{p17.name} attached {if AttachedFunction == nil then "root" else tostring(AttachedFunction(false))} children {#p17.children}`
		
		for _, child in p17.children do
			walkTree(child, `{p18}/{child.key}`)
		end
	end
	
	for i2, value2 in GetFunction().roots() do
		walkTree(value2, i2)
	end
	local List = {}
	
	for i3, value3 in M.requested do
		table.insert(List, `{i3} x{value3}`)
	end
	table.sort(List)
	AttachedNames.requests = table.concat(List, ", ")
	local List1 = {}
	
	for i4, value4 in M.unanswered do
		table.insert(List1, `{i4} x{value4}`)
	end
	table.sort(List1)
	AttachedNames.unanswered = table.concat(List1, ", ")
	AttachedNames["held responses"] = tostring(#M.pending)
	local Count1 = 0
	
	for _ in Tbl1 do
		Count1 += 1
	end
	AttachedNames.motors = `{Count} running, {Count1} on Heartbeat`
	AttachedNames["host timers"] = tostring(M.pendingTimers())
	local Selection = if v2 == nil then nil else v2.coreGui.getSelection()
	AttachedNames.selection = if Selection == nil then "none" else Selection:GetFullName()
	local Input = M.input
	AttachedNames.input = `touch {tostring(Input.getTouchEnabled(false))} mode {Input.getLastInputMode(false)}` .. ` preferred {Input.getPreferredInput(false)}`
	local Store = M.store
	local Inputs = M.inputs
	AttachedNames.display = `{if Inputs.tokenScale == nil then nameOf(Inputs) else `{nameOf(Inputs)} scale {Inputs.tokenScale}`} viewport {Store.getViewportSize(false)}` .. ` landscape {tostring(Store.getIsLandscape(false))} scale {Store.getTokenScale(false)}`
	AttachedNames.insets = `{Insets1.left},{Insets1.top},{Insets1.right},{Insets1.bottom} bars {config.bottom},{config.right}`
	AttachedNames["reduced motion"] = tostring(M.reduced)
	
	return AttachedNames
end

local function stateChanges(State, List)
	local List1 = {}
	
	for i, value in State do
		if List[i] ~= value then
			table.insert(List1, `{i}: {value} -> {List[i] or "gone"}`)
		end
	end
	for i1, value1 in List do
		if State[i1] == nil then
			table.insert(List1, `{i1}: new {value1}`)
		end
	end
	table.sort(List1)
	
	return List1
end

local Amounts = {}
local Count2 = 0

local function borrow(p19, Key, p20)
	-- upvalues: stateChanges (copy), resetStateOf (copy), Amounts (copy), nameOf (copy), destroy (copy), openStart (copy)
	local M = p19.m
	local Message: string? = nil
	
	if M == nil then
		Message = "its app was released (a case before this one remounted, or did not hand it back)"
	elseif p20 == "reads" and p19.changed then
		Message = "a case before this one changed it, and this one reads its construction"
	else
		local StateChangesResult = stateChanges(p19.state, (resetStateOf(M)))
		
		if #StateChangesResult > 0 then
			Message = `its state is not its construction ({#StateChangesResult} differences): {table.concat(table.move(StateChangesResult, 1, math.min(#StateChangesResult, 3), 1, {}), "; ")}`
		end
	end
	if M == nil or Message ~= nil then
		Amounts[Key] = (Amounts[Key] or 0) + 1
		local Inputs = p19.inputs
		print(`LayoutStability: remount ({Key}) at {p19.start.key} {if Inputs.tokenScale == nil then nameOf(Inputs) else `{nameOf(Inputs)} scale {Inputs.tokenScale}`}: {Message}`)
		destroy()
		
		return openStart(p19.start, p19.inputs)
	else
		p19.inUse = true
		
		if p20 ~= "reads" then
			p19.changed = true
		end
		return M, p19.opened, p19.run
	end
end


local function sharedMount(p21, Start, Inputs, p22)
	-- upvalues: DescribeFunction (copy), BeforeAllFunction (copy), t5 (copy), nameOf (copy), openStart (copy), destroy (copy), Count2 (ref), resetStateOf (copy), v5 (ref), Input (ref), AfterAllFunction (copy), releaseRuns (copy), ItFunction (copy)
	local config = {
		m = nil,
		opened = nil,
		run = nil,
		changed = false,
		inUse = false,
		start = Start,
		inputs = Inputs,
		state = {}
	}
	DescribeFunction(p21, function()
		-- upvalues: BeforeAllFunction (upval), p22 (copy), Start (copy), t5 (upval), nameOf (upval), openStart (upval), destroy (upval), Inputs (copy), Count2 (upval), config (copy), resetStateOf (upval), v5 (upval), Input (upval), AfterAllFunction (upval), releaseRuns (upval), ItFunction (upval)
		BeforeAllFunction(function()
			-- upvalues: p22 (upval), Start (upval), t5 (upval), nameOf (upval), openStart (upval), destroy (upval), Inputs (upval), Count2 (upval), config (upval), resetStateOf (upval), v5 (upval), Input (upval)
			for _, value in p22 do
				for _, reference in value.references do
					if t5[`{Start.key}|{if reference.tokenScale == nil then nameOf(reference) else `{nameOf(reference)} scale {reference.tokenScale}`}`] == nil then
						openStart(Start, reference)
						destroy()
					end
				end
			end
			local OpenStartResult, OpenStartResult2, OpenStartResult3 = openStart(Start, Inputs)
			Count2 += 1
			config.m = OpenStartResult
			config.opened = OpenStartResult2
			config.run = OpenStartResult3
			config.changed = false
			config.state = resetStateOf(OpenStartResult)
			v5 = config
			Input = OpenStartResult.input
		end, 900000)
		AfterAllFunction(function()
			-- upvalues: v5 (upval), config (upval), destroy (upval), releaseRuns (upval)
			if v5 == config then
				destroy()
			end
			releaseRuns()
		end)
		
		for _, value in p22 do
			ItFunction(value.title, function()
				-- upvalues: value (copy), config (upval)
				value.run(config)
			end, 900000)
		end
	end)
end

local List3 = {}
local t7 = {}

local function startOf(Case)
	return {
		key = if Case.open == "initial" then "initial" else `{Case.route}|{Case.open}`,
		title = `{Case.route} ({Case.open})`,
		case = Case
	}
end

local Start1 = { key = "initial", title = "the initial route", case = nil }

for _, cas3 in LayoutCasesModule.cases do
	if cas3.open == "initial" then
		Start1 = startOf(cas3)
	end
end
local function lend(Start, Inputs, p23)
	-- upvalues: t7 (copy), List3 (copy), nameOf (copy)
	local Entry = t7[Start.key]
	
	if Entry == nil then
		local config = { start = Start, order = {}, byInputs = {} }
		t7[Start.key] = config
		table.insert(List3, config)
		Entry = config
	end
	local NameOfResult = if Inputs.tokenScale == nil then nameOf(Inputs) else `{nameOf(Inputs)} scale {Inputs.tokenScale}`
	local ByInput = Entry.byInputs[NameOfResult]
	
	if ByInput == nil then
		local config = { inputs = Inputs, borrowers = {} }
		Entry.byInputs[NameOfResult] = config
		table.insert(Entry.order, NameOfResult)
		ByInput = config
	end
	table.insert(ByInput.borrowers, p23)
end

local function dependencyOrder(p23)
	-- upvalues: nameOf (copy)
	local Keys = {}
	local t = {}
	
	local function visit(Key)
		-- upvalues: t (copy), p23 (copy), nameOf (upval), visit (copy), Keys (copy)
		if t[Key] ~= nil then return end
		t[Key] = "visiting"
		
		for _, borrower in p23.byInputs[Key].borrowers do
			for _, reference in borrower.references do
				local NameOfResult = if reference.tokenScale == nil then nameOf(reference) else `{nameOf(reference)} scale {reference.tokenScale}`
				
				if NameOfResult ~= Key and p23.byInputs[NameOfResult] ~= nil then
					visit(NameOfResult)
				end
			end
		end
		t[Key] = "done"
		table.insert(Keys, Key)
	end
	
	for _, value in p23.order do
		visit(value)
	end
	return Keys
end

local function joinedRun(p24, Tbl)
	-- upvalues: Tbl5 (copy), Tbl6 (copy)
	local Copy = table.clone(Tbl)
	Copy.frames = table.clone(p24.frames)
	table.move(Tbl.frames, 1, #Tbl.frames, #Copy.frames + 1, Copy.frames)
	Copy.frameCount = p24.frameCount + Tbl.frameCount
	Copy.isSettledInFrames = p24.isSettledInFrames and Tbl.isSettledInFrames
	Copy.unstable = table.clone(p24.unstable)
	table.move(Tbl.unstable, 1, #Tbl.unstable, #Copy.unstable + 1, Copy.unstable)
	Copy.oscillating = table.clone(p24.oscillating)
	table.move(Tbl.oscillating, 1, #Tbl.oscillating, #Copy.oscillating + 1, Copy.oscillating)
	Tbl5[Copy] = Tbl5[Tbl]
	local Copy1 = table.clone(Tbl6[p24] or p24.frames)
	table.move(Tbl6[Tbl] or Tbl.frames, 1, #Tbl.frames, #Copy1 + 1, Copy1)
	Tbl6[Copy] = Copy1
	
	return Copy
end

for _, cas4 in LayoutCasesModule.cases do
	for _, Inputs in t3 do
		local Text: string = `{Inputs.viewport.X}{if Inputs.textSize == nil then "" else ` {Inputs.textSize.Name} text`}`
		
		if cas4.open == "push" then
			if RouteSelectionModule.isPushSelected(cas4) then
				lend(Start1, Inputs, {
					block = "push and pop",
					kind = "ends",
					title = `{cas4.route} (push and pop) at {Text}`,
					references = {},
					run = function(p24)
						-- upvalues: borrow (copy), advance (copy), LayoutComparisonModule (copy), cas4 (copy), LayoutCasesModule (copy), motionOf (copy), Text (copy), DiffLayoutFunction (copy), MissingLayoutFunction (copy), openHits (copy), joinedRun (copy), settleCase (copy)
						local PushAndPop = borrow(p24, "push and pop", "ends")
						advance(PushAndPop, nil)
						local SampledResult = LayoutComparisonModule.sampled(PushAndPop.holder, { shouldIncludeHidden = true })
						local SurfacesOfFunction1 = LayoutComparisonModule.surfacesOf
						local Route = cas4.route
						local Initial = nil
						
						for _, container in LayoutCasesModule.containers do
							if container.screen == Route then
								Initial = container.initial or container.subtabs[1]
								local SurfacesOfResult = SurfacesOfFunction1(SampledResult, Initial)
								local CoveredFunction = SurfacesOfResult.covered
								local MotionOfResult = motionOf(cas4)
								local t = {}
								PushAndPop.hold.active = true
								local AdvanceResult = advance(PushAndPop, function()
									-- upvalues: PushAndPop (copy), cas4 (upval)
									if cas4.open ~= "initial" then
										PushAndPop.app.shell.commands.navigate(cas4.route, cas4.routeParameters)
									end
								end, true)
								local BothResult = LayoutComparisonModule.both(LayoutComparisonModule.notSlot, CoveredFunction)
								
								for i, frame in AdvanceResult.frames do
									LayoutComparisonModule.add(t, `push {cas4.route} {Text} covered F{i}`, LayoutComparisonModule.changeLines(DiffLayoutFunction(LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(SampledResult, MotionOfResult), BothResult), LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(frame, MotionOfResult), BothResult), "instance")))
								end
								local function _(p25)
									-- upvalues: LayoutComparisonModule (upval)
									return string.find(p25.path, "/HeaderBar/", 1, true) ~= nil or LayoutComparisonModule.within("AppTopBar")(p25)
								end
								
								local FilteredResult = LayoutComparisonModule.filtered(SampledResult, function(p25)
									-- upvalues: LayoutComparisonModule (upval), CoveredFunction (copy)
									return not LayoutComparisonModule.isSlot(p25) and (CoveredFunction(p25) or (string.find(p25.path, "/HeaderBar/", 1, true) ~= nil or LayoutComparisonModule.within("AppTopBar")(p25)))
								end)
								
								for i1, frame1 in AdvanceResult.frames do
									local List = {}
									
									for _, value in MissingLayoutFunction(FilteredResult, frame1) do
										table.insert(List, value)
									end
									LayoutComparisonModule.add(t, `push {cas4.route} {Text} covered F{i1} element removed`, List)
								end
								PushAndPop.hold.active = false
								
								for _, value1 in PushAndPop.held do
									table.insert(PushAndPop.pending, value1)
								end
								table.clear(PushAndPop.held)
								local PushName: string = `push {cas4.route} {Text}`
								local JoinedRunResult = joinedRun(AdvanceResult, (advance(PushAndPop, nil, true, nil, cas4.route)))
								local WithinFunction = LayoutComparisonModule.within
								local v9 = "Surface-%*"
								local Route1 = cas4.route
								local Initial1 = nil
								
								for _, container2 in LayoutCasesModule.containers do
									if container2.screen == Route1 then
										Initial1 = container2.initial or container2.subtabs[1]
										openHits(t, PushName, PushAndPop, JoinedRunResult, MotionOfResult, WithinFunction((v9:format(Initial1))))
										local SampledResult1 = LayoutComparisonModule.sampled(PushAndPop.holder, { shouldIncludeHidden = true })
										local SurfacesOfFunction = LayoutComparisonModule.surfacesOf
										local Route11 = cas4.route
										local Initial2 = nil
										
										for _, container1 in LayoutCasesModule.containers do
											if container1.screen == Route11 then
												Initial2 = container1.initial or container1.subtabs[1]
												local Covered = SurfacesOfFunction(SampledResult1, Initial2).covered
												local AdvanceResult1 = advance(PushAndPop, function()
													-- upvalues: PushAndPop (copy)
													PushAndPop.app.shell.commands.goBack()
												end, true)
												
												for _, value2 in {
													{ label = "R1", sample = AdvanceResult1.frames[1] },
													{ label = "Rs", sample = AdvanceResult1.settled }
												} do
													LayoutComparisonModule.sameFrame(t, `pop {cas4.route} {Text} window B {value2.label} vs after the release`, SampledResult1, value2.sample, LayoutComparisonModule.both(LayoutComparisonModule.notSlot, Covered), MotionOfResult)
													LayoutComparisonModule.sameFrame(t, `pop {cas4.route} {Text} window B shell {value2.label} vs before the push`, SampledResult, value2.sample, LayoutComparisonModule.both(LayoutComparisonModule.notSlot, SurfacesOfResult.outside), MotionOfResult)
												end
												LayoutComparisonModule.remounted(t, `pop {cas4.route} {Text} window B`, SampledResult1, AdvanceResult1.frames[1], LayoutComparisonModule.both(LayoutComparisonModule.notSlot, Covered))
												LayoutComparisonModule.remounted(t, `pop {cas4.route} {Text} window B shell`, SampledResult, AdvanceResult1.frames[1], LayoutComparisonModule.both(LayoutComparisonModule.notSlot, SurfacesOfResult.outside))
												settleCase(`{cas4.route} (push and pop) at {Text}`, t)
												
												return
											end
										end
										Initial2 = Route11
									end
								end
								Initial1 = Route1
							end
						end
						Initial = Route
					end
				})
			end
		elseif RouteSelectionModule.isCaseSelected(cas4) then
			lend(startOf(cas4), Inputs, {
				block = "open",
				kind = "reads",
				title = `{cas4.route} ({cas4.open}) at {Text}`,
				references = {},
				run = function(p25)
					-- upvalues: borrow (copy), cas4 (copy), Tbl5 (copy), Text (copy), openHits (copy), motionOf (copy), settleCase (copy)
					local Open, Open2 = borrow(p25, "open", "reads")
					local List = {}
					
					if cas4.open == "present" then
						local TransientBodyName: string = `TransientBody-{cas4.route}`
						local Flag = false
						
						for _, value in (Tbl5[Open2] or Open2.settled).byInstance do
							if value.testId == TransientBodyName then
								Flag = true
								break
							end
						end
						if not Flag then
							table.insert(List, `open {cas4.route} {Text}: TransientBody-{cas4.route} not in the sampled frame`)
						end
					end
					openHits(List, `open {cas4.route} {Text}`, Open, Open2, (motionOf(cas4)))
					p25.inUse = false
					settleCase(`{cas4.route} ({cas4.open}) at {Text}`, List)
				end
			})
		end
	end
end
for _, cas in LayoutCases.cases do
	local Start = startOf(cas)
	
	for _, value24 in t1 do
		local Text1: string = `{cas.route} ({cas.open}): {value24.name}`
		lend(Start, value24.from, {
			block = "adapted",
			kind = "ends",
			title = Text1,
			references = { value24.to },
			run = function(p25)
				-- upvalues: motionOf (copy), cas (copy), LayoutComparisonModule (copy), Start (copy), value24 (copy), nameOf (copy), t5 (copy), RelativeToRegionsResults (copy), t6 (copy), borrow (copy), unstableStory (copy), Tbl5 (copy), advance (copy), SignalsExperimentalModule (copy), Insets1 (ref), Tbl (copy), v2 (ref), afterAutoFocus (copy), Count1 (ref), Text1 (copy), ExpectFunction (copy)
				local MotionOfResult = motionOf(cas)
				local NotSlot = LayoutComparisonModule.notSlot
				local To = value24.to
				local Text: string = `{Start.key}|{if To.tokenScale == nil then nameOf(To) else `{nameOf(To)} scale {To.tokenScale}`}`
				local Entry = t5[Text]
				
				if Entry == nil then
					error(`no fresh mount at {Text}: a case's references are built in its fixture's beforeAll`)
				end
				local RelativeToRegionsResult = RelativeToRegionsResults[Text]
				local Entry1 = t6[Text]
				local From = value24.from
				local Text1: string = `{Start.key}|{if From.tokenScale == nil then nameOf(From) else `{nameOf(From)} scale {From.tokenScale}`}`
				local Entry2 = t5[Text1]
				
				if Entry2 == nil then
					error(`no fresh mount at {Text1}: a case's references are built in its fixture's beforeAll`)
				end
				local RelativeToRegionsResult1 = RelativeToRegionsResults[Text1]
				local Entry3 = t6[Text1]
				local Adapted, Adapted2 = borrow(p25, "adapted", "ends")
				local UnstableStoryResult = unstableStory(Tbl5[Adapted2] or Adapted2.settled, value24.name)
				local List = {}
				
				for _, value in {
					{
						label = `{cas.route} {value24.name}`,
						from = value24.from,
						to = value24.to,
						fresh = Entry,
						relative = RelativeToRegionsResult,
						scroll = Entry1
					},
					{
						label = `{cas.route} back`,
						from = value24.to,
						to = value24.from,
						fresh = Entry2,
						relative = RelativeToRegionsResult1,
						scroll = Entry3
					}
				} do
					local AfterAutoFocusResult = afterAutoFocus(Adapted, value.to, (advance(Adapted, function()
						-- upvalues: Adapted (copy), value (copy), SignalsExperimentalModule (upval), Insets1 (upval), Tbl (upval), v2 (upval)
						local From = value.from
						local To = value.to
						SignalsExperimentalModule.batch(function()
							-- upvalues: To (copy), From (copy), Adapted (copy), Insets1 (upval), Tbl (upval), v2 (upval)
							if To.viewport ~= From.viewport or To.orientation ~= From.orientation then
								Adapted.root.Size = UDim2.fromOffset(To.viewport.X, To.viewport.Y)
								Adapted.holder.Size = UDim2.fromOffset(To.viewport.X, To.viewport.Y)
								Adapted.store.setViewportSize(To.viewport, To.orientation)
							end
							if To.insets ~= From.insets then
								Insets1 = To.insets
								
								for i in table.clone(Tbl) do
									i()
								end
							end
							if To.touch ~= From.touch then
								Adapted.input.setTouchEnabled(To.touch)
							end
							if To.inputMode ~= From.inputMode then
								Adapted.input.setLastInputMode(To.inputMode)
								Adapted.input.setPreferredInput(if To.inputMode == "Focus" then "Directional" else "Pointer")
								
								if To.inputMode ~= "Focus" then
									v2.coreGui.setSelection(nil)
								end
							end
						end)
						Adapted.inputs = To
					end)))
					
					if not AfterAutoFocusResult.isSettledInFrames then
						table.insert(List, `{value.label}: never settled in {120} frames`)
					end
					local VirtualizedByVisibleResult, VirtualizedByVisibleResult2 = LayoutComparisonModule.virtualizedByVisible(AfterAutoFocusResult.settled)
					local List1 = {}
					
					for i, value1 in VirtualizedByVisibleResult2 do
						if value.scroll[i] ~= value1 then
							table.insert(List1, `{i}: {value1}, fresh mount {value.scroll[i] or "none"}`)
						end
					end
					LayoutComparisonModule.add(List, `{value.label} settled vs fresh mount scroll position`, List1)
					LayoutComparisonModule.sameFrame(List, `{value.label} settled vs fresh mount`, LayoutComparisonModule.relativeToRegions(VirtualizedByVisibleResult, MotionOfResult), value.relative, NotSlot, {})
					LayoutComparisonModule.samePaths(List, `{value.label} settled vs fresh mount`, VirtualizedByVisibleResult, value.fresh, NotSlot)
					LayoutComparisonModule.sameElements(List, `{value.label} settled vs fresh mount`, VirtualizedByVisibleResult, value.fresh, NotSlot)
					LayoutComparisonModule.restsAtTarget(List, value.label, VirtualizedByVisibleResult, value.fresh, MotionOfResult)
				end
				p25.inUse = false
				
				if UnstableStoryResult then
					Count1 += 1
					print(`{Text1}: tied to {UnstableStoryResult} ({if #List == 0 then "passed" else `{#List} hits`} this run)`)
					
					return
				else
					ExpectFunction(List).toEqual({})
				end
			end
		})
	end
end
for _, cas1 in LayoutCases.cases do
	if cas1.open == "present" then
		for _, value25 in t4 do
			lend(startOf(cas1), value25, {
				block = "content",
				kind = "reads",
				title = `{cas1.route} shows its content at {matrixName(value25)}`,
				references = {},
				run = function(p26)
					-- upvalues: borrow (copy), contentHits (copy), cas1 (copy), ExpectFunction (copy)
					local Content, Content2 = borrow(p26, "content", "reads")
					local t = {}
					contentHits(t, `{cas1.route} content`, Content, Content2, { `TransientBody-{cas1.route}`, "SpotlightSurface" })
					p26.inUse = false
					ExpectFunction(t).toEqual({})
				end
			})
		end
	end
end
for _, cas2 in LayoutCases.cases do
	local Opens = cas2.opens or {}
	for _, open in Opens do
		for _, value12 in t4 do
			if open.untriggered == nil and (open.hover == nil or value12.inputMode == "Cursor") then
				for _, value in { false, true } do
					lend(startOf(cas2), value12, {
						block = "opens",
						kind = "ends",
						title = `{cas2.route} opens {open.name} at {matrixName(value12)}{if value then " scrolled low" else ""}`,
						references = {},
						run = function(p26)
							-- upvalues: borrow (copy), ExpectFunction (copy), opensRun (copy), cas2 (copy), open (copy), value12 (copy), motionOf (copy), value (copy)
							ExpectFunction((opensRun(borrow(p26, "opens", "ends"), cas2.route, open, value12.viewport.X, motionOf(cas2), value))).toEqual({})
						end
					})
				end
			end
		end
	end
end
for i1, value2 in List3 do
	describeIn(i1, value2.start.title, function()
		-- upvalues: dependencyOrder (copy), value2 (copy), sharedMount (copy)
		for _, value in dependencyOrder(value2) do
			local ByInput = value2.byInputs[value]
			local List = {}
			local List1 = {}
			
			for _, borrower in ByInput.borrowers do
				if borrower.kind == "reads" then
					table.insert(List, borrower)
				end
			end
			for _, borrower1 in ByInput.borrowers do
				if borrower1.kind == "ends" then
					table.insert(List1, borrower1)
				end
			end
			local List2 = { List }
			
			for i, value1 in List1 do
				if i == 1 then
					table.insert(List, value1)
				else
					table.insert(List2, { value1 })
				end
			end
			for i1, value3 in List2 do
				sharedMount(`at {value}{if i1 > 1 then ` (mount {i1})` else ""}`, value2.start, ByInput.inputs, value3)
			end
		end
	end)
end
describeIn(1, "first frame equals settled frame, a covered page keeps its layout", function()
	-- upvalues: LayoutCases (copy), t3 (copy), ItFunction (copy), mount (copy), advance (copy), ActFunction (copy), openHits (copy), LayoutComparisonModule (copy), DiffLayoutFunction (copy), settleCase (copy), LayoutCasesModule (copy), RouteSelectionModule (copy), motionOf (copy), MissingLayoutFunction (copy)
	for _, container in LayoutCases.containers do
		for _, value in t3 do
			local Text: string = `{value.viewport.X}{if value.textSize == nil then "" else ` {value.textSize.Name} text`}`
			ItFunction(`{container.screen} view switches at {Text}`, function()
				-- upvalues: mount (upval), value (copy), advance (upval), ActFunction (upval), container (copy), LayoutCases (upval), openHits (upval), Text (copy), LayoutComparisonModule (upval), DiffLayoutFunction (upval), settleCase (upval)
				local MountResult = mount(value)
				advance(MountResult, nil)
				ActFunction(function()
					-- upvalues: MountResult (copy), container (upval)
					MountResult.app.shell.commands.navigate(container.screen, container.routeParameters)
				end)
				local t = {}
				
				for i = #container.subtabs, 1, -1 do
					local Subtab = container.subtabs[i]
					local Settled = advance(MountResult, nil).settled
					local AdvanceResult = advance(MountResult, function()
						-- upvalues: MountResult (copy), Subtab (copy), container (upval)
						MountResult.app.shell.commands.navigate(Subtab, container.routeParameters)
					end)
					local Copy = table.clone(LayoutCases.shellMotion)
					table.move(container.motion or {}, 1, #(container.motion or {}), #Copy + 1, Copy)
					openHits(t, `switch to {Subtab} {Text}`, MountResult, AdvanceResult, Copy)
					local BothResult = LayoutComparisonModule.both(LayoutComparisonModule.notSlot, LayoutComparisonModule.within("AppTopBar"))
					
					for i1, frame in AdvanceResult.frames do
						LayoutComparisonModule.add(t, `switch to {Subtab} {Text} bar F{i1}`, LayoutComparisonModule.changeLines(DiffLayoutFunction(LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(Settled, Copy), BothResult), LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(frame, Copy), BothResult), "key")))
					end
				end
				settleCase(`{container.screen} view switches at {Text}`, t)
			end, 900000)
		end
	end
	for _, container1 in LayoutCasesModule.containers do
		for _, subtab in container1.subtabs do
			if subtab ~= (container1.initial or container1.subtabs[1]) then
				for _, cas in LayoutCasesModule.cases do
					if cas.open == "push" and cas.route ~= container1.screen and RouteSelectionModule.isCoveredSelected(container1, cas) then
						for _, value1 in t3 do
							local Message: string = `{subtab} covered by {cas.route} (push and Back) at {`{value1.viewport.X}{if value1.textSize == nil then "" else ` {value1.textSize.Name} text`}`}`
							ItFunction(Message, function()
								-- upvalues: mount (upval), value1 (copy), advance (upval), ActFunction (upval), container1 (copy), subtab (copy), LayoutComparisonModule (upval), cas (copy), LayoutCasesModule (upval), motionOf (upval), Message (copy), DiffLayoutFunction (upval), MissingLayoutFunction (upval), settleCase (upval)
								local MountResult = mount(value1)
								advance(MountResult, nil)
								ActFunction(function()
									-- upvalues: MountResult (copy), container1 (upval)
									MountResult.app.shell.commands.navigate(container1.screen, container1.routeParameters)
								end)
								advance(MountResult, function()
									-- upvalues: MountResult (copy), subtab (upval), container1 (upval)
									MountResult.app.shell.commands.navigate(subtab, container1.routeParameters)
								end)
								advance(MountResult, nil)
								local SampledResult = LayoutComparisonModule.sampled(MountResult.holder, { shouldIncludeHidden = true })
								local SurfacesOfFunction = LayoutComparisonModule.surfacesOf
								local Route = cas.route
								local Initial = nil
								
								for _, container in LayoutCasesModule.containers do
									if container.screen == Route then
										Initial = container.initial or container.subtabs[1]
										local SurfacesOfResult = SurfacesOfFunction(SampledResult, Initial)
										local Covered = SurfacesOfResult.covered
										local FilteredResult = LayoutComparisonModule.filtered(SampledResult, LayoutComparisonModule.both(LayoutComparisonModule.notSlot, Covered))
										MountResult.stepRequestCap = 1
										local MotionOfResult = motionOf(cas)
										local t = {}
										MountResult.hold.active = true
										local AdvanceResult = advance(MountResult, function()
											-- upvalues: MountResult (copy), cas (upval)
											if cas.open ~= "initial" then
												MountResult.app.shell.commands.navigate(cas.route, cas.routeParameters)
											end
										end, true)
										local Copy = table.clone(AdvanceResult.frames)
										table.insert(Copy, AdvanceResult.settled)
										
										for i1, value2 in Copy do
											LayoutComparisonModule.add(t, `{Message} window A F{i1}`, LayoutComparisonModule.changeLines(DiffLayoutFunction(LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(SampledResult, MotionOfResult), Covered), LayoutComparisonModule.filtered(LayoutComparisonModule.relativeToRegions(value2, MotionOfResult), Covered), "instance")))
											LayoutComparisonModule.add(t, `{Message} window A F{i1} element removed`, MissingLayoutFunction(FilteredResult, value2))
										end
										MountResult.hold.active = false
										
										for _, value4 in MountResult.held do
											table.insert(MountResult.pending, value4)
										end
										table.clear(MountResult.held)
										advance(MountResult, nil, true, nil, cas.route)
										local SampledResult1 = LayoutComparisonModule.sampled(MountResult.holder, { shouldIncludeHidden = true })
										local SurfacesOfFunction1 = LayoutComparisonModule.surfacesOf
										local Route1 = cas.route
										local Initial1 = nil
										
										for _, container2 in LayoutCasesModule.containers do
											if container2.screen == Route1 then
												Initial1 = container2.initial or container2.subtabs[1]
												local CoveredFunction = SurfacesOfFunction1(SampledResult1, Initial1).covered
												
												local function scrollState(SampledResult)
													-- upvalues: CoveredFunction (copy)
													local Messages = {}
													
													for i, value in SampledResult.byPath do
														if value.instance.ClassName == "ScrollingFrame" and CoveredFunction(value) then
															local ValueInstance = value.instance
															Messages[i] = `position {ValueInstance.CanvasPosition.Y} canvas {ValueInstance.AbsoluteCanvasSize.Y} window {ValueInstance.AbsoluteWindowSize.Y}`
														end
													end
													return Messages
												end
												
												local ScrollStateResult = scrollState(SampledResult1)
												local Copy1 = table.clone(MountResult.requested)
												local AdvanceResult1 = advance(MountResult, function()
													-- upvalues: MountResult (copy)
													MountResult.app.shell.commands.goBack()
												end, true)
												
												for _, value3 in {
													{ label = "R1", sample = AdvanceResult1.frames[1] },
													{ label = "Rs", sample = AdvanceResult1.settled }
												} do
													LayoutComparisonModule.sameFrame(t, `{Message} window B {value3.label} vs after the release`, SampledResult1, value3.sample, LayoutComparisonModule.both(LayoutComparisonModule.notSlot, CoveredFunction), MotionOfResult)
													LayoutComparisonModule.sameFrame(t, `{Message} window B shell {value3.label} vs before the push`, SampledResult, value3.sample, LayoutComparisonModule.both(LayoutComparisonModule.notSlot, SurfacesOfResult.outside), MotionOfResult)
												end
												LayoutComparisonModule.remounted(t, `{Message} window B`, SampledResult1, AdvanceResult1.frames[1], LayoutComparisonModule.both(LayoutComparisonModule.notSlot, CoveredFunction))
												LayoutComparisonModule.remounted(t, `{Message} window B shell`, SampledResult, AdvanceResult1.frames[1], LayoutComparisonModule.both(LayoutComparisonModule.notSlot, SurfacesOfResult.outside))
												local ScrollStateResult1 = scrollState(AdvanceResult1.settled)
												local List = {}
												
												for i2, value5 in ScrollStateResult do
													if ScrollStateResult1[i2] ~= value5 then
														table.insert(List, `{i2}: {value5} -> {ScrollStateResult1[i2] or "gone"}`)
													end
												end
												LayoutComparisonModule.add(t, `{Message} scroll extents`, List)
												local List1 = {}
												
												for i, value in MountResult.requested do
													if value ~= (Copy1[i] or 0) then
														table.insert(List1, `{i} x{value - (Copy1[i] or 0)}`)
													end
												end
												LayoutComparisonModule.add(t, `{Message} requests on Back`, List1)
												settleCase(Message, t)
												
												return
											end
										end
										Initial1 = Route1
									end
								end
								Initial = Route
							end, 900000)
						end
					end
				end
			end
		end
	end
end)
describeIn(2, "a virtualized list is compared by what is visible", function()
	-- upvalues: LayoutComparisonModule (copy), DiffLayoutFunction (copy), ItFunction (copy), ExpectFunction (copy)
	local function listSample(Height, List)
		-- upvalues: LayoutComparisonModule (upval)
		local ScrollFrame = Instance.new("ScrollingFrame")
		local Frame = Instance.new("Frame")
		Frame.Name = LayoutComparisonModule.VIRTUAL_STACK
		Frame.Parent = ScrollFrame
		local config = {
			count = 0,
			byPath = {},
			byKey = {},
			byInstance = {},
			unstable = {}
		}
		
		local function put(Frame, PageListEntryName, Key, TestId, Y, Height, IsOnScreen)
			-- upvalues: config (copy)
			local config1 = {
				isSelfDrawing = true,
				path = PageListEntryName,
				orderPath = PageListEntryName,
				key = Key,
				testId = TestId,
				instance = Frame,
				rect = { x = 0, width = 100, y = Y, height = Height },
				isOnScreen = IsOnScreen
			}
			config.byPath[PageListEntryName] = config1
			config.byInstance[Frame] = config1
			
			if Key then
				config.byKey[Key] = config1
			end
			config.count += 1
		end
		
		put(ScrollFrame, "/List/ScrollingFrame", nil, nil, 0, 300, true)
		put(Frame, "/List/ScrollingFrame/ViewRecyclerStack", nil, nil, 0, Height, true)
		
		for i, value in List do
			local Frame1 = Instance.new("Frame")
			Frame1.Name = value.host
			Frame1.Parent = Frame
			local PageListEntry = Instance.new("Frame")
			PageListEntry.Name = "PageListEntry"
			PageListEntry.Parent = Frame1
			local Tile = Instance.new("Frame")
			Tile.Name = "Tile"
			Tile.Parent = PageListEntry
			local ViewRecyclerStackName: string = `/List/ScrollingFrame/ViewRecyclerStack/{value.host}`
			local Height1 = value.height or 100
			put(Frame1, ViewRecyclerStackName, nil, nil, value.y, Height1, value.isOnScreen)
			put(PageListEntry, `{ViewRecyclerStackName}/PageListEntry`, `PageListEntry[{i}]`, "PageListEntry", value.y, Height1, value.isOnScreen)
			put(Tile, `{ViewRecyclerStackName}/PageListEntry/Tile`, `PageListEntry[{i}] > Tile[1]`, "Tile", value.y, Height1, value.isOnScreen)
		end
		return config
	end
	
	local function changes(p26, p27)
		-- upvalues: DiffLayoutFunction (upval), LayoutComparisonModule (upval)
		local List = {}
		
		for _, value in DiffLayoutFunction(LayoutComparisonModule.virtualizedByVisible(p26), LayoutComparisonModule.virtualizedByVisible(p27), "key") do
			table.insert(List, value.name)
		end
		return List
	end
	
	ItFunction("fails when a visible entry moves or resizes and passes when only off-screen entries differ", function()
		-- upvalues: listSample (copy), ExpectFunction (upval), changes (copy)
		local ListSampleResult = listSample(2059, {
			{ host = "ListItemViewFrame3", y = 0, isOnScreen = true },
			{ host = "ListItemViewFrame4", y = 100, isOnScreen = true },
			{
				host = "ListItemViewFrame5",
				y = 5000,
				isOnScreen = false
			}
		})
		ExpectFunction((changes(ListSampleResult, (listSample(1200, {
			{ host = "ListItemViewFrame9", y = 100, isOnScreen = true },
			{ host = "ListItemViewFrame8", y = 0, isOnScreen = true },
			{
				host = "ListItemViewFrame7",
				y = 4000,
				isOnScreen = false
			},
			{
				host = "ListItemViewFrame6",
				y = 6000,
				isOnScreen = false
			}
		}))))).toEqual({})
		ExpectFunction(#changes(ListSampleResult, (listSample(1200, {
			{ host = "ListItemViewFrame9", y = 130, isOnScreen = true },
			{ host = "ListItemViewFrame8", y = 0, isOnScreen = true }
		}))) > 0).toBe(true)
		ExpectFunction(#changes(ListSampleResult, (listSample(1200, {
			{
				host = "ListItemViewFrame9",
				y = 100,
				height = 120,
				isOnScreen = true
			},
			{ host = "ListItemViewFrame8", y = 0, isOnScreen = true }
		}))) > 0).toBe(true)
	end)
end)

local function firstSelectionHits(Route, Inputs, p26, Callback)
	-- upvalues: mount (copy), advance (copy), v2 (ref), v3 (ref), contentSelectables (copy), WaitUntilModule (copy), WaitFrame (copy), inChrome (copy)
	local List = {}
	local MountResult = mount(Inputs)
	MountResult.input.setPreferredInput("Directional")
	advance(MountResult, nil)
	local CoreGui = v2.coreGui
	CoreGui.setSelection(nil)
	local List1 = {}
	local SelectionChangedConnection = CoreGui.SelectionChanged:Connect(function()
		-- upvalues: CoreGui (copy), List1 (copy)
		local Selection = CoreGui.getSelection()
		
		if Selection ~= nil then
			table.insert(List1, Selection)
		end
	end)
	v3 = p26
	advance(MountResult, function()
		-- upvalues: Callback (copy), MountResult (copy)
		Callback(MountResult)
	end)
	v3 = 0
	local ContentSelectablesResult: number = contentSelectables(MountResult)
	
	if ContentSelectablesResult > 0 then
		WaitUntilModule(function(): boolean
			-- upvalues: List1 (copy)
			return #List1 > 0
		end, "auto-focus's first selection", nil, WaitFrame)
	end
	SelectionChangedConnection:Disconnect()
	local Entry = List1[1]
	
	if Entry ~= nil then
		if inChrome(Entry) then
			table.insert(List, `{Route}: the first selection is in the header or navigation: {Entry:GetFullName()}`)
			
			return List
		end
		if not Entry:IsDescendantOf(MountResult.holder) then
			table.insert(List, `{Route}: the first selection is outside the app: {Entry:GetFullName()}`)
		end
	elseif ContentSelectablesResult > 0 then
		table.insert(List, `{Route}: {ContentSelectablesResult} Selectables in the content, but nothing was selected`)
		
		return List
	end
	return List
end

describeIn(4, "a page that declares default focus selects inside its content first", function()
	-- upvalues: Tbl3 (copy), LayoutCases (copy), ItFunction (copy), ExpectFunction (copy), firstSelectionHits (copy)
	local Copy = table.clone(Tbl3)
	
	for i, value in { inputMode = "Focus" } do
		Copy[i] = value
	end
	for _, value1 in { 0, 0.25 } do
		local Data025SLate: string = if value1 > 0 then ", data 0.25 s late" else ""
		for _, cas in LayoutCases.cases do
			if cas.declaresFocus then
				ItFunction(`{cas.route} ({cas.open}{Data025SLate})`, function()
					-- upvalues: ExpectFunction (upval), firstSelectionHits (upval), cas (copy), Copy (copy), value1 (copy)
					ExpectFunction((firstSelectionHits(cas.route, Copy, value1, function(p26)
						-- upvalues: cas (upval)
						if cas.open ~= "initial" then
							p26.app.shell.commands.navigate(cas.route, cas.routeParameters)
						end
					end))).toEqual({})
				end, 900000)
			end
		end
		for _, container in LayoutCases.containers do
			local FocusSubtabs = container.focusSubtabs or {}
			for _, focusSubtab in FocusSubtabs do
				ItFunction(`{container.screen} view {focusSubtab}{Data025SLate}`, function()
					-- upvalues: ExpectFunction (upval), firstSelectionHits (upval), container (copy), focusSubtab (copy), Copy (copy), value1 (copy)
					ExpectFunction((firstSelectionHits(`{container.screen} {focusSubtab}`, Copy, value1, function(p26)
						-- upvalues: container (upval), focusSubtab (upval)
						p26.app.shell.commands.navigate(container.screen, container.routeParameters)
						p26.app.shell.commands.navigate(focusSubtab, container.routeParameters)
					end))).toEqual({})
				end, 900000)
			end
		end
	end
end)
local Pages = ScrollCasesModule.pages

local function scrollerOf(p26, p27)
	-- upvalues: Tbl4 (copy)
	for _, value in p26.byPath do
		if value.testId == "PageScroller" and Tbl4[value.instance] == p27 then
			return value.instance
		end
	end
	return nil
end


local function scrollerHits(List, OpenName, p28, Route, p29)
	-- upvalues: Tbl6 (copy), scrollerOf (copy), Tbl5 (copy)
	local v10 = p29
	local Flag = false
	local Entry = Tbl6[p28] or p28.frames
	local Flag1 = nil
	for i, value in Entry do
		local ScrollerOfResult = scrollerOf(value, Route)
		
		if ScrollerOfResult ~= nil then
			if v10 ~= nil and ScrollerOfResult ~= v10 then
				table.insert(List, `{OpenName} F{i}: the scroller is a new instance`)
			end
			v10 = v10 or ScrollerOfResult
		elseif v10 == nil then
			if not Flag then
				Flag1 = false
				
				for _, value1 in value.byPath do
					if value1.testId == `Surface-{Route}` then
						Flag1 = true
						break
					end
				end
				if Flag1 then
					Flag = true
					table.insert(List, `{OpenName} F{i}: no scroller on the first frame that draws the surface`)
				end
			end
		else
			table.insert(List, `{OpenName} F{i}: the scroller is gone`)
		end
	end
	local ScrollerOfResult = scrollerOf(Tbl5[p28] or p28.settled, Route)
	
	if ScrollerOfResult == nil or v10 ~= nil and ScrollerOfResult ~= v10 then
		table.insert(List, `{OpenName}: the settled frame has {if ScrollerOfResult == nil then "no scroller" else "a new scroller"}`)
	end
	return v10
end

describeIn(3, "a Scroll page keeps its scroller", function()
	-- upvalues: LayoutCases (copy), Pages (copy), t3 (copy), ItFunction (copy), caseTie (copy), mount (copy), advance (copy), scrollerHits (copy), ExpectFunction (copy)
	for _, cas in LayoutCases.cases do
		local Page = Pages[cas.route]
		
		if Page ~= nil and cas.open ~= "present" then
			for _, value in t3 do
				local Text: string = `{value.viewport.X}{if value.textSize == nil then "" else ` {value.textSize.Name} text`}`
				local Text1: string = `{cas.route} ({if cas.open == "push" then "push and pop" else cas.open}) at {Text}`
				ItFunction(Text1, function()
					-- upvalues: caseTie (upval), Text1 (copy), mount (upval), value (copy), advance (upval), cas (copy), scrollerHits (upval), Text (copy), Page (copy), ExpectFunction (upval)
					local CaseTieResult = caseTie(Text1)
					
					if CaseTieResult ~= nil then
						print(`{Text1}: scroller check skipped, tied to {CaseTieResult}`)
						
						return
					end
					local List = {}
					local MountResult = mount(value)
					local ScrollerHitsResult = scrollerHits(List, `{cas.route} {Text} open`, if cas.open == "initial" then advance(MountResult, nil, true) else advance(MountResult, function()
						-- upvalues: MountResult (copy), cas (upval)
						if cas.open ~= "initial" then
							MountResult.app.shell.commands.navigate(cas.route, cas.routeParameters)
						end
					end, true, nil, cas.route), cas.route, nil)
					
					if Page.pullToRefresh and Page.retapRefreshes and (cas.open == "initial" or cas.open == "switch") then
						local Total = 0
						
						for _, value1 in MountResult.requested do
							Total += value1
						end
						local AdvanceResult = advance(MountResult, function()
							-- upvalues: MountResult (copy), cas (upval)
							MountResult.app.shell.commands.pressTab(cas.route)
						end, true)
						local Total1 = 0
						
						for _, value2 in MountResult.requested do
							Total1 += value2
						end
						if Page.hasData and Total1 <= Total then
							table.insert(List, `{cas.route} {Text} refresh: the re-tap sent no request`)
						end
						if not AdvanceResult.isSettledInFrames then
							table.insert(List, `{cas.route} {Text} refresh: never settled in {120} frames`)
						end
						scrollerHits(List, `{cas.route} {Text} refresh`, AdvanceResult, cas.route, ScrollerHitsResult)
					end
					ExpectFunction(List).toEqual({})
				end, 900000)
			end
		end
	end
end)
describeIn(2, "what a page opens is final on its first frame", function()
	-- upvalues: LayoutCases (copy), t4 (copy), ItFunction (copy), mount (copy), advance (copy), ExpectFunction (copy), opensRun (copy)
	for _, container in LayoutCases.containers do
		local Opens = container.opens or {}
		for _, open in Opens do
			for _, value in t4 do
				if open.untriggered == nil and (open.hover == nil or value.inputMode == "Cursor") then
					for _, value1 in { false, true } do
						ItFunction(`{`{container.screen} {open.view}`} opens {open.name} at {`{value.viewport.X}x{value.viewport.Y}` .. (if value.insets.top > 0 then ` top inset {value.insets.top}` else "") .. (if value.tokenScale == nil then "" else ` scale {value.tokenScale}`)}{if value1 then " scrolled low" else ""}`, function()
							-- upvalues: mount (upval), value (copy), advance (upval), container (copy), open (copy), LayoutCases (upval), ExpectFunction (upval), opensRun (upval), value1 (copy)
							local MountResult = mount(value)
							advance(MountResult, nil)
							advance(MountResult, function()
								-- upvalues: MountResult (copy), container (upval)
								MountResult.app.shell.commands.navigate(container.screen, container.routeParameters)
							end)
							advance(MountResult, function()
								-- upvalues: MountResult (copy), open (upval), container (upval)
								MountResult.app.shell.commands.navigate(open.view, container.routeParameters)
							end)
							local Copy = table.clone(LayoutCases.shellMotion)
							table.move(container.motion or {}, 1, #(container.motion or {}), #Copy + 1, Copy)
							ExpectFunction((opensRun(MountResult, open.view, open, value.viewport.X, Copy, value1))).toEqual({})
						end, 900000)
					end
				end
			end
		end
	end
end)
describeIn(4, "what a package's transient opens is final on its first frame", function()
	-- upvalues: LayoutCases (copy), t4 (copy), ItFunction (copy), Flag (ref), mount (copy), advance (copy), ExpectFunction (copy), opensRun (copy)
	for _, featureOpen in LayoutCases.featureOpens do
		for _, value in t4 do
			if featureOpen.untriggered == nil and (featureOpen.hover == nil or value.inputMode == "Cursor") then
				for _, value1 in { false, true } do
					ItFunction(`{`{featureOpen.package} opens {featureOpen.name} on {featureOpen.route}`} at {`{value.viewport.X}x{value.viewport.Y}` .. (if value.insets.top > 0 then ` top inset {value.insets.top}` else "") .. (if value.tokenScale == nil then "" else ` scale {value.tokenScale}`)}{if value1 then " scrolled low" else ""}`, function()
						-- upvalues: Flag (upval), mount (upval), value (copy), advance (upval), featureOpen (copy), LayoutCases (upval), ExpectFunction (upval), opensRun (upval), value1 (copy)
						Flag = true
						local MountResult = mount(value)
						advance(MountResult, nil)
						advance(MountResult, function()
							-- upvalues: MountResult (copy), featureOpen (upval)
							MountResult.app.shell.commands.navigate(featureOpen.route, featureOpen.routeParameters)
						end)
						ExpectFunction((opensRun(MountResult, featureOpen.route, featureOpen, value.viewport.X, table.clone(LayoutCases.shellMotion), value1))).toEqual({})
					end, 900000)
				end
			end
		end
	end
end)
describeIfInitial(5, "the shell's frames are final on the first frame", function()
	-- upvalues: t (copy), ItFunction (copy), mount (copy), advance (copy), LayoutComparisonModule (copy), shellFrame (copy), ExpectFunction (copy)
	for _, value in t do
		ItFunction(`{value.name}`, function()
			-- upvalues: mount (upval), value (copy), advance (upval), LayoutComparisonModule (upval), shellFrame (upval), ExpectFunction (upval)
			local AdvanceResult = advance(mount(value.inputs), nil)
			local t = {}
			local BothResult = LayoutComparisonModule.both(LayoutComparisonModule.notSlot, shellFrame)
			
			for i = 2, #AdvanceResult.frames do
				LayoutComparisonModule.sameFrame(t, `shell {value.name} F1 vs F{i}`, AdvanceResult.frames[1], AdvanceResult.frames[i], BothResult, {})
			end
			ExpectFunction(AdvanceResult.isSettledInFrames).toBe(true)
			ExpectFunction(t).toEqual({})
		end, 900000)
	end
end)
describeIfInitial(5, "a nav placement switch is final on its first frame", function()
	-- upvalues: ItFunction (copy), mount (copy), Tbl2 (copy), LayoutComparisonModule (copy), shellFrame (copy), ExpectFunction (copy), advance (copy), SignalsExperimentalModule (copy), LayoutCases (copy)
	local list = {
		{
			name = "bottom bar -> rail (touch off, compact)",
			touch = false,
			inputMode = "Cursor"
		},
		{
			name = "rail -> bottom bar (touch on, compact)",
			touch = true,
			inputMode = "Touch"
		}
	}
	ItFunction("compact portrait, touch off and on", function()
		-- upvalues: mount (upval), Tbl2 (upval), LayoutComparisonModule (upval), shellFrame (upval), ExpectFunction (upval), advance (upval), list (copy), SignalsExperimentalModule (upval), LayoutCases (upval)
		local MountResult = mount(Tbl2)
		local List = {}
		local BothResult = LayoutComparisonModule.both(LayoutComparisonModule.notSlot, shellFrame)
		ExpectFunction(advance(MountResult, nil).isSettledInFrames).toBe(true)
		
		for _, value in list do
			local AdvanceResult = advance(MountResult, function()
				-- upvalues: SignalsExperimentalModule (upval), MountResult (copy), value (copy)
				SignalsExperimentalModule.batch(function()
					-- upvalues: MountResult (upval), value (upval)
					MountResult.input.setTouchEnabled(value.touch)
					MountResult.input.setLastInputMode(value.inputMode)
					MountResult.input.setPreferredInput(if value.inputMode == "Focus" then "Directional" else "Pointer")
				end)
			end)
			
			for i = 2, #AdvanceResult.frames do
				LayoutComparisonModule.sameFrame(List, `{value.name} F1 vs F{i}`, AdvanceResult.frames[1], AdvanceResult.frames[i], BothResult, LayoutCases.shellMotion)
			end
			if not AdvanceResult.isSettledInFrames then
				table.insert(List, `{value.name}: never settled in {120} frames`)
			end
		end
		ExpectFunction(List).toEqual({})
	end, 900000)
end)
describeIn(1, "a Foundation tie lasts while its story is open", function()
	-- upvalues: ItFunction (copy), LayoutCases (copy), LayoutComparisonModule (copy), ExpectFunction (copy)
	ItFunction("no tie names a story the lockfile's Foundation has fixed", function()
		-- upvalues: LayoutCases (upval), LayoutComparisonModule (upval), ExpectFunction (upval)
		local List = {}
		
		for _, storyTy in LayoutCases.storyTies do
			if (storyTy.tied or storyTy.unstable) and not LayoutComparisonModule.tieIsOpen(storyTy) then
				table.insert(List, `stale tie: remove the {storyTy.story} entry's tied/unstable (released in {storyTy.release})`)
			end
		end
		ExpectFunction(List).toEqual({})
	end)
end)
describeInAnyOf({ 3, 4, 5 }, "seeded: the harness's own guards", function()
	-- upvalues: AfterEachFunction (copy), destroy (copy), Mounts (ref), Destroyed (ref), Amounts (copy), WaitForLayoutModule (copy), LayoutComparisonModule (copy), ExpectFunction (copy), ItFunction (copy), openStart (copy), Start1 (ref), Tbl3 (copy), resetStateOf (copy), v5 (ref), borrow (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy)
	local List = {}
	local Config = nil
	AfterEachFunction(function()
		-- upvalues: Config (ref), destroy (upval), Mounts (upval), Destroyed (upval), Amounts (upval), List (copy)
		local Config1 = Config
		
		if Config1 ~= nil then
			Config = nil
			destroy()
			Mounts = Config1.mounts
			Destroyed = Config1.destroyed
			Amounts.seeded = Config1.remounts
		end
		for _, value in List do
			value:Destroy()
		end
		table.clear(List)
	end)
	
	local function firstVisibleHits(YOffset)
		-- upvalues: List (copy), WaitForLayoutModule (upval), LayoutComparisonModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, ScreenGui)
		local Root = Instance.new("Frame")
		Root.Name = "Root"
		Root.Size = UDim2.fromOffset(400, 300)
		Root.Parent = ScreenGui
		local Box = Instance.new("Frame")
		Box.Name = "Box"
		Box.Size = UDim2.fromOffset(100, 50)
		Box.Position = UDim2.fromOffset(0, YOffset)
		Box.Visible = false
		Box.Parent = Root
		WaitForLayoutModule(Root)
		local SampledResult = LayoutComparisonModule.sampled(Root)
		Box.Visible = true
		WaitForLayoutModule(Root)
		local SampledResult1 = LayoutComparisonModule.sampled(Root)
		Box.Position = UDim2.fromOffset(0, 0)
		WaitForLayoutModule(Root)
		local SampledResult2 = LayoutComparisonModule.sampled(Root)
		local t = {}
		LayoutComparisonModule.sameFrame(t, "seeded", SampledResult1, SampledResult2, function(): boolean
			return true
		end, {}, nil)
		
		return t, SampledResult.byInstance[Box] ~= nil
	end
	
	local function v478()
		-- upvalues: firstVisibleHits (copy), ExpectFunction (upval)
		local FirstVisibleHitsResult, FirstVisibleHitsResult2 = firstVisibleHits(20)
		ExpectFunction(FirstVisibleHitsResult2).toBe(false)
		ExpectFunction(#FirstVisibleHitsResult > 0).toBe(true)
		ExpectFunction(string.find(FirstVisibleHitsResult[1], "Box", 1, true) ~= nil).toBe(true)
		ExpectFunction((firstVisibleHits(0))).toEqual({})
	end
	
	ItFunction("a stale rect on an element that becomes visible still fails", function()
		-- upvalues: v478 (copy)
		v478()
	end)
	
	local function _()
		-- upvalues: Amounts (upval), Config (ref), Mounts (upval), Destroyed (upval), openStart (upval), Start1 (upval), Tbl3 (upval), resetStateOf (upval), v5 (upval), ExpectFunction (upval), borrow (upval)
		local Seeded = Amounts.seeded
		Config = {
			mounts = Mounts,
			destroyed = Destroyed,
			remounts = Seeded
		}
		local OpenStartResult, OpenStartResult2, OpenStartResult3 = openStart(Start1, Tbl3)
		local config = {
			changed = false,
			inUse = true,
			start = Start1,
			inputs = Tbl3,
			m = OpenStartResult,
			opened = OpenStartResult2,
			run = OpenStartResult3,
			state = resetStateOf(OpenStartResult)
		}
		v5 = config
		local Flag = false
		
		for _, Frame in OpenStartResult.holder:GetDescendants() do
			if Frame:IsA("Frame") and Frame.Visible then
				Frame.Visible = false
				Flag = true
				break
			end
		end
		ExpectFunction(Flag).toBe(true)
		local Destroyed1: number = Destroyed
		local Seeded1 = borrow(config, "seeded", "ends")
		ExpectFunction(Destroyed).toBe(Destroyed1 + 1)
		ExpectFunction(Seeded1 ~= OpenStartResult).toBe(true)
		ExpectFunction(Seeded1.holder:IsDescendantOf(game)).toBe(true)
		ExpectFunction(OpenStartResult.holder:IsDescendantOf(game)).toBe(false)
		ExpectFunction(Amounts.seeded).toBe((Seeded or 0) + 1)
	end
	
	local _ = function()
		-- upvalues: TypedReactModule (upval), ReactTestingLibraryModule (upval), ActFunction (upval), ExpectFunction (upval)
		local config = { first = 0, second = 0 }
		local t = {}
		
		local function Counter(p30)
			-- upvalues: TypedReactModule (upval), config (copy), t (copy)
			local UseStateResult, UseStateResult2 = TypedReactModule.useState(0)
			local Name = p30.name
			config[Name] += 1
			t[p30.name] = UseStateResult2
			
			return TypedReactModule.createElement("Frame", { Name = `{p30.name}{UseStateResult}` })
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(Counter, { name = "first" })).unmount()
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(Counter, { name = "second" }))
		local First = config.first
		local Second = config.second
		ActFunction(function()
			-- upvalues: t (copy)
			t.first(1)
		end)
		ExpectFunction(config.first).toBe(First)
		ExpectFunction(config.second).toBe(Second)
		RenderResult.unmount()
	end
end)
AfterAllFunction(function()
	-- upvalues: Count1 (ref), Amounts (copy), Mounts (ref), Count2 (ref)
	print(`LayoutStability: {Count1} tied cases (stories open, lplat.json dev.storyTies)`)
	local List = {}
	local Total = 0
	
	for i, amount in Amounts do
		table.insert(List, `{i} {amount}`)
		Total += amount
	end
	table.sort(List)
	print(`LayoutStability: {Total} remounts{if #List > 0 then ` ({table.concat(List, ", ")})` else ""}, {Mounts} app mounts, {Count2} of them shared`)
end)