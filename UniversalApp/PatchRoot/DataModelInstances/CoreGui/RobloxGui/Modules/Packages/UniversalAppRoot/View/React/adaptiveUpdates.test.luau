local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local Insets = { left = 0, top = 0, right = 0, bottom = 0 }
local Insets1 = Insets
local Tbl = {}
local v1 = nil
local Tbl1 = {}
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

for _, value in {
	Parent.UniversalAppRoot.View.React.App,
	Parent.AppShell.View.React.AppShellRoot,
	Parent.AppShell.View.React.SplitPaneLayout,
	Parent.AppShell.View.React.SupportPaneControls,
	Parent.AppShell.View.React.TransientLayer,
	Parent.AppChrome.View.React.AffixedChrome,
	Parent.AppChrome.View.React.AppBackground,
	Parent.FoundationChrome.Components.HeaderBar.View.React.HeaderBarView,
	Parent.FoundationChrome.Components.NavigationBar.View.React.NavigationBarView,
	Parent.FoundationChrome.Components.NavigationRail.View.React.NavigationRailView,
	Parent.AppChrome.View.React.ScreenTopSlot,
	Parent.AppChrome.View.React.ScreenBottomSlot,
	Parent.PageRuntime.View.React.PageFrame,
	Parent.PageRuntime.View.React.PageStickyHeader,
	Parent.PageRuntime.View.React.PageScroller
} do
	Jest.mock(value, function()
		-- upvalues: Jest (copy), value (copy), Tbl1 (copy)
		local RequireActualResult = Jest.requireActual(value)
		
		local function _(Callback)
			-- upvalues: Tbl1 (upval), value (upval)
			return function(p1)
				-- upvalues: Tbl1 (upval), value (upval), Callback (copy)
				Tbl1[value.Name] = (Tbl1[value.Name] or 0) + 1
				
				return Callback(p1)
			end
		end
		
		if type(RequireActualResult) == "table" then
			local Copy = table.clone(RequireActualResult)
			local Type = RequireActualResult.type
			
			function Copy.type(p1)
				-- upvalues: Tbl1 (upval), value (upval), Type (copy)
				Tbl1[value.Name] = (Tbl1[value.Name] or 0) + 1
				
				return Type(p1)
			end
			
			return Copy
		else
			return function(p1)
				-- upvalues: Tbl1 (upval), value (upval), RequireActualResult (copy)
				Tbl1[value.Name] = (Tbl1[value.Name] or 0) + 1
				
				return RequireActualResult(p1)
			end
		end
	end)
end
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local PagesStringsModule = require(Parent.Pages.PagesStrings)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local list = {
	"ContentPane", "SupportPane", "AppTopBar",
	"ShellFoundationContainer.HeaderBar", "ShellFoundationContainer.SubTabs",
	"AppNavRail", "AppBottomBar", "AppInsetBackground",
	"AppRailTopInsetBackground", "AppBottomInsetBackground", "PageCanvas"
}

local function _()
	-- upvalues: PagesStringsModule (copy)
	return table.clone(assert(PagesStringsModule.load("en-us")))
end

local list1 = { "ContentPane", "AppTopBar", "--page-home" }
local List = {}
BeforeEachFunction(function()
	-- upvalues: v1 (ref), CreateFakeInputStoreModule (copy)
	v1 = CreateFakeInputStoreModule()
end)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), Insets1 (ref), Insets (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	Insets1 = Insets
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local _ = function(Value)
	-- upvalues: Insets1 (ref), Tbl (copy)
	Insets1 = Value
	
	for i in table.clone(Tbl) do
		i()
	end
end

local function rect(p1, p2)
	local RootByTestId = p1.getByTestId("Root")
	local QueryByTestIdResult = p1.queryByTestId(p2)
	
	return QueryByTestIdResult ~= nil and {
		position = QueryByTestIdResult.AbsolutePosition - RootByTestId.AbsolutePosition,
		size = QueryByTestIdResult.AbsoluteSize,
		visible = QueryByTestIdResult.Visible
	}
end

local function geometry(p1)
	-- upvalues: list (copy), rect (copy)
	local t = {}
	
	for _, value in list do
		t[value] = rect(p1, value)
	end
	local PageCanvas = t.PageCanvas
	
	if PageCanvas then
		PageCanvas.size = Vector2.new(PageCanvas.size.X, 0)
	end
	local PageScrollerByTestId = p1.getByTestId("PageScroller")
	t.PageScroller = {
		scrollingEnabled = PageScrollerByTestId.ScrollingEnabled,
		scrollBarThickness = PageScrollerByTestId.ScrollBarThickness
	}
	
	return t
end

local _ = function(p2)
	-- upvalues: geometry (copy), rect (copy)
	return { geometry = geometry(p2), page = rect(p2, "--page-home") }
end

local function kept(p2)
	-- upvalues: list1 (copy)
	local ByTestIds = {}
	
	for _, value in list1 do
		ByTestIds[value] = p2.getByTestId(value)
	end
	return ByTestIds
end

local _ = function(p3)
	-- upvalues: Tbl1 (copy)
	local t = {}
	
	for i, value in Tbl1 do
		if p3 < value then
			t[i] = value
		end
	end
	return t
end

local function mount(From)
	-- upvalues: Insets1 (ref), Tbl (copy), v1 (ref), Callback (copy), PagesStringsModule (copy), CreateAppModule (copy), PagesRootModule (copy), List (copy), TypedReactModule (copy), UniversalAppRootModule (copy), ReactTestingLibraryModule (copy), Callback1 (copy), ExpectFunction (copy)
	Insets1 = From.insets
	
	for i in table.clone(Tbl) do
		i()
	end
	v1.setTouchEnabled(From.isTouch)
	v1.setLastInputMode(From.inputMode)
	local CallbackResult, CallbackResult2 = Callback({ viewport = From.viewport, orientation = From.orientation }, {
		localeTables = {
			["en-us"] = table.clone(assert(PagesStringsModule.load("en-us")))
		}
	})
	CallbackResult.respond(function()
		return { ok = true, status = 200, body = "{}", headers = {} }
	end)
	CallbackResult2.setTokenScale(From.scale)
	local AppModule = CreateAppModule({
		registry = PagesRootModule,
		pageStrings = PagesStringsModule
	})
	table.insert(List, function()
		-- upvalues: AppModule (copy), CallbackResult2 (copy)
		AppModule.destroy()
		CallbackResult2.destroy()
	end)
	local RenderResult = ReactTestingLibraryModule.render((function()
		-- upvalues: TypedReactModule (upval), From (copy), UniversalAppRootModule (upval), AppModule (copy)
		return TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(From.viewport.X, From.viewport.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			App = TypedReactModule.createElement(UniversalAppRootModule, { app = AppModule })
		})
	end)())
	Callback1(function()
		-- upvalues: ExpectFunction (upval), RenderResult (copy)
		ExpectFunction(RenderResult.getByTestId("--page-home").AbsoluteSize.X > 0).toBe(true)
	end)
	
	return {
		result = RenderResult,
		setViewport = function(Vector, Orientation)
			-- upvalues: RenderResult (copy), CallbackResult2 (copy)
			RenderResult.getByTestId("Root").Size = UDim2.fromOffset(Vector.X, Vector.Y)
			CallbackResult2.setViewportSize(Vector, Orientation)
		end,
		setScale = function(p4)
			-- upvalues: CallbackResult2 (copy)
			CallbackResult2.setTokenScale(p4)
		end
	}
end

local _ = function(p4)
	-- upvalues: mount (copy), geometry (copy), rect (copy), ReactTestingLibraryModule (copy)
	local Result = mount(p4).result
	local config = {
		geometry = geometry(Result),
		page = rect(Result, "--page-home")
	}
	ReactTestingLibraryModule.cleanup()
	
	return config
end

local _ = function(Tbl, List)
	local Copy = table.clone(Tbl)
	
	for i, value in List do
		Copy[i] = value
	end
	return Copy
end

local Tbl2 = {
	isTouch = false,
	inputMode = "Cursor",
	scale = 1,
	viewport = Vector2.new(1000, 600),
	orientation = Enum.ScreenOrientation.LandscapeLeft,
	insets = Insets
}
local Copy = table.clone(Tbl2)

for i, value1 in { insets = { left = 44, top = 0, right = 0, bottom = 21 } } do
	Copy[i] = value1
end
local Copy1 = table.clone(Tbl2)

for i1, value2 in { insets = { left = 0, top = 0, right = 44, bottom = 21 } } do
	Copy1[i1] = value2
end
local Tbl3 = {}
local config = {
	name = "a resize",
	hasHeaderActionsChange = true,
	from = Tbl2
}
local Copy2 = table.clone(Tbl2)

for i2, value3 in { viewport = Vector2.new(1200, 700) } do
	Copy2[i2] = value3
end
config.to = Copy2

function config.change(p4)
	p4.setViewport(Vector2.new(1200, 700), Enum.ScreenOrientation.LandscapeLeft)
end

local config1 = {
	name = "a rotation",
	hasHeaderActionsChange = true,
	from = Tbl2
}
local Copy3 = table.clone(Tbl2)

for i3, value4 in {
	viewport = Vector2.new(600, 1000),
	orientation = Enum.ScreenOrientation.Portrait
} do
	Copy3[i3] = value4
end
config1.to = Copy3

function config1.change(p4)
	p4.setViewport(Vector2.new(600, 1000), Enum.ScreenOrientation.Portrait)
end

local config2 = {
	name = "an inset-only safe-area change",
	from = Copy,
	to = Copy1,
	change = function()
		-- upvalues: Copy1 (copy), Insets1 (ref), Tbl (copy)
		Insets1 = Copy1.insets
		
		for i in table.clone(Tbl) do
			i()
		end
	end
}
local config11 = { name = "a touch change", from = Tbl2 }
local Copy4 = table.clone(Tbl2)

for i4, value5 in { isTouch = true } do
	Copy4[i4] = value5
end
config11.to = Copy4

function config11.change()
	-- upvalues: v1 (ref)
	v1.setTouchEnabled(true)
end

local config21 = { name = "an input-mode change", from = Tbl2 }
local Copy5 = table.clone(Tbl2)

for i5, value6 in { inputMode = "Focus" } do
	Copy5[i5] = value6
end
config21.to = Copy5

function config21.change()
	-- upvalues: v1 (ref)
	v1.setLastInputMode("Focus")
end

Tbl3[1] = config
Tbl3[2] = config1
Tbl3[3] = config2
Tbl3[4] = config11
Tbl3[5] = config21
DescribeFunction("adaptive updates", function()
	-- upvalues: Tbl3 (copy), ItFunction (copy), mount (copy), geometry (copy), rect (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), Tbl1 (copy), ActFunction (copy), Tbl2 (copy), Callback1 (copy), kept (copy)
	for _, value in Tbl3 do
		ItFunction(`draws a fresh build's frame after {value.name}, in the same tick and with no re-render`, function()
			-- upvalues: value (copy), mount (upval), geometry (upval), rect (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Tbl1 (upval), ActFunction (upval)
			local Result = mount(value.to).result
			local config = {
				geometry = geometry(Result),
				page = rect(Result, "--page-home")
			}
			ReactTestingLibraryModule.cleanup()
			local MountResult = mount(value.from)
			local Result1 = MountResult.result
			ExpectFunction({
				geometry = geometry(Result1),
				page = rect(Result1, "--page-home")
			}).never.toEqual(config)
			table.clear(Tbl1)
			value.change(MountResult)
			local Result2 = MountResult.result
			ExpectFunction({
				geometry = geometry(Result2),
				page = rect(Result2, "--page-home")
			}).toEqual(config)
			ActFunction(function() end)
			
			if value.hasHeaderActionsChange then
				Tbl1.HeaderBarView = nil
			end
			local t = {}
			
			for i, value1 in Tbl1 do
				if value1 > 0 then
					t[i] = value1
				end
			end
			ExpectFunction(t).toEqual({})
		end)
	end
	ItFunction("draws a fresh build's frame at each width of a 1200 -> 500 -> 1200 resize, after one wait", function()
		-- upvalues: Tbl2 (upval), mount (upval), geometry (upval), rect (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local Copy = table.clone(Tbl2)
		
		for i, value in { viewport = Vector2.new(1200, 700) } do
			Copy[i] = value
		end
		local Copy1 = table.clone(Tbl2)
		
		for i1, value1 in { viewport = Vector2.new(500, 700) } do
			Copy1[i1] = value1
		end
		local Result = mount(Copy).result
		local config = {
			geometry = geometry(Result),
			page = rect(Result, "--page-home")
		}
		ReactTestingLibraryModule.cleanup()
		local Result1 = mount(Copy1).result
		local config1 = {
			geometry = geometry(Result1),
			page = rect(Result1, "--page-home")
		}
		ReactTestingLibraryModule.cleanup()
		local MountResult = mount(Copy)
		local Result2 = MountResult.result
		ExpectFunction({
			geometry = geometry(Result2),
			page = rect(Result2, "--page-home")
		}).toEqual(config)
		MountResult.setViewport(Copy1.viewport, Copy1.orientation)
		task.wait()
		local Result3 = MountResult.result
		ExpectFunction({
			geometry = geometry(Result3),
			page = rect(Result3, "--page-home")
		}).toEqual(config1)
		MountResult.setViewport(Copy.viewport, Copy.orientation)
		task.wait()
		local Result4 = MountResult.result
		ExpectFunction({
			geometry = geometry(Result4),
			page = rect(Result4, "--page-home")
		}).toEqual(config)
	end)
	ItFunction("draws a fresh build's frame after a token-scale change, rendering each chrome and shell component at most once", function()
		-- upvalues: Tbl2 (upval), mount (upval), geometry (upval), rect (upval), ReactTestingLibraryModule (upval), Tbl1 (upval), ActFunction (upval), ExpectFunction (upval), Callback1 (upval)
		local Copy = table.clone(Tbl2)
		
		for i, value in { scale = 1.5 } do
			Copy[i] = value
		end
		local Result = mount(Copy).result
		local config = {
			geometry = geometry(Result),
			page = rect(Result, "--page-home")
		}
		ReactTestingLibraryModule.cleanup()
		local MountResult = mount(Tbl2)
		table.clear(Tbl1)
		ActFunction(function()
			-- upvalues: MountResult (copy)
			MountResult.setScale(1.5)
		end)
		Tbl1.HeaderBarView = nil
		ExpectFunction(Tbl1.App).toBeNil()
		local t = {}
		
		for i1, value1 in Tbl1 do
			if value1 > 1 then
				t[i1] = value1
			end
		end
		ExpectFunction(t).toEqual({})
		
		local function columns(p4)
			local Copy = table.clone(p4.geometry)
			Copy.PageCanvas = nil
			local PageCanvas = p4.geometry.PageCanvas
			local Page = p4.page
			
			return {
				geometry = Copy,
				canvas = {
					position = Vector2.new(math.round(PageCanvas.position.X * 100) / 100, math.round(PageCanvas.position.Y * 100) / 100),
					width = PageCanvas.size.X,
					visible = PageCanvas.visible
				},
				page = { x = Page.position.X, width = Page.size.X }
			}
		end
		
		local Result1 = MountResult.result
		ExpectFunction((columns({
			geometry = geometry(Result1),
			page = rect(Result1, "--page-home")
		}))).toEqual((columns(config)))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), MountResult (copy), geometry (upval), rect (upval), config (copy)
			local Result = MountResult.result
			ExpectFunction({
				geometry = geometry(Result),
				page = rect(Result, "--page-home")
			}).toEqual(config)
		end)
	end)
	local Copy = table.clone(Tbl3)
	table.insert(Copy, {
		name = "a token-scale change",
		from = Tbl2,
		change = function(p4)
			p4.setScale(1.5)
		end
	})
	
	for _, value1 in Copy do
		ItFunction(`keeps the pane, top bar and page instances after {value1.name}`, function()
			-- upvalues: mount (upval), value1 (copy), kept (upval), ActFunction (upval), ExpectFunction (upval)
			local MountResult = mount(value1.from)
			local KeptResult = kept(MountResult.result)
			value1.change(MountResult)
			ActFunction(function() end)
			local KeptResult1 = kept(MountResult.result)
			
			for i, value in KeptResult do
				ExpectFunction(KeptResult1[i]).toBe(value)
			end
		end)
	end
end)