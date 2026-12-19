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
local List = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.sendTTIStat, function()
	-- upvalues: List (copy)
	return function(p1)
		-- upvalues: List (upval)
		table.insert(List, p1.statName)
	end
end)
local Tbl = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.frameSignal, function()
	-- upvalues: Tbl (copy)
	return {
		once = function(p1)
			-- upvalues: Tbl (upval)
			table.insert(Tbl, p1)
			
			return { Disconnect = function() end }
		end
	}
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List1 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List1 (copy), List (copy), Tbl (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List1, 1, -1 do
		List1[i]()
	end
	table.clear(List1)
	table.clear(List)
	table.clear(Tbl)
end)
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home" },
	roles = {
		Home = { region = "content" },
		Detail = { region = "content" },
		Lazy = { region = "content" },
		Side = { region = "support" }
	}
})

local function renderEntry(p1)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = p1.name, Size = UDim2.fromOffset(100, 40) })
end

local function setup()
	-- upvalues: Callback (copy), CreateAppShellModule (copy), ShellTestStructureModuleResult (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List1 (copy), v1 (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), renderEntry (copy), GetTimeToInteractiveStoreModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1280, 720) }, nil)
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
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
	table.insert(List1, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	v1.install()
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(AppShellRootModule, { layout = RootLayoutModule, renderEntry = renderEntry })
	}))
	
	return AppShellModule, GetTimeToInteractiveStoreModule(CallbackResult)
end

local function _(p1, p2)
	-- upvalues: ActFunction (copy), Tbl (copy)
	ActFunction(function()
		-- upvalues: p1 (copy), p2 (copy)
		p1.commands.navigate(p2)
	end)
	ActFunction(function()
		-- upvalues: Tbl (upval)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end)
end

ItFunction("a plain page's entry ends its NavigateTo_ event at the next frame", function()
	-- upvalues: setup (copy), ActFunction (copy), Tbl (copy), ExpectFunction (copy), List (copy)
	local SetupResult = setup()
	local v2 = "Detail"
	ActFunction(function()
		-- upvalues: SetupResult (copy), v2 (copy)
		SetupResult.commands.navigate(v2)
	end)
	ActFunction(function()
		-- upvalues: Tbl (upval)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end)
	ExpectFunction(table.find(List, "NavigateTo_Detail")).never.toBeNil()
end)
ItFunction("every page ends through SplitPaneLayout, one that lua-apps registers outside its page wrapper included", function()
	-- upvalues: setup (copy), ActFunction (copy), Tbl (copy), ExpectFunction (copy), List (copy)
	local SetupResult = setup()
	local v3 = "Lazy"
	ActFunction(function()
		-- upvalues: SetupResult (copy), v3 (copy)
		SetupResult.commands.navigate(v3)
	end)
	ActFunction(function()
		-- upvalues: Tbl (upval)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end)
	ExpectFunction(table.find(List, "NavigateTo_Lazy")).never.toBeNil()
end)
ItFunction("a page already drawn in its pane ends its event when navigation makes it the ActivePage again", function()
	-- upvalues: setup (copy), ActFunction (copy), Tbl (copy), List (copy), ExpectFunction (copy)
	local SetupResult = setup()
	local v4 = "Side"
	ActFunction(function()
		-- upvalues: SetupResult (copy), v4 (copy)
		SetupResult.commands.navigate(v4)
	end)
	ActFunction(function()
		-- upvalues: Tbl (upval)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end)
	table.clear(List)
	local v5 = "Home"
	ActFunction(function()
		-- upvalues: SetupResult (copy), v5 (copy)
		SetupResult.commands.navigate(v5)
	end)
	ActFunction(function()
		-- upvalues: Tbl (upval)
		local Copy = table.clone(Tbl)
		table.clear(Tbl)
		
		for _, value in Copy do
			value()
		end
	end)
	ExpectFunction(table.find(List, "NavigateTo_Home")).never.toBeNil()
end)