local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local v1 = nil
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), function() end
	end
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
local LayoutFeatureDriversModule = require(Parent.RobloxAppHost.layoutFeatureDrivers)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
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

local config = { UseGridPageLayout = true, SearchBar = true }
local LandscapeLeft = Enum.ScreenOrientation.LandscapeLeft
local Portrait = Enum.ScreenOrientation.Portrait
local List1 = {}

for _, Touch in { false, true } do
	for i = 360, 1600, 40 do
		table.insert(List1, { width = i, orientation = LandscapeLeft, touch = Touch })
	end
	for i1 = 360, 800, 40 do
		table.insert(List1, { width = i1, orientation = Portrait, touch = Touch })
	end
end
local function _(p1): Vector2
	-- upvalues: Portrait (copy)
	return if p1.orientation == Portrait then Vector2.new(p1.width, (math.max(720, p1.width + 200))) else Vector2.new(p1.width, 720)
end

local _ = function(Text: string): string
	return (string.gsub(string.gsub(Text, "^%a+://[^/]*", ""), "%?.*$", ""))
end

local function build(On, p1, p2)
	-- upvalues: List1 (copy), config (copy), Callback (copy), Portrait (copy), RecordedFixturesModule (copy), PageFixturesModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ScaledFoundationProvider (copy), AppModule (copy), List (copy), Callback1 (copy), v1 (ref)
	local Size = if p2 then p2.size else List1[1]
	local Copy = table.clone(config)
	local Policies = if On and On.policies then On.policies else {}
	for i, policy in Policies do
		Copy[i] = policy
	end
	local CallbackResult, CallbackResult2 = Callback({
		viewport = if Size.orientation == Portrait then Vector2.new(Size.width, (math.max(720, Size.width + 200))) else Vector2.new(Size.width, 720),
		orientation = Size.orientation
	}, { policies = Copy })
	CallbackResult.set.userId(1)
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
	local RenderResult = nil
	
	if p2 and p2.render then
		local _Vector2: Vector2 = if Size.orientation == Portrait then Vector2.new(Size.width, (math.max(720, Size.width + 200))) else Vector2.new(Size.width, 720)
		RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(ScaledFoundationProvider, nil, {
			Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y) }, {
				App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
			})
		}))
	end
	table.insert(List, function()
		-- upvalues: ReactTestingLibraryModule (upval), AppModule1 (copy), CallbackResult2 (copy)
		ReactTestingLibraryModule.cleanup()
		AppModule1.destroy()
		CallbackResult2.destroy()
	end)
	Callback1()
	
	if p1 ~= "Home" then
		AppModule1.shell.commands.pressSubtab(p1)
		Callback1()
	end
	local ActiveHeaderKeyResult = AppModule1.chrome.activeHeaderKey(false)
	
	if On and On.apply then
		On.apply(AppModule1)
		Callback1()
	end
	return {
		app = AppModule1,
		host = CallbackResult,
		result = RenderResult,
		homeKey = ActiveHeaderKeyResult,
		resize = function(p3)
			-- upvalues: v1 (upval), CallbackResult2 (copy), Portrait (upval), Callback1 (upval)
			v1.setTouchEnabled(p3.touch)
			CallbackResult2.setViewportSize(if p3.orientation == Portrait then Vector2.new(p3.width, (math.max(720, p3.width + 200))) else Vector2.new(p3.width, 720), p3.orientation)
			Callback1()
		end
	}
end

local function snapshot(Home)
	local App = Home.app
	local Layout = App.layout
	local Features = {}
	
	for i, layoutFeature in App.chrome.layoutFeatures do
		Features[i] = layoutFeature.isOn(false)
	end
	local ChromeLayoutOfResult = Layout.chromeLayoutOf(Home.homeKey)
	local HeaderFitOfResult = App.chrome.headerFitOf(Home.homeKey)
	local Actions = {}
	
	for _, action in App.chrome.headerBarOf(Home.homeKey)(false).actions do
		table.insert(Actions, {
			id = action,
			form = HeaderFitOfResult.formOf(action, false),
			width = HeaderFitOfResult.widths(false)[action]
		})
	end
	return {
		composition = Layout.baseComposition(false),
		supportShape = Layout.supportShape(false),
		top = ChromeLayoutOfResult.getHeight(false),
		bottom = Layout.chromeLayout.getBottomInset(false),
		left = Layout.chromeLayout.getLeftInset(false),
		scrollAway = Layout.chromeLayout.getScrollAway(false),
		features = Features,
		supportPaneMode = App.chrome.layoutFeatures.splitPane.supportPaneMode(false),
		actions = Actions,
		inlineWidth = HeaderFitOfResult.inlineWidth(false),
		titleCap = HeaderFitOfResult.titleCap(false)
	}
end

local _ = function(p3): string
	-- upvalues: Portrait (copy)
	return `{p3.width} {if p3.orientation == Portrait then "portrait" else "landscape"}{if p3.touch then " touch" else ""}`
end

local function snapshots(p4)
	-- upvalues: List1 (copy), Portrait (copy), snapshot (copy)
	local t = {}
	
	for _, value in List1 do
		p4.resize(value)
		t[`{value.width} {if value.orientation == Portrait then "portrait" else "landscape"}{if value.touch then " touch" else ""}`] = snapshot(p4)
	end
	return t
end

local _ = function(p5)
	return table.clone(p5.app.chrome.headerBarOf(p5.homeKey)(false).actions)
end

local _ = function(List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return List1
end

DescribeFunction("the declared layout features", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy), LayoutFeatureDriversModule (copy)
	ItFunction("each have a driver, and each driver a declared feature, with a way to turn it on", function()
		-- upvalues: build (upval), ExpectFunction (upval), LayoutFeatureDriversModule (upval)
		local Home = build(nil, "Home")
		local List = {}
		
		for i in LayoutFeatureDriversModule do
			table.insert(List, i)
		end
		table.sort(List)
		local ToEqualFunction: (any) -> () = ExpectFunction(List).toEqual
		local List1 = {}
		
		for layoutFeature in Home.app.chrome.layoutFeatures do
			table.insert(List1, layoutFeature)
		end
		table.sort(List1)
		ToEqualFunction(List1)
		
		for Name, value in LayoutFeatureDriversModule do
			ExpectFunction({ name = Name, hasOn = value.on ~= nil }).toEqual({ hasOn = true, name = Name })
			local config = { name = Name }
			local List2 = {}
			
			for i1 in value do
				table.insert(List2, i1)
			end
			table.sort(List2)
			config.offSources = #List2 > 1
			ExpectFunction(config).toEqual({ offSources = true, name = Name })
		end
	end)
end)
DescribeFunction("the snapshot", function()
	-- upvalues: ItFunction (copy), build (copy), LandscapeLeft (copy), snapshot (copy), ExpectFunction (copy)
	ItFunction("sees Home's header actions with their forms and widths", function()
		-- upvalues: build (upval), LandscapeLeft (upval), snapshot (upval), ExpectFunction (upval)
		local Home = build(nil, "Home")
		Home.resize({ width = 1200, touch = false, orientation = LandscapeLeft })
		local Actions = snapshot(Home).actions
		ExpectFunction(#Actions > 0).toBe(true)
		
		for _, action in Actions do
			ExpectFunction({ id = action.id, hasWidth = action.width ~= nil }).toEqual({ hasWidth = true, id = action.id })
		end
	end)
end)

for _, value in { "Home", "Games" } do
	DescribeFunction(`off equals absent on {value}`, function()
		-- upvalues: snapshots (copy), build (copy), value (copy), LayoutFeatureDriversModule (copy), ItFunction (copy), List1 (copy), Portrait (copy), ExpectFunction (copy)
		local v2 = nil
		
		local function _()
			-- upvalues: v2 (ref), snapshots (upval), build (upval), value (upval)
			if v2 == nil then
				v2 = snapshots((build(nil, value)))
			end
			return v2
		end
		
		local List = {}
		
		for i in LayoutFeatureDriversModule do
			table.insert(List, i)
		end
		table.sort(List)
		
		for _, value1 in List do
			local List2 = {}
			
			for i1 in LayoutFeatureDriversModule[value1] do
				table.insert(List2, i1)
			end
			table.sort(List2)
			
			for _, value2 in List2 do
				if value2 ~= "on" then
					ItFunction(`{value1} {value2}: the layout of the feature absent at every width`, function()
						-- upvalues: v2 (ref), snapshots (upval), build (upval), value (upval), LayoutFeatureDriversModule (upval), value1 (copy), value2 (copy), List1 (upval), Portrait (upval), ExpectFunction (upval)
						if v2 == nil then
							v2 = snapshots((build(nil, value)))
						end
						local v3 = v2
						local SnapshotsResult = snapshots((build(LayoutFeatureDriversModule[value1][value2], value)))
						
						for _, value3 in List1 do
							local Text: string = `{value3.width} {if value3.orientation == Portrait then "portrait" else "landscape"}{if value3.touch then " touch" else ""}`
							ExpectFunction({ size = Text, layout = SnapshotsResult[Text] }).toEqual({ size = Text, layout = v3[Text] })
						end
					end)
				end
			end
			ItFunction(`{value1} on: isOn somewhere`, function()
				-- upvalues: build (upval), LayoutFeatureDriversModule (upval), value1 (copy), value (upval), List1 (upval), ExpectFunction (upval)
				local BuildResult = build(LayoutFeatureDriversModule[value1].on, value)
				local v4 = false
				
				for _, value2 in List1 do
					BuildResult.resize(value2)
					v4 = v4 or BuildResult.app.chrome.layoutFeatures[value1].isOn(false)
				end
				ExpectFunction(v4).toBe(true)
			end)
		end
	end)
end
DescribeFunction("the split pane's accessor and the header", function()
	-- upvalues: ExpectFunction (copy), ItFunction (copy), build (copy), List1 (copy), Portrait (copy), LayoutFeatureDriversModule (copy), LandscapeLeft (copy), Callback1 (copy)
	local function expectAgreement(Home, Size)
		-- upvalues: ExpectFunction (upval)
		local Shell = Home.app.shell
		local SplitPane = Home.app.chrome.layoutFeatures.splitPane
		local IsSplit = Shell.basePanes(false).mode == "split"
		local RequestedSupportPaneModeResult = Shell.layoutMode.requestedSupportPaneMode(false)
		ExpectFunction({
			size = Size,
			isOn = SplitPane.isOn(false),
			mode = SplitPane.supportPaneMode(false)
		}).toEqual({
			size = Size,
			isOn = IsSplit,
			mode = if IsSplit then RequestedSupportPaneModeResult else "collapsed"
		})
	end
	
	for _, value in { "normal", "collapsed", "expanded" } do
		ItFunction(`with no content and the mode {value} requested: the badge stays and no split-pane button, at every width`, function()
			-- upvalues: build (upval), value (copy), List1 (upval), Portrait (upval), expectAgreement (copy), ExpectFunction (upval)
			local Home = build({
				apply = function(App)
					-- upvalues: value (upval)
					App.shell.layoutMode.setSupportPaneMode(value)
				end
			}, "Home")
			
			for _, value1 in List1 do
				Home.resize(value1)
				local Text: string = `{value1.width} {if value1.orientation == Portrait then "portrait" else "landscape"}{if value1.touch then " touch" else ""}`
				expectAgreement(Home, Text)
				local Copy = table.clone(Home.app.chrome.headerBarOf(Home.homeKey)(false).actions)
				ExpectFunction({
					size = Text,
					isOn = Home.app.chrome.layoutFeatures.splitPane.isOn(false)
				}).toEqual({ isOn = false, size = Text })
				ExpectFunction({ size = Text, badge = table.find(Copy, "userInfo") ~= nil }).toEqual({ badge = true, size = Text })
				ExpectFunction({
					size = Text,
					button = table.find(Copy, "splitPane") ~= nil
				}).toEqual({ button = false, size = Text })
			end
		end)
	end
	ItFunction("with a support route open: split in landscape from 800, the badge and the button only while collapsed", function()
		-- upvalues: build (upval), LayoutFeatureDriversModule (upval), List1 (upval), Portrait (upval), expectAgreement (copy), LandscapeLeft (upval), ExpectFunction (upval)
		local Home = build(LayoutFeatureDriversModule.splitPane.on, "Home")
		
		for _, IsCollapsed in { false, true } do
			for _, value in List1 do
				Home.resize(value)
				Home.app.shell.layoutMode.setTemporarySupportPaneMode(if IsCollapsed then "collapsed" else "normal")
				local Text: string = `{value.width} {if value.orientation == Portrait then "portrait" else "landscape"}{if value.touch then " touch" else ""}`
				expectAgreement(Home, Text)
				local SplitPane = Home.app.chrome.layoutFeatures.splitPane
				
				if value.orientation == LandscapeLeft and value.width >= 800 then
					ExpectFunction({ size = Text, isOn = SplitPane.isOn(false) }).toEqual({ isOn = true, size = Text })
					ExpectFunction({
						size = Text,
						hasSupport = Home.app.layout.supportShape(false).hasSupport
					}).toEqual({ hasSupport = true, size = Text })
				end
				local IsCollapsed1 = SplitPane.supportPaneMode(false) == "collapsed"
				local Copy = table.clone(Home.app.chrome.headerBarOf(Home.homeKey)(false).actions)
				
				if SplitPane.isOn(false) then
					ExpectFunction({ size = Text, isCollapsed = IsCollapsed1 }).toEqual({ size = Text, isCollapsed = IsCollapsed })
					ExpectFunction({ size = Text, badge = table.find(Copy, "userInfo") ~= nil }).toEqual({ size = Text, badge = IsCollapsed1 })
					ExpectFunction({
						size = Text,
						button = table.find(Copy, "splitPane") ~= nil
					}).toEqual({ size = Text, button = IsCollapsed1 })
				end
			end
		end
	end)
	
	for _, Width in { 600, 1200, 1600 } do
		ItFunction(`draws the badge the store lists at {Width}, with no content`, function()
			-- upvalues: Width (copy), LandscapeLeft (upval), build (upval), Callback1 (upval), ExpectFunction (upval)
			local Home = build(nil, "Home", {
				render = true,
				size = {
					touch = false,
					width = Width,
					orientation = LandscapeLeft
				}
			})
			Callback1()
			local HasFoundIndex = table.find(table.clone(Home.app.chrome.headerBarOf(Home.homeKey)(false).actions), "userInfo") ~= nil
			ExpectFunction(HasFoundIndex).toBe(true)
			ExpectFunction(#Home.result.queryAllByTestId("--topbar-user-info") > 0).toBe(HasFoundIndex)
		end)
	end
end)