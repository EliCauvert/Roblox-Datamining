local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(AfterEachFunction)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function renderEntry(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = p1.name, Size = UDim2.fromOffset(100, 40) })
end

local function setup(RenderHeader)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List (copy), v1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 1000) }, nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = {
			Home = { region = "content" },
			Charts = { region = "content" }
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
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
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	v1.install()
	
	return AppShellModule, RootLayoutModule, (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(AppShellRootModule, {
			layout = RootLayoutModule,
			renderEntry = renderEntry,
			renderHeader = RenderHeader
		})
	})))
end

local function _(p1, p2)
	for _, value in p1.surfaces(false).main do
		if value.entry == p2 then
			return value.headerKey
		end
	end
	error("no surface for the entry")
end

ItFunction("keeps the suspended source's frame at the full-screen content region while a window is open", function()
	-- upvalues: setup (copy), ExpectFunction (copy), ActFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup()
	local PageStackEntry = SetupResult.state.activeContext(false).pageStack[1]
	local HeaderKey = nil
	
	for _, value in SetupResult2.surfaces(false).main do
		if value.entry == PageStackEntry then
			HeaderKey = value.headerKey
			local v2 = SetupResult2.entryWidthOf(PageStackEntry)(false)
			ExpectFunction(SetupResult3.getByTestId(`HeaderKey-{HeaderKey}`).Size.X.Offset).toBe(v2)
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.commands.navigate("Charts")
			end)
			local PageStackEntry1 = SetupResult.state.activeContext(false).pageStack[1]
			ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
			ExpectFunction(SetupResult3.getByTestId(`HeaderKey-{HeaderKey}`).Size.X.Offset).toBe(v2)
			local GetByTestIdFunction = SetupResult3.getByTestId
			local v3 = "HeaderKey-%*"
			local HeaderKey1 = nil
			
			for _, value1 in SetupResult2.surfaces(false).main do
				if value1.entry == PageStackEntry1 then
					HeaderKey1 = value1.headerKey
					ExpectFunction(GetByTestIdFunction((v3:format(HeaderKey1))).Size.X.Offset).toBe(844)
					
					return
				end
			end
			error("no surface for the entry")
			HeaderKey1 = nil
		end
	end
	error("no surface for the entry")
	HeaderKey = nil
end)
ItFunction("draws a window's header bar in a rounded CanvasGroup with room below the bar, and no other header bar", function()
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List (copy), v1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy), ActFunction (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 1000) }, nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = {
			Home = { region = "content" },
			Charts = { region = "content" }
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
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
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	v1.install()
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(AppShellRootModule, {
			layout = RootLayoutModule,
			renderEntry = renderEntry,
			renderHeader = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 0,
					Size = UDim2.new(1, 0, 0, 56)
				})
			end
		})
	}))
	local PageStackEntry = AppShellModule.state.activeContext(false).pageStack[1]
	ActFunction(function()
		-- upvalues: AppShellModule (copy)
		AppShellModule.commands.navigate("Charts")
	end)
	local PageStackEntry1 = AppShellModule.state.activeContext(false).pageStack[1]
	local HeaderKey = nil
	
	for _, value in RootLayoutModule.surfaces(false).main do
		if value.entry == PageStackEntry1 then
			HeaderKey = value.headerKey
			ExpectFunction(RenderResult.getByTestId(`HeaderBar-{HeaderKey}`).ClassName).toBe("Frame")
			ActFunction(function()
				-- upvalues: RootLayoutModule (copy), PageStackEntry1 (copy)
				RootLayoutModule.chromeLayoutOf(PageStackEntry1.key).setHeight(56)
			end)
			local ByTestId = RenderResult.getByTestId(`HeaderBar-{HeaderKey}`)
			ExpectFunction(ByTestId.ClassName).toBe("CanvasGroup")
			local UICorner = ByTestId:FindFirstChildOfClass("UICorner")
			ExpectFunction(UICorner).never.toBeNil()
			ExpectFunction(UICorner.CornerRadius.Offset > 0).toBe(true)
			ExpectFunction(ByTestId.Size).toEqual(UDim2.new(1, 0, 0, 112 + UICorner.CornerRadius.Offset))
			local GetByTestIdFunction = RenderResult.getByTestId
			local v4 = "HeaderBar-%*"
			local HeaderKey1 = nil
			
			for _, value1 in RootLayoutModule.surfaces(false).main do
				if value1.entry == PageStackEntry then
					HeaderKey1 = value1.headerKey
					ExpectFunction(GetByTestIdFunction((v4:format(HeaderKey1))).ClassName).toBe("Frame")
					
					return
				end
			end
			error("no surface for the entry")
			HeaderKey1 = nil
		end
	end
	error("no surface for the entry")
	HeaderKey = nil
end)
ItFunction("rounds a window's page cover with the window's corner, and no other page cover", function()
	-- upvalues: setup (copy), TypedReactModule (copy), ActFunction (copy), ExpectFunction (copy)
	local SetupResult, SetupResult2, SetupResult3 = setup(function()
		-- upvalues: TypedReactModule (upval)
		return TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			Size = UDim2.new(1, 0, 0, 56)
		})
	end)
	local PageStackEntry = SetupResult.state.activeContext(false).pageStack[1]
	ActFunction(function()
		-- upvalues: SetupResult (copy)
		SetupResult.commands.navigate("Charts")
	end)
	local PageStackEntry1 = SetupResult.state.activeContext(false).pageStack[1]
	ActFunction(function()
		-- upvalues: SetupResult2 (copy), PageStackEntry1 (copy)
		SetupResult2.chromeLayoutOf(PageStackEntry1.key).setHeight(56)
	end)
	local GetByTestIdFunction = SetupResult3.getByTestId
	local v5 = "PageCover-%*"
	local HeaderKey = nil
	
	for _, value in SetupResult2.surfaces(false).main do
		if value.entry == PageStackEntry1 then
			HeaderKey = value.headerKey
			local ByTestId = GetByTestIdFunction((v5:format(HeaderKey)))
			ExpectFunction(ByTestId.ClipsDescendants).toBe(true)
			ExpectFunction(ByTestId.Position).toEqual(UDim2.fromOffset(0, 56))
			ExpectFunction(ByTestId.Size).toEqual(UDim2.new(1, 0, 1, -56))
			local Fill = ByTestId:FindFirstChild("Fill")
			ExpectFunction(Fill).never.toBeNil()
			local UICorner = Fill:FindFirstChildOfClass("UICorner")
			ExpectFunction(UICorner).never.toBeNil()
			ExpectFunction(UICorner.CornerRadius.Offset > 0).toBe(true)
			ExpectFunction(Fill.Position).toEqual(UDim2.fromOffset(0, -56))
			ExpectFunction(Fill.Size).toEqual(UDim2.new(1, 0, 1, 56))
			local GetByTestIdFunction1 = SetupResult3.getByTestId
			local v6 = "PageCover-%*"
			local HeaderKey1 = nil
			
			for _, value1 in SetupResult2.surfaces(false).main do
				if value1.entry == PageStackEntry then
					HeaderKey1 = value1.headerKey
					local ByTestId1 = GetByTestIdFunction1((v6:format(HeaderKey1)))
					ExpectFunction(ByTestId1:FindFirstChildOfClass("UICorner")).toBeNil()
					ExpectFunction(ByTestId1:FindFirstChild("Fill")).toBeNil()
					
					return
				end
			end
			error("no surface for the entry")
			HeaderKey1 = nil
		end
	end
	error("no surface for the entry")
	HeaderKey = nil
end)