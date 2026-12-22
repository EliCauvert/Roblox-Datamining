local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
	end
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local ItFunction = JestGlobalsModule.it
local _Vector2 = Vector2.new(390, 844)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function ActiveHeader(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	return TypedReactModule.createElement(p1.renderers.HeaderBar, {
		headerKey = SignalsReactModule.useSignalState(p1.chromeProps.chrome.activeHeaderKey)
	})
end

local function render(Scale, ShouldOpenPagesInWindows)
	-- upvalues: Callback (copy), _Vector2 (copy), TokenScaleAtPreferenceModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), v1 (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), List (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ActiveHeader (copy)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(Scale))
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		pageOptions = { Home = { header = { titleKey = "Home" } } },
		pages = {
			AppLayoutsModule.page("Bare", { chrome = { navBar = "hidden" } }),
			AppLayoutsModule.page("Details", {
				header = { titleKey = "Details", leadingAction = "back" }
			})
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = v1.install()
	InstallResult.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = InstallResult,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			return ChromeLayoutStoreModule
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = { hasNavBar = true }
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		widgetViewModelsOf = function()
			return {}
		end
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { scale = Scale } }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			Header = TypedReactModule.createElement(ActiveHeader, {
				chromeProps = ChromeProps,
				renderers = TestChromeRenderersModule
			})
		})
	})), AppShellModule, CallbackResult
end

DescribeFunction("ReturnAffordance", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), ActFunction (copy), GetStoreModule (copy), WholePixelsModule (copy), Callback1 (copy), Callback2 (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), NavigationTelemetryModule (copy)
	for _, value in { 1, 1.5 } do
		ItFunction(`draws Foundation's IconButton at its derived frame from the first frame (scale {value})`, function()
			-- upvalues: render (upval), value (copy), ExpectFunction (upval), ActFunction (upval), GetStoreModule (upval), WholePixelsModule (upval), Callback1 (upval)
			local RenderResult, RenderResult2 = render(value)
			ExpectFunction(RenderResult.queryByTestId("ReturnAffordance")).toBeNil()
			ActFunction(function()
				-- upvalues: RenderResult2 (copy)
				RenderResult2.navigation.navigate("Bare")
			end)
			local Tokens = GetStoreModule().getTokens(false)
			local WholePixelsModuleResult: number = WholePixelsModule(Tokens.Padding.Medium)
			local WholePixelsModuleResult1 = WholePixelsModule(Tokens.Size.Size_1000)
			local ReturnAffordanceByTestId = RenderResult.getByTestId("ReturnAffordance")
			ExpectFunction(ReturnAffordanceByTestId.Position).toEqual(UDim2.fromOffset(WholePixelsModuleResult, 20 + WholePixelsModuleResult))
			ExpectFunction(ReturnAffordanceByTestId.Size).toEqual(UDim2.fromOffset(WholePixelsModuleResult1, WholePixelsModuleResult1))
			local RootByTestId = RenderResult.getByTestId("Root")
			local ReturnAffordanceButtonByTestId = RenderResult.getByTestId("ReturnAffordance.Button")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), ReturnAffordanceButtonByTestId (copy), WholePixelsModuleResult1 (copy)
				ExpectFunction(ReturnAffordanceButtonByTestId.AbsoluteSize).toEqual(Vector2.new(WholePixelsModuleResult1, WholePixelsModuleResult1))
			end)
			ExpectFunction(ReturnAffordanceButtonByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).toEqual(Vector2.new(WholePixelsModuleResult, 20 + WholePixelsModuleResult))
			ExpectFunction(ReturnAffordanceByTestId.Position).toEqual(UDim2.fromOffset(WholePixelsModuleResult, 20 + WholePixelsModuleResult))
		end)
	end
	ItFunction("draws none while a header shows, and one press is Back", function()
		-- upvalues: render (upval), ActFunction (upval), ExpectFunction (upval), Callback2 (upval)
		local RenderResult, RenderResult2 = render(1)
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Details")
		end)
		ExpectFunction(RenderResult.queryByTestId("ReturnAffordance")).toBeNil()
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Bare")
		end)
		Callback2(RenderResult.getByTestId("ReturnAffordance.Button"))
		ExpectFunction(RenderResult2.active(false).activePage.name).toBe("Details")
		ExpectFunction(RenderResult.queryByTestId("ReturnAffordance")).toBeNil()
	end)
	ItFunction("draws the Close glyph at a hidden-header window root, and its press closes the window and logs nothing", function()
		-- upvalues: render (upval), FoundationModule (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), NavigationTelemetryModule (upval), Callback2 (upval)
		local RenderResult, RenderResult2, RenderResult3 = render(1, true)
		local IconName = FoundationModule.Enums.IconName
		local Key = RenderResult2.state.activeContext(false).key
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Bare")
		end)
		local ReturnAffordanceByTestId = RenderResult.getByTestId("ReturnAffordance")
		ExpectFunction(ReactTestingLibraryModule.within(ReturnAffordanceByTestId).queryByText(IconName.X)).never.toBeNil()
		ExpectFunction(ReactTestingLibraryModule.within(ReturnAffordanceByTestId).queryByText(IconName.ChevronLargeLeft)).toBeNil()
		
		local function _(): number
			-- upvalues: RenderResult3 (copy), NavigationTelemetryModule (upval)
			local Count = 0
			
			for _, value in RenderResult3.recorded.telemetry do
				if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
					Count += 1
				end
			end
			return Count
		end
		
		local Count = 0
		
		for _, value in RenderResult3.recorded.telemetry do
			if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
				Count += 1
			end
		end
		Callback2(RenderResult.getByTestId("ReturnAffordance.Button"))
		ExpectFunction(RenderResult2.state.activeContext(false).key).toBe(Key)
		local Count1 = 0
		
		for _, value1 in RenderResult3.recorded.telemetry do
			if value1.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(Count)
	end)
end)