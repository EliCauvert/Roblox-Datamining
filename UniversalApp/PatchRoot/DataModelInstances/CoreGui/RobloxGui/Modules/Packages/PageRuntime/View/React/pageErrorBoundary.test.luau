local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ErrorRecoveryTelemetryModule = require(Parent.ErrorRecovery.Generated.ErrorRecoveryTelemetry)
local PageErrorBoundaryModule = require(Parent.ErrorRecovery.View.React.PageErrorBoundary)
local UseEntryViewModelModule = require(script.Parent.useEntryViewModel)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local CoreGui = game:GetService("CoreGui")
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	pages = {
		AppLayoutsModule.page("Healthy"),
		AppLayoutsModule.page("ThrowsInRender"),
		AppLayoutsModule.page("ThrowsInViewModel", nil, nil, nil, function()
			error("seeded ViewModel construct throw")
		end)
	}
})

local function ThrowsInRender()
	error("seeded page render throw")
end

local function ThrowsInViewModel(p1)
	-- upvalues: UseEntryViewModelModule (copy), TypedReactModule (copy)
	UseEntryViewModelModule(p1.entry)
	
	return TypedReactModule.createElement("TextLabel", {
		[TypedReactModule.Tag] = "data-testid=Screen-ThrowsInViewModel"
	})
end

local function renderEntry(Entry)
	-- upvalues: TypedReactModule (copy), ThrowsInRender (copy), ThrowsInViewModel (copy)
	return if Entry.name == "ThrowsInRender" then TypedReactModule.createElement(ThrowsInRender) elseif Entry.name == "ThrowsInViewModel" then TypedReactModule.createElement(ThrowsInViewModel, { entry = Entry }) else TypedReactModule.createElement("TextLabel", {
		Text = Entry.name,
		Size = UDim2.fromOffset(100, 40),
		[TypedReactModule.Tag] = `data-testid=Screen-{Entry.name}`
	})
end

local function caughtRoutes(p1)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.LuaAppErrorRecovery_PageBoundaryCaught then
			table.insert(List, value.data.customFields.route)
		end
	end
	return List
end

local function _(Frame: Frame)
	return {
		Frame.AbsolutePosition.X,
		Frame.AbsolutePosition.Y,
		Frame.AbsoluteSize.X,
		Frame.AbsoluteSize.Y
	}
end

local function mountShell()
	-- upvalues: Callback1 (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CoreGui (copy), List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy), Callback (copy)
	local CallbackResult, CallbackResult2 = Callback1({ viewport = Vector2.new(390, 844) }, { createTransientRequests = CreateTransientRequestsModule })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = CreateChromeLayoutStoreModule(),
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), ScreenGui (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		ScreenGui:Destroy()
	end)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		overlayGui = ScreenGui,
		preferences = { reducedMotion = true }
	}, {
		Root = TypedReactModule.createElement(AppShellRootModule, {
			layout = RootLayoutModule,
			renderEntry = renderEntry,
			affixedLayer = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				[TypedReactModule.Tag] = "data-testid=Chrome"
			})
		})
	}))
	Callback(function()
		-- upvalues: RenderResult (copy)
		RenderResult.getByTestId("Screen-Home")
	end)
	
	return CallbackResult, AppShellModule, RenderResult
end

ItFunction("empties only the throwing page, reports its route, keeps the shell still and Back working", function()
	-- upvalues: mountShell (copy), ExpectFunction (copy), caughtRoutes (copy), ActFunction (copy), Callback (copy)
	local MountShellResult, MountShellResult2, MountShellResult3 = mountShell()
	local ChromeByTestId = MountShellResult3.getByTestId("Chrome")
	local ScreenHomeByTestId = MountShellResult3.getByTestId("Screen-Home")
	local list = {
		ChromeByTestId.AbsolutePosition.X,
		ChromeByTestId.AbsolutePosition.Y,
		ChromeByTestId.AbsoluteSize.X,
		ChromeByTestId.AbsoluteSize.Y
	}
	local list1 = {
		ScreenHomeByTestId.AbsolutePosition.X,
		ScreenHomeByTestId.AbsolutePosition.Y,
		ScreenHomeByTestId.AbsoluteSize.X,
		ScreenHomeByTestId.AbsoluteSize.Y
	}
	ExpectFunction(#caughtRoutes(MountShellResult)).toBe(0)
	
	local function stackNames()
		-- upvalues: MountShellResult2 (copy)
		local List = {}
		
		for _, value in MountShellResult2.state.activeContext(false).pageStack do
			table.insert(List, value.name)
		end
		return List
	end
	
	for i, value in { "ThrowsInRender", "ThrowsInViewModel" } do
		ActFunction(function()
			-- upvalues: MountShellResult2 (copy), value (copy)
			MountShellResult2.navigation.navigate(value, {})
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), caughtRoutes (upval), MountShellResult (copy), i (copy)
			ExpectFunction(#caughtRoutes(MountShellResult)).toBe(i)
		end)
		ExpectFunction((stackNames())).toEqual({ "Home", value })
		ExpectFunction(MountShellResult3.queryByTestId(`Screen-{value}`)).toBeNil()
		ExpectFunction(MountShellResult3.getByTestId("Screen-Home")).toBe(ScreenHomeByTestId)
		ExpectFunction({
			ChromeByTestId.AbsolutePosition.X,
			ChromeByTestId.AbsolutePosition.Y,
			ChromeByTestId.AbsoluteSize.X,
			ChromeByTestId.AbsoluteSize.Y
		}).toEqual(list)
		ExpectFunction({
			ScreenHomeByTestId.AbsolutePosition.X,
			ScreenHomeByTestId.AbsolutePosition.Y,
			ScreenHomeByTestId.AbsoluteSize.X,
			ScreenHomeByTestId.AbsoluteSize.Y
		}).toEqual(list1)
		ActFunction(function()
			-- upvalues: MountShellResult2 (copy)
			MountShellResult2.navigation.goBack()
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), stackNames (copy)
			ExpectFunction((stackNames())).toEqual({ "Home" })
		end)
	end
	ExpectFunction((caughtRoutes(MountShellResult))).toEqual({ "ThrowsInRender", "ThrowsInViewModel" })
	ExpectFunction(#MountShellResult.takeReportedErrors()).toBe(2)
end)
ItFunction("mounts one boundary per route entry: one at mount, one more per navigation", function()
	-- upvalues: PageErrorBoundaryModule (copy), List (copy), mountShell (copy), ExpectFunction (copy), ActFunction (copy), Callback (copy)
	local Count = 0
	local Count1 = 0
	local InitFunction = PageErrorBoundaryModule.init
	local RenderFunction = PageErrorBoundaryModule.render
	
	function PageErrorBoundaryModule.init(p2)
		-- upvalues: Count (ref), InitFunction (copy)
		Count += 1
		InitFunction(p2)
	end
	
	function PageErrorBoundaryModule.render(Element)
		-- upvalues: Count1 (ref), RenderFunction (copy)
		Count1 += 1
		
		return RenderFunction(Element)
	end
	
	table.insert(List, function()
		-- upvalues: PageErrorBoundaryModule (copy), InitFunction (copy), RenderFunction (copy)
		PageErrorBoundaryModule.init = InitFunction
		PageErrorBoundaryModule.render = RenderFunction
	end)
	local _, MountShellResult2, MountShellResult3 = mountShell()
	ExpectFunction(Count).toBe(1)
	ExpectFunction(Count1).toBe(1)
	ActFunction(function()
		-- upvalues: MountShellResult2 (copy)
		MountShellResult2.navigation.navigate("Healthy", {})
	end)
	Callback(function()
		-- upvalues: MountShellResult3 (copy)
		MountShellResult3.getByTestId("Screen-Healthy")
	end)
	ExpectFunction(Count).toBe(2)
end)