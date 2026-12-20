local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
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
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local GameFiltersSheetRoutesModule = require(Parent.GameFilters.Generated.GameFiltersSheetRoutes)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local CoreGui = game:GetService("CoreGui")
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Tbl = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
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

local function openCharts(Flags)
	-- upvalues: Callback (copy), Tbl (copy), CreateTransientRequestsModule (copy), AwaitFontsPreloadedModule (copy), RecordedFixturesModule (copy), PageFixturesModule (copy), CoreGui (copy), CreateAppModule (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ScaledFoundationProvider (copy), AppModule (copy), List (copy), WaitForLayoutModule (copy)
	local _Vector2 = Vector2.new(1200, 300)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		orientation = Enum.ScreenOrientation.LandscapeLeft
	}, {
		flags = Flags or Tbl,
		createTransientRequests = CreateTransientRequestsModule
	})
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
	local Count = 0
	local RecordedFixturesModuleResult = RecordedFixturesModule(PageFixturesModule)
	CallbackResult.respond(function(p1)
		-- upvalues: Count (ref), RecordedFixturesModuleResult (copy)
		if string.find(p1.url, "charts-page", 1, true) then
			Count += 1
		end
		local RecordedFixturesModuleResultEntry = RecordedFixturesModuleResult[string.gsub(string.gsub(p1.url, "^%a+://[^/]*", ""), "%?.*$", "")]
		
		return if RecordedFixturesModuleResultEntry then {
			ok = RecordedFixturesModuleResultEntry.status < 400,
			status = RecordedFixturesModuleResultEntry.status,
			body = RecordedFixturesModuleResultEntry.body,
			headers = {}
		} else { ok = true, status = 200, body = "", headers = {} }
	end)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.Pages.PagesRoot),
		pageStrings = require(Parent.Pages.PagesStrings)
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(ScaledFoundationProvider, nil, {
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
		}, {
			App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
		})
	}), { container = ScreenGui })
	table.insert(List, function()
		-- upvalues: ReactTestingLibraryModule (upval), AppModule1 (copy), CallbackResult2 (copy), ScreenGui (copy)
		ReactTestingLibraryModule.cleanup()
		AppModule1.destroy()
		CallbackResult2.destroy()
		ScreenGui:Destroy()
	end)
	WaitForLayoutModule(ScreenGui)
	local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
	ReactTestingLibraryModule.act(function()
		-- upvalues: AppModule1 (copy)
		AppModule1.shell.commands.navigate("Games")
	end)
	local Scroller = nil
	
	for _, value in RenderResult.getAllByTestId("PageScroller") do
		if value ~= PageScrollerByTestId then
			Scroller = value
		end
	end
	local function settleScan()
		-- upvalues: ReactTestingLibraryModule (upval), CallbackResult (copy), WaitForLayoutModule (upval), ScreenGui (copy)
		for _ = 1, 6 do
			ReactTestingLibraryModule.act(function()
				-- upvalues: CallbackResult (upval)
				CallbackResult.advance(1.2)
			end)
			WaitForLayoutModule(ScreenGui)
		end
	end
	
	settleScan()
	
	return {
		host = CallbackResult,
		result = RenderResult,
		scroller = Scroller,
		app = AppModule1,
		settleScan = settleScan,
		chartsPageRequests = function()
			-- upvalues: Count (ref)
			return Count
		end
	}
end

local t1 = {}

for _, value in require(Parent.SduiBuilder.SduiImpressionEventType) do
	t1[value] = true
end
local function stableText(List): string
	-- upvalues: stableText (copy)
	if type(List) ~= "table" then
		return (tostring(List))
	end
	local List1 = {}
	local t = {}
	
	for i, value in List do
		table.insert(List1, (tostring(i)))
		t[tostring(i)] = value
	end
	table.sort(List1)
	local List2 = {}
	
	for _, value1 in List1 do
		table.insert(List2, `{value1}={stableText(t[value1])}`)
	end
	return `\{{table.concat(List2, ",")}}`
end

local function impressionKeys(Host)
	-- upvalues: t1 (copy), stableText (copy)
	local List = {}
	
	for _, value in Host.recorded.telemetry do
		if t1[value.config.eventName] then
			table.insert(List, `{value.config.eventName} {stableText(value.data)}`)
		end
	end
	return List
end

local function newSince(Host, Count: number)
	-- upvalues: impressionKeys (copy)
	local ImpressionKeysResult = impressionKeys(Host)
	local List = {}
	
	for i = Count + 1, #ImpressionKeysResult do
		table.insert(List, ImpressionKeysResult[i])
	end
	return List
end

local _ = function(List)
	local t = {}
	
	for _, value in List do
		if t[value] then
			return value
		end
		t[value] = true
	end
	return nil
end

local RouteParameters = {
	actionButtonText = "a",
	bodyText = "b",
	secondaryActionText = "c",
	titleText = "d"
}

local function dataDialog(IsAppWide)
	return {
		title = "Title",
		body = "Body",
		isLocalized = true,
		actions = {
			{
				text = "OK",
				onActivated = function() end
			}
		},
		onDismiss = function() end,
		isAppWide = IsAppWide
	}
end

local list = {
	{
		name = "the sort menu peek",
		open = function(p1)
			p1.host.navigation.navigate("GameSortMenuPeek")
			
			return nil
		end
	},
	{
		name = "a Dialog",
		open = function(p1)
			-- upvalues: RouteParameters (copy)
			p1.app.shell.commands.navigate("PlayButtonUpsellDialog", RouteParameters)
			
			return nil
		end
	},
	{
		name = "a data Dialog shown through the host",
		open = function(p1)
			-- upvalues: dataDialog (copy)
			return p1.host.showDialog((dataDialog(false)))
		end
	},
	{
		name = "an app-wide data Dialog shown through the host",
		open = function(p1)
			-- upvalues: dataDialog (copy)
			return p1.host.showDialog((dataDialog(true)))
		end
	},
	{
		name = "a Dialog route shown through the host",
		open = function(p1)
			-- upvalues: RouteParameters (copy)
			return p1.host.showDialog({
				route = "PlayButtonUpsellDialog",
				routeParameters = RouteParameters
			})
		end
	},
	{
		name = "the sort menu Sheet shown through the host",
		open = function(p1)
			-- upvalues: GameFiltersSheetRoutesModule (copy)
			return p1.host.showSheetRoute(GameFiltersSheetRoutesModule.SortMenuSheet, nil, nil, {
				items = function()
					return { { id = "a", text = "A" }, { id = "b", text = "B" } }
				end,
				selectedSortId = function(): string
					return "a"
				end,
				onItemChanged = function() end
			})
		end
	}
}
local list1 = { { name = "default flags", flags = Tbl } }
DescribeFunction("Charts impression journeys", function()
	-- upvalues: ItFunction (copy), openCharts (copy), impressionKeys (copy), ExpectFunction (copy), list1 (copy), list (copy), ReactTestingLibraryModule (copy), newSince (copy), Tbl (copy)
	ItFunction("sends the first load's impressions, each once", function()
		-- upvalues: openCharts (upval), impressionKeys (upval), ExpectFunction (upval)
		local ImpressionKeysResult = impressionKeys(openCharts().host)
		ExpectFunction(#ImpressionKeysResult > 0).toBe(true)
		local t = {}
		local v2 = nil
		
		for _, value in ImpressionKeysResult do
			if t[value] then
				v2 = value
				break
			else
				t[value] = true
				continue
			end
		end
		ExpectFunction(v2).toBe(nil)
	end)
	
	for _, value in list1 do
		for _, value1 in list do
			ItFunction(`holds under {value1.name} and resumes once on close ({value.name})`, function()
				-- upvalues: openCharts (upval), value (copy), ReactTestingLibraryModule (upval), value1 (copy), impressionKeys (upval), ExpectFunction (upval), newSince (upval)
				local OpenChartsResult = openCharts(value.flags)
				local Host = OpenChartsResult.host
				local OpenResult = nil
				ReactTestingLibraryModule.act(function()
					-- upvalues: OpenResult (ref), value1 (upval), OpenChartsResult (copy)
					OpenResult = value1.open(OpenChartsResult)
				end)
				OpenChartsResult.settleScan()
				local Count = #impressionKeys(Host)
				ReactTestingLibraryModule.act(function()
					-- upvalues: OpenChartsResult (copy)
					OpenChartsResult.scroller.CanvasPosition = Vector2.new(0, 400)
				end)
				OpenChartsResult.settleScan()
				ExpectFunction((newSince(Host, Count))).toEqual({})
				ReactTestingLibraryModule.act(function()
					-- upvalues: OpenResult (ref), Host (copy)
					if OpenResult then
						OpenResult()
						
						return
					else
						Host.navigation.goBack()
					end
				end)
				OpenChartsResult.settleScan()
				local ImpressionKeysResult = impressionKeys(Host)
				ExpectFunction(Count < #ImpressionKeysResult).toBe(true)
				local t = {}
				local v3 = nil
				
				for _, value2 in ImpressionKeysResult do
					if t[value2] then
						v3 = value2
						break
					else
						t[value2] = true
						continue
					end
				end
				ExpectFunction(v3).toBe(nil)
			end)
		end
	end
	ItFunction("sends nothing again when the Home view is shown and Charts is shown again", function()
		-- upvalues: Tbl (upval), openCharts (upval), impressionKeys (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), newSince (upval)
		local Copy = table.clone(Tbl)
		Copy.FFlagSubTabHideChartsForNonArgo = false
		local OpenChartsResult = openCharts(Copy)
		local Count = #impressionKeys(OpenChartsResult.host)
		ReactTestingLibraryModule.act(function()
			-- upvalues: OpenChartsResult (copy)
			OpenChartsResult.app.shell.commands.pressSubtab("Home")
		end)
		OpenChartsResult.settleScan()
		ReactTestingLibraryModule.act(function()
			-- upvalues: OpenChartsResult (copy)
			OpenChartsResult.app.shell.commands.pressSubtab("Games")
		end)
		OpenChartsResult.settleScan()
		ExpectFunction((newSince(OpenChartsResult.host, Count))).toEqual({})
	end)
end)