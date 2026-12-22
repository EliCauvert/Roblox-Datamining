local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CollectionService = game:GetService("CollectionService")
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { left = 0, top = 0, right = 0, bottom = 0 }
local t = {}
local v1 = nil
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy), config (copy), t (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), config (upval), t (upval)
		local Signal, Signal2 = SignalsModule.createSignal(config)
		
		local function onChange()
			-- upvalues: Signal2 (copy), config (upval)
			Signal2(config)
		end
		
		t[onChange] = true
		
		return Signal, function()
			-- upvalues: t (upval), onChange (copy)
			t[onChange] = nil
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.HostDev.createStepFrame)(ReactTestingLibraryModule.act)
local List = {}
BeforeEachFunction(function()
	-- upvalues: v1 (ref), CreateFakeInputStoreModule (copy)
	v1 = CreateFakeInputStoreModule()
end)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function ScaledFoundationProvider(p1)
	-- upvalues: UseColorModeModule (copy), UseDeviceModule (copy), UseFoundationPreferencesModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		theme = UseColorModeModule(),
		device = UseDeviceModule(),
		preferences = UseFoundationPreferencesModule()
	}, p1.children)
end

local function _(Text: string): string
	return (string.gsub(string.gsub(Text, "^%a+://[^/]*", ""), "%?.*$", ""))
end

local config1 = {
	sortId = "sample",
	sortKind = "charts",
	pageContext = "Games"
}

local _ = function(_, p1)
	-- upvalues: Callback1 (copy), WaitUntilModule (copy)
	Callback1()
	WaitUntilModule(function(): boolean
		-- upvalues: p1 (copy)
		local v2 = false
		local SurfacesResult = p1.layout.surfaces(false)
		
		for _, value in { SurfacesResult.main, SurfacesResult.support } do
			for _, value1 in value do
				v2 = v2 or value1.isCurrent and not p1.layout.reveal(value1.entry).isShown(false)
			end
		end
		return not v2
	end, "every current entry's page shown", 60, Callback1)
end

local function mount(X, p2)
	-- upvalues: Callback (copy), RecordedFixturesModule (copy), PageFixturesModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ScaledFoundationProvider (copy), AppModule (copy), List (copy), Callback1 (copy)
	local _Vector2 = Vector2.new(X, 700)
	local LandscapeLeft = Enum.ScreenOrientation.LandscapeLeft
	local CallbackResult, CallbackResult2 = Callback({ viewport = _Vector2, orientation = LandscapeLeft }, {})
	local RecordedFixturesModuleResult = RecordedFixturesModule(PageFixturesModule)
	CallbackResult.respond(function(p3)
		-- upvalues: RecordedFixturesModuleResult (copy)
		local RecordedFixturesModuleResultEntry = RecordedFixturesModuleResult[string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", "")]
		
		return if RecordedFixturesModuleResultEntry then {
			ok = RecordedFixturesModuleResultEntry.status < 400,
			status = RecordedFixturesModuleResultEntry.status,
			body = RecordedFixturesModuleResultEntry.body,
			headers = {}
		} else { ok = true, status = 200, body = "", headers = {} }
	end)
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.Pages.PagesRoot),
		pageStrings = require(Parent.Pages.PagesStrings)
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(ScaledFoundationProvider, nil, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		})
	}))
	
	local function unmount()
		-- upvalues: ReactTestingLibraryModule (upval), AppModule1 (copy), CallbackResult2 (copy)
		ReactTestingLibraryModule.cleanup()
		AppModule1.destroy()
		CallbackResult2.destroy()
	end
	
	table.insert(List, unmount)
	Callback1()
	
	if p2 ~= "Home" then
		AppModule1.shell.commands.pressSubtab(p2 or "Games")
		Callback1()
	end
	return {
		app = AppModule1,
		result = RenderResult,
		unmount = unmount,
		setViewport = function(Vector)
			-- upvalues: RenderResult (copy), CallbackResult2 (copy), LandscapeLeft (copy)
			RenderResult.getByTestId("Root").Size = UDim2.fromOffset(Vector.X, Vector.Y)
			CallbackResult2.setViewportSize(Vector, LandscapeLeft)
		end
	}
end

local function subtabRowOf(ActiveHeaderKeyResult)
	-- upvalues: GetFunction (copy)
	local function find(p2)
		-- upvalues: find (copy)
		if p2.name == "ViewSwitcher" then
			return p2.viewModel
		end
		local FindResult = nil
		for _, child in p2.children do
			FindResult = find(child)
			
			if FindResult ~= nil then
				return FindResult
			end
		end
		return nil
	end
	
	local RootsResultEntry = GetFunction().roots()[ActiveHeaderKeyResult]
	local ViewModel = nil
	
	if RootsResultEntry == nil then
		ViewModel = nil
	elseif RootsResultEntry.name == "ViewSwitcher" then
		ViewModel = RootsResultEntry.viewModel
	else
		ViewModel = nil
		local FindResult = nil
		
		for _, child in RootsResultEntry.children do
			FindResult = find(child)
			
			if FindResult ~= nil then
				ViewModel = FindResult
				break
			end
		end
	end
	return function()
		-- upvalues: ViewModel (copy)
		return ViewModel
	end
end

local function tabs(Home, ActiveHeaderKeyResult)
	-- upvalues: subtabRowOf (copy)
	return {
		fill = subtabRowOf(ActiveHeaderKeyResult or Home.app.chrome.activeHeaderKey(false))(false).fillBehavior(false),
		divider = Home.result.getByTestId("--view-switcher--border").AbsoluteSize.X,
		instance = Home.result.getByTestId("--view-switcher")
	}
end

local function barOf(p3, ActiveHeaderKeyResult)
	local HeaderBarsResultEntry = p3.app.layout.focusFrames.headerBars(false)[ActiveHeaderKeyResult]
	local ChromeLayoutOfResult = p3.app.layout.chromeLayoutOf(ActiveHeaderKeyResult)
	
	return {
		bar = HeaderBarsResultEntry,
		position = HeaderBarsResultEntry.AbsolutePosition,
		size = HeaderBarsResultEntry.AbsoluteSize,
		height = ChromeLayoutOfResult.getHeight(false),
		scrollAwayHeight = ChromeLayoutOfResult.getScrollAwayHeight(false),
		liveHeight = ChromeLayoutOfResult.getLiveHeight(false),
		ratio = p3.app.scrollAway.headerRatioOf(ActiveHeaderKeyResult)(false),
		ownerFrame = p3.result.getByTestId(`HeaderKey-{ActiveHeaderKeyResult}`)
	}
end

local function testIdsWithin(Home, ActiveHeaderKeyResult)
	local ByTestId = Home.result.getByTestId(`HeaderKey-{ActiveHeaderKeyResult}`)
	local List = {}
	
	for _, value in Home.result.queryAllByTestId(function(_): boolean
		return true
	end, {}) do
		if value:IsDescendantOf(ByTestId) then
			table.insert(List, value)
		end
	end
	return List
end

local _ = function(p3, p4, p5): boolean
	-- upvalues: testIdsWithin (copy), CollectionService (copy)
	for _, value in testIdsWithin(p3, p4) do
		if CollectionService:HasTag(value, `data-testid={p5}`) then
			return true
		end
	end
	return false
end

local function nodesNamed(Name): number
	-- upvalues: GetFunction (copy)
	local Count = 0
	
	local function visit(p6)
		-- upvalues: Name (copy), Count (ref), visit (copy)
		if p6.name == Name then
			Count += 1
		end
		for _, child in p6.children do
			visit(child)
		end
	end
	
	for _, value in GetFunction().roots() do
		if value.name == Name then
			Count += 1
		end
		for _, child in value.children do
			visit(child)
		end
	end
	return Count
end

for _, value in { 1200, 500 } do
	DescribeFunction(`Home's Games view under a pushed sort detail at {value}`, function()
		-- upvalues: ItFunction (copy), mount (copy), value (copy), ExpectFunction (copy), Callback1 (copy), WaitUntilModule (copy), WaitForLayoutModule (copy), barOf (copy), tabs (copy), config1 (copy), testIdsWithin (copy), CollectionService (copy), subtabRowOf (copy), SignalsModule (copy), StepFramesModule (copy), nodesNamed (copy)
		ItFunction("leaves the covered page's bar, sub-tabs and top inset unchanged on a push, and its bar cannot be focused", function()
			-- upvalues: mount (upval), value (upval), ExpectFunction (upval), Callback1 (upval), WaitUntilModule (upval), WaitForLayoutModule (upval), barOf (upval), tabs (upval), config1 (upval)
			local MountResult = mount(value)
			local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(false)
			ExpectFunction(MountResult.result.getByTestId(`HeaderKey-{ActiveHeaderKeyResult}`).Visible).toBe(true)
			ExpectFunction(MountResult.app.chrome.headerBarOf(ActiveHeaderKeyResult)(false).headerKey).toBe(ActiveHeaderKeyResult)
			local _ = MountResult.result
			local App = MountResult.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App (copy)
				local v3 = false
				local SurfacesResult = App.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v3 = v3 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v3
			end, "every current entry's page shown", 60, Callback1)
			WaitForLayoutModule(MountResult.result.getByTestId("Root"))
			local BarOfResult = barOf(MountResult, ActiveHeaderKeyResult)
			local TabsResult = tabs(MountResult)
			MountResult.app.shell.commands.navigate("GamesList", config1)
			local _ = MountResult.result
			local App1 = MountResult.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App1 (copy)
				local v4 = false
				local SurfacesResult = App1.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v4 = v4 or value1.isCurrent and not App1.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v4
			end, "every current entry's page shown", 60, Callback1)
			local BarOfResult1 = barOf(MountResult, ActiveHeaderKeyResult)
			ExpectFunction(BarOfResult1.bar).toBe(BarOfResult.bar)
			ExpectFunction(BarOfResult1.position).toEqual(BarOfResult.position)
			ExpectFunction(BarOfResult1.size).toEqual(BarOfResult.size)
			ExpectFunction(BarOfResult1.height).toBe(BarOfResult.height)
			ExpectFunction(BarOfResult1.scrollAwayHeight).toBe(BarOfResult.scrollAwayHeight)
			ExpectFunction(BarOfResult1.liveHeight).toBe(BarOfResult.liveHeight)
			ExpectFunction(BarOfResult1.ratio).toBe(BarOfResult.ratio)
			ExpectFunction((tabs(MountResult, ActiveHeaderKeyResult))).toEqual(TabsResult)
			ExpectFunction(BarOfResult1.ownerFrame.Visible).toBe(false)
			ExpectFunction(BarOfResult1.ownerFrame.Interactable).toBe(false)
			local ActiveHeaderKeyResult1 = MountResult.app.chrome.activeHeaderKey(false)
			ExpectFunction(ActiveHeaderKeyResult1).never.toBe(ActiveHeaderKeyResult)
			ExpectFunction(MountResult.app.layout.focusFrames.headerBars(false)[ActiveHeaderKeyResult1]).never.toBe(BarOfResult.bar)
		end)
		ItFunction("keeps the covered bar's whole element set, sub-tabs included, across a push and its pop", function()
			-- upvalues: mount (upval), value (upval), testIdsWithin (upval), CollectionService (upval), ExpectFunction (upval), tabs (upval), subtabRowOf (upval), config1 (upval), Callback1 (upval), WaitUntilModule (upval)
			local Home = mount(value, "Home")
			local ActiveHeaderKeyResult = Home.app.chrome.activeHeaderKey(false)
			
			local function elements()
				-- upvalues: testIdsWithin (upval), Home (copy), ActiveHeaderKeyResult (copy), CollectionService (upval)
				local List = {}
				
				for _, value in testIdsWithin(Home, ActiveHeaderKeyResult) do
					table.insert(List, value:GetFullName() .. table.concat(CollectionService:GetTags(value)))
				end
				table.sort(List)
				
				return List
			end
			
			local function _()
				-- upvalues: testIdsWithin (upval), Home (copy), ActiveHeaderKeyResult (copy)
				local t = {}
				
				for _, value in testIdsWithin(Home, ActiveHeaderKeyResult) do
					t[value] = true
				end
				return t
			end
			
			local function expectSameInstances(List)
				-- upvalues: testIdsWithin (upval), Home (copy), ActiveHeaderKeyResult (copy), ExpectFunction (upval)
				local t = {}
				
				for _, value in testIdsWithin(Home, ActiveHeaderKeyResult) do
					t[value] = true
				end
				for i in List do
					ExpectFunction(t[i]).toBe(true)
				end
				for i1 in t do
					ExpectFunction(List[i1]).toBe(true)
				end
			end
			
			local ElementsResult = elements()
			local t = {}
			
			for _, value1 in testIdsWithin(Home, ActiveHeaderKeyResult) do
				t[value1] = true
			end
			local _Instance = tabs(Home).instance
			local v5 = subtabRowOf(ActiveHeaderKeyResult)(false)
			local Flag = false
			
			for _, value2 in testIdsWithin(Home, ActiveHeaderKeyResult) do
				if CollectionService:HasTag(value2, "data-testid=HeaderSubtabsSlot") then
					Flag = true
					break
				end
			end
			ExpectFunction(Flag).toBe(true)
			Home.app.shell.commands.navigate("GamesList", config1)
			local _ = Home.result
			local App = Home.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App (copy)
				local v6 = false
				local SurfacesResult = App.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v6 = v6 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v6
			end, "every current entry's page shown", 60, Callback1)
			local ByTestId = Home.result.getByTestId(`HeaderKey-{ActiveHeaderKeyResult}`)
			local Flag1 = false
			
			for _, value3 in testIdsWithin(Home, ActiveHeaderKeyResult) do
				if CollectionService:HasTag(value3, "data-testid=--view-switcher") then
					Flag1 = true
					break
				end
			end
			ExpectFunction(Flag1).toBe(true)
			local Flag2 = false
			
			for _, value4 in testIdsWithin(Home, ActiveHeaderKeyResult) do
				if CollectionService:HasTag(value4, "data-testid=HeaderSubtabsSlot") then
					Flag2 = true
					break
				end
			end
			ExpectFunction(Flag2).toBe(true)
			ExpectFunction(#elements()).toBe(#ElementsResult)
			ExpectFunction((elements())).toEqual(ElementsResult)
			expectSameInstances(t)
			ExpectFunction(ByTestId.Visible).toBe(false)
			Home.app.shell.commands.goBack(nil)
			Callback1()
			ExpectFunction((elements())).toEqual(ElementsResult)
			expectSameInstances(t)
			ExpectFunction(tabs(Home).instance).toBe(_Instance)
			ExpectFunction(subtabRowOf(ActiveHeaderKeyResult)(false)).toBe(v5)
		end)
		ItFunction("shows the pushed page's own bar at its resting top from its first frame", function()
			-- upvalues: mount (upval), value (upval), config1 (upval), Callback1 (upval), WaitUntilModule (upval), barOf (upval), ExpectFunction (upval), WaitForLayoutModule (upval)
			local MountResult = mount(value)
			local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(false)
			MountResult.app.shell.commands.navigate("GamesList", config1)
			local _ = MountResult.result
			local App = MountResult.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App (copy)
				local v7 = false
				local SurfacesResult = App.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v7 = v7 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v7
			end, "every current entry's page shown", 60, Callback1)
			local ActiveHeaderKeyResult1 = MountResult.app.chrome.activeHeaderKey(false)
			local BarOfResult = barOf(MountResult, ActiveHeaderKeyResult1)
			ExpectFunction(BarOfResult.ownerFrame.Visible).toBe(true)
			ExpectFunction(MountResult.app.chrome.headerBarOf(ActiveHeaderKeyResult1)(false).leadingAction).toBe("back")
			ExpectFunction(MountResult.app.chrome.headerBarOf(ActiveHeaderKeyResult1)(false).titleKey).never.toBe(MountResult.app.chrome.headerBarOf(ActiveHeaderKeyResult)(false).titleKey)
			WaitForLayoutModule(MountResult.result.getByTestId("Root"))
			local BarOfResult1 = barOf(MountResult, ActiveHeaderKeyResult1)
			ExpectFunction(BarOfResult.position).toEqual(BarOfResult1.position)
			ExpectFunction(BarOfResult.size).toEqual(BarOfResult1.size)
			ExpectFunction(BarOfResult.height).toBe(BarOfResult1.height)
		end)
		ItFunction("restores Home's page on pop with no remount, the same tabs on every frame, and its bar registered before focus reads it", function()
			-- upvalues: mount (upval), value (upval), barOf (upval), tabs (upval), config1 (upval), Callback1 (upval), WaitUntilModule (upval), SignalsModule (upval), StepFramesModule (upval), ExpectFunction (upval)
			local MountResult = mount(value)
			local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(false)
			local BarOfResult = barOf(MountResult, ActiveHeaderKeyResult)
			local TabsResult = tabs(MountResult)
			MountResult.app.shell.commands.navigate("GamesList", config1)
			local _ = MountResult.result
			local App = MountResult.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App (copy)
				local v8 = false
				local SurfacesResult = App.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v8 = v8 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v8
			end, "every current entry's page shown", 60, Callback1)
			local List = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p7)
				-- upvalues: MountResult (copy), List (copy)
				local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(p7)
				table.insert(List, {
					owner = ActiveHeaderKeyResult,
					bar = MountResult.app.layout.focusFrames.headerBars(p7)[ActiveHeaderKeyResult]
				})
			end)
			MountResult.app.shell.commands.goBack(nil)
			StepFramesModule(5, "the home header and its bar hold after Back", {
				step = Callback1,
				eachFrame = function()
					-- upvalues: ExpectFunction (upval), MountResult (copy), ActiveHeaderKeyResult (copy), tabs (upval), TabsResult (copy), barOf (upval), BarOfResult (copy)
					ExpectFunction(MountResult.app.chrome.activeHeaderKey(false)).toBe(ActiveHeaderKeyResult)
					ExpectFunction((tabs(MountResult))).toEqual(TabsResult)
					ExpectFunction(barOf(MountResult, ActiveHeaderKeyResult).bar).toBe(BarOfResult.bar)
				end
			})
			Effect()
			ExpectFunction(#List > 1).toBe(true)
			
			for _, value1 in List do
				ExpectFunction(value1.bar).never.toBeNil()
			end
			ExpectFunction(List[#List].owner).toBe(ActiveHeaderKeyResult)
			ExpectFunction(List[#List].bar).toBe(BarOfResult.bar)
		end)
		ItFunction("creates the widget ViewModels once per bar, not once per mounted entry", function()
			-- upvalues: mount (upval), value (upval), nodesNamed (upval), ExpectFunction (upval), config1 (upval), Callback1 (upval), WaitUntilModule (upval)
			local MountResult = mount(value)
			local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(false)
			local SearchHeaderWidget: number = nodesNamed("SearchHeaderWidget")
			ExpectFunction((nodesNamed("ViewSwitcher"))).toBe(1)
			MountResult.app.shell.commands.navigate("GamesList", config1)
			local _ = MountResult.result
			local App = MountResult.app
			Callback1()
			WaitUntilModule(function(): boolean
				-- upvalues: App (copy)
				local v9 = false
				local SurfacesResult = App.layout.surfaces(false)
				
				for _, value in { SurfacesResult.main, SurfacesResult.support } do
					for _, value1 in value do
						v9 = v9 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
					end
				end
				return not v9
			end, "every current entry's page shown", 60, Callback1)
			ExpectFunction((nodesNamed("SearchHeaderWidget"))).toBe(SearchHeaderWidget + 1)
			ExpectFunction((nodesNamed("ViewSwitcher"))).toBe(1)
			MountResult.app.shell.commands.goBack(nil)
			Callback1()
			ExpectFunction((nodesNamed("SearchHeaderWidget"))).toBe(SearchHeaderWidget)
			ExpectFunction(MountResult.app.chrome.activeHeaderKey(false)).toBe(ActiveHeaderKeyResult)
		end)
	end)
end
DescribeFunction("the covered bar's split-pane button at 1200", function()
	-- upvalues: ItFunction (copy), mount (copy), Callback1 (copy), ExpectFunction (copy), StepFramesModule (copy)
	ItFunction("stays hidden with no support content, across a push of a page that cannot split and its pop", function()
		-- upvalues: mount (upval), Callback1 (upval), ExpectFunction (upval), StepFramesModule (upval)
		local MountResult = mount(1200)
		MountResult.app.shell.layoutMode.setSupportPaneMode("collapsed")
		Callback1()
		local ActiveHeaderKeyResult = MountResult.app.chrome.activeHeaderKey(false)
		
		local function button()
			-- upvalues: MountResult (copy), ActiveHeaderKeyResult (copy)
			local ByTestId = MountResult.result.getByTestId(`HeaderKey-{ActiveHeaderKeyResult}`)
			
			for _, value in MountResult.result.queryAllByTestId("open-split-pane-button") do
				if value:IsDescendantOf(ByTestId) then
					return value
				end
			end
			return nil
		end
		
		local function expectHidden()
			-- upvalues: ExpectFunction (upval), MountResult (copy), ActiveHeaderKeyResult (copy), button (copy)
			ExpectFunction(table.find(MountResult.app.chrome.headerBarOf(ActiveHeaderKeyResult)(false).actions, "splitPane")).toBeNil()
			ExpectFunction((button())).toBeNil()
		end
		
		expectHidden()
		MountResult.app.shell.commands.navigate("ExperienceDetail", { universeId = "1" })
		StepFramesModule(3, "the pushed page's header holds", {
			step = Callback1,
			eachFrame = function()
				-- upvalues: ExpectFunction (upval), MountResult (copy), ActiveHeaderKeyResult (copy), expectHidden (copy)
				ExpectFunction(MountResult.app.chrome.activeHeaderKey(false)).never.toBe(ActiveHeaderKeyResult)
				expectHidden()
			end
		})
		MountResult.app.shell.commands.goBack(nil)
		StepFramesModule(3, "the home header holds after Back", {
			step = Callback1,
			eachFrame = function()
				-- upvalues: ExpectFunction (upval), MountResult (copy), ActiveHeaderKeyResult (copy), expectHidden (copy)
				ExpectFunction(MountResult.app.chrome.activeHeaderKey(false)).toBe(ActiveHeaderKeyResult)
				expectHidden()
			end
		})
	end)
end)
DescribeFunction("a resize across 600", function()
	-- upvalues: ItFunction (copy), mount (copy), tabs (copy), ExpectFunction (copy), Callback1 (copy), config1 (copy), WaitUntilModule (copy)
	ItFunction("draws the sub-tabs a fresh mount at the new width draws, on the next frame", function()
		-- upvalues: mount (upval), tabs (upval), ExpectFunction (upval), Callback1 (upval)
		local MountResult = mount(500)
		local TabsResult = tabs(MountResult)
		MountResult.unmount()
		local MountResult1 = mount(1200)
		local TabsResult1 = tabs(MountResult1)
		ExpectFunction(TabsResult1.fill).never.toBe(TabsResult.fill)
		MountResult1.setViewport(Vector2.new(500, 700))
		Callback1()
		local TabsResult2 = tabs(MountResult1)
		ExpectFunction(TabsResult2.fill).toBe(TabsResult.fill)
		ExpectFunction(TabsResult2.divider).toBe(TabsResult.divider)
		MountResult1.setViewport(Vector2.new(1200, 700))
		Callback1()
		local TabsResult3 = tabs(MountResult1)
		ExpectFunction(TabsResult3.fill).toBe(TabsResult1.fill)
		ExpectFunction(TabsResult3.divider).toBe(TabsResult1.divider)
	end)
	ItFunction("restores Home at the width of the pop, not of the push", function()
		-- upvalues: mount (upval), tabs (upval), config1 (upval), Callback1 (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local MountResult = mount(500)
		local TabsResult = tabs(MountResult)
		MountResult.unmount()
		local MountResult1 = mount(1200)
		MountResult1.app.shell.commands.navigate("GamesList", config1)
		local _ = MountResult1.result
		local App = MountResult1.app
		Callback1()
		WaitUntilModule(function(): boolean
			-- upvalues: App (copy)
			local v9 = false
			local SurfacesResult = App.layout.surfaces(false)
			
			for _, value in { SurfacesResult.main, SurfacesResult.support } do
				for _, value1 in value do
					v9 = v9 or value1.isCurrent and not App.layout.reveal(value1.entry).isShown(false)
				end
			end
			return not v9
		end, "every current entry's page shown", 60, Callback1)
		MountResult1.setViewport(Vector2.new(500, 700))
		Callback1()
		MountResult1.app.shell.commands.goBack(nil)
		Callback1()
		local TabsResult1 = tabs(MountResult1)
		ExpectFunction(TabsResult1.fill).toBe(TabsResult.fill)
		ExpectFunction(TabsResult1.divider).toBe(TabsResult.divider)
	end)
end)
local list = {
	"ShellFoundationContainer.HeaderBar",
	"ShellFoundationContainer.SubTabs",
	"AppNavRail"
}

local function containerRects(Home)
	-- upvalues: list (copy)
	local RootByTestId = Home.result.getByTestId("Root")
	local t = {}
	
	for _, value in list do
		local ByTestId = Home.result.getByTestId(value)
		t[value] = {
			position = ByTestId.AbsolutePosition - RootByTestId.AbsolutePosition,
			size = ByTestId.AbsoluteSize
		}
	end
	return t
end

local _ = function(p7)
	-- upvalues: WaitForLayoutModule (copy)
	WaitForLayoutModule(p7.result.getByTestId("Root"))
end

DescribeFunction("the shell's Foundation containers", function()
	-- upvalues: ItFunction (copy), mount (copy), containerRects (copy), WaitForLayoutModule (copy), ExpectFunction (copy), Callback1 (copy)
	for _, value in { 500, 1600 } do
		ItFunction(`are at their settled rects on the first frame at {value}`, function()
			-- upvalues: mount (upval), value (copy), containerRects (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
			local Home = mount(value, "Home")
			local ContainerRectsResult = containerRects(Home)
			WaitForLayoutModule(Home.result.getByTestId("Root"))
			ExpectFunction(ContainerRectsResult).toEqual((containerRects(Home)))
		end)
	end
	ItFunction("are at their settled rects on the first frame after a resize across 600 and 1520, both ways", function()
		-- upvalues: mount (upval), WaitForLayoutModule (upval), Callback1 (upval), containerRects (upval), ExpectFunction (upval)
		local Home = mount(500, "Home")
		WaitForLayoutModule(Home.result.getByTestId("Root"))
		
		for _, Width in { 1600, 500 } do
			Home.setViewport(Vector2.new(Width, 700))
			Callback1()
			local ContainerRectsResult = containerRects(Home)
			WaitForLayoutModule(Home.result.getByTestId("Root"))
			ExpectFunction({ width = Width, rects = ContainerRectsResult }).toEqual({ width = Width, rects = containerRects(Home) })
		end
	end)
end)