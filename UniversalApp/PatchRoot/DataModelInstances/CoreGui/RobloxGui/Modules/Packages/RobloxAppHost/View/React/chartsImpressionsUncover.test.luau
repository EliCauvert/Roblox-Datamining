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
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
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
local FilterImpressionsTelemetryModule = require(Parent.GameFilters.Generated.FilterImpressionsTelemetry)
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

local function filterImpressionsOf(Host)
	-- upvalues: FilterImpressionsTelemetryModule (copy)
	local List = {}
	
	for _, value in Host.recorded.telemetry do
		if value.config.eventName == FilterImpressionsTelemetryModule.eventNames.filterImpressions then
			table.insert(List, value.data.customFields)
		end
	end
	return List
end

local function openCharts(p1)
	-- upvalues: Callback (copy), Tbl (copy), AwaitFontsPreloadedModule (copy), RecordedFixturesModule (copy), PageFixturesModule (copy), CoreGui (copy), CreateAppModule (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ScaledFoundationProvider (copy), AppModule (copy), List (copy), WaitForLayoutModule (copy), WaitForStableCanvasModule (copy), CreateStepFrameModule (copy)
	local _Vector2 = Vector2.new(1200, 700)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		orientation = Enum.ScreenOrientation.LandscapeLeft
	}, { flags = p1 or Tbl })
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
	local Count = 0
	local RecordedFixturesModuleResult = RecordedFixturesModule(PageFixturesModule)
	CallbackResult.respond(function(p2)
		-- upvalues: Count (ref), RecordedFixturesModuleResult (copy)
		if string.find(p2.url, "charts-page", 1, true) then
			Count += 1
		end
		local RecordedFixturesModuleResultEntry = RecordedFixturesModuleResult[string.gsub(string.gsub(p2.url, "^%a+://[^/]*", ""), "%?.*$", "")]
		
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
	WaitForStableCanvasModule(Scroller, CreateStepFrameModule(ReactTestingLibraryModule.act))
	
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

DescribeFunction("Charts filter impressions across cover and uncover", function()
	-- upvalues: ItFunction (copy), openCharts (copy), ReactTestingLibraryModule (copy), filterImpressionsOf (copy), ExpectFunction (copy)
	ItFunction("sends no filterImpressions again after the sort detail is pushed and popped", function()
		-- upvalues: openCharts (upval), ReactTestingLibraryModule (upval), filterImpressionsOf (upval), ExpectFunction (upval)
		local OpenChartsResult = openCharts()
		local Host = OpenChartsResult.host
		local Result = OpenChartsResult.result
		local SettleScanFunction: () -> () = OpenChartsResult.settleScan
		local Scroller = OpenChartsResult.scroller
		ReactTestingLibraryModule.act(function()
			-- upvalues: Scroller (copy)
			Scroller.CanvasPosition = Vector2.new(0, 120)
		end)
		SettleScanFunction()
		
		local function _(): boolean
			-- upvalues: Result (copy)
			return Result.queryByTestId("BackToTopButton") ~= nil
		end
		
		local HasBackToTopButton = Result.queryByTestId("BackToTopButton") ~= nil
		local Count = #filterImpressionsOf(Host)
		
		local _ = function()
			-- upvalues: Scroller (copy)
			return {
				Scroller.AbsoluteWindowSize.X,
				Scroller.AbsoluteWindowSize.Y,
				Scroller.AbsoluteCanvasSize.Y,
				Scroller.CanvasPosition.Y
			}
		end
		
		local list = {
			Scroller.AbsoluteWindowSize.X,
			Scroller.AbsoluteWindowSize.Y,
			Scroller.AbsoluteCanvasSize.Y,
			Scroller.CanvasPosition.Y
		}
		ExpectFunction(Count > 0).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Host (copy)
			Host.navigation.navigate("GamesList", { sortId = "top-playing-now" })
		end)
		SettleScanFunction()
		local Count1 = #filterImpressionsOf(Host)
		local ChartsPageRequestsResult = OpenChartsResult.chartsPageRequests()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Host (copy)
			Host.navigation.goBack()
		end)
		ExpectFunction(Result.queryByTestId("BackToTopButton") ~= nil).toBe(HasBackToTopButton)
		SettleScanFunction()
		ExpectFunction({
			Scroller.AbsoluteWindowSize.X,
			Scroller.AbsoluteWindowSize.Y,
			Scroller.AbsoluteCanvasSize.Y,
			Scroller.CanvasPosition.Y
		}).toEqual(list)
		ExpectFunction(#filterImpressionsOf(Host)).toBe(Count1)
		ExpectFunction(Count1).toBe(Count)
		ExpectFunction(OpenChartsResult.chartsPageRequests()).toBe(ChartsPageRequestsResult)
	end)
end)
DescribeFunction("Charts see-all exposure", function()
	-- upvalues: ItFunction (copy), openCharts (copy), Tbl (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("logs the declared exposure once each time the sort detail opens", function()
		-- upvalues: openCharts (upval), Tbl (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local OpenChartsResult = openCharts()
		local Host = OpenChartsResult.host
		local FStringSduiChartsSeeAllIxpLayer = Tbl.FStringSduiChartsSeeAllIxpLayer
		ExpectFunction(Host.recorded.exposures).toEqual({})
		
		for i = 1, 2 do
			ReactTestingLibraryModule.act(function()
				-- upvalues: Host (copy)
				Host.navigation.navigate("GamesList", { sortId = "top-playing-now" })
			end)
			OpenChartsResult.settleScan()
			ExpectFunction(#Host.recorded.exposures).toBe(i)
			ExpectFunction(Host.recorded.exposures[i].layer).toBe(FStringSduiChartsSeeAllIxpLayer)
			ReactTestingLibraryModule.act(function()
				-- upvalues: Host (copy)
				Host.navigation.goBack()
			end)
			OpenChartsResult.settleScan()
			ExpectFunction(#Host.recorded.exposures).toBe(i)
		end
	end)
	ItFunction("logs nothing while FFlagSduiChartsSeeAllLogExposure is off", function()
		-- upvalues: Tbl (upval), openCharts (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		Copy.FFlagSduiChartsSeeAllLogExposure = false
		local OpenChartsResult = openCharts(Copy)
		ReactTestingLibraryModule.act(function()
			-- upvalues: OpenChartsResult (copy)
			OpenChartsResult.host.navigation.navigate("GamesList", { sortId = "top-playing-now" })
		end)
		OpenChartsResult.settleScan()
		ExpectFunction(OpenChartsResult.host.recorded.exposures).toEqual({})
	end)
end)