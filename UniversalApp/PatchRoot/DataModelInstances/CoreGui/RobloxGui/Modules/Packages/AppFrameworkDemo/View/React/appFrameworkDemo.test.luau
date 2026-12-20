local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local BeforeAllFunction = JestGlobalsModule.beforeAll
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local Registry = (function()
	-- upvalues: Parent (copy)
	local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
	local DevPagesModule = require(Parent.DevPages.DevPages)
	
	local function _(p1)
		return function(p2, p3)
			-- upvalues: p1 (copy)
			return p1().createEntryViewModel(p2, p3)
		end
	end
	
	local function loadDemoList()
		-- upvalues: Parent (upval)
		return require(Parent.DemoList.DemoListPage)
	end
	
	local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
	
	local function build()
		-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), loadDemoList (copy), DevPagesModule (copy)
		local Load = DevPagesModule.MockRootDiscovery.load
		local Load1 = DevPagesModule.MockPageDiscovery.load
		local Load2 = DevPagesModule.MockPageDetail.load
		local LoadFunction = DevPagesModule.MockNoFocusTargetBare.load
		
		return ShellTestStructureModule({
			bar = {
				{ route = "DemoList", labelKey = "Previews.Label" },
				{
					route = "MockRootDiscovery",
					labelKey = "LuaAppsNext.MockRootDiscovery.NavLabel"
				}
			},
			pages = {
				AppLayoutsModule.page("DemoList", { header = { titleKey = "Previews.Title" } }, loadDemoList, nil, function(p1, p2)
					-- upvalues: loadDemoList (copy)
					return loadDemoList().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.page("MockRootDiscovery", {
					header = { titleKey = "LuaAppsNext.MockRootDiscovery.Title" }
				}, DevPagesModule.MockRootDiscovery.load, nil, function(p1, p2)
					-- upvalues: Load (copy)
					return Load().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.page("MockPageDiscovery", {
					header = {
						titleKey = "LuaAppsNext.MockPageDiscovery.Title",
						leadingAction = "back"
					}
				}, DevPagesModule.MockPageDiscovery.load, nil, function(p1, p2)
					-- upvalues: Load1 (copy)
					return Load1().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.page("MockPageDetail", {
					header = DevPagesModule.MockPageDetail.route.header,
					layout = { composition = "detail" }
				}, DevPagesModule.MockPageDetail.load, nil, function(p1, p2)
					-- upvalues: Load2 (copy)
					return Load2().createEntryViewModel(p1, p2)
				end),
				AppLayoutsModule.page("MockNoFocusTargetBare", { chrome = { navBar = "hidden", hasHeaderBar = false } }, DevPagesModule.MockNoFocusTargetBare.load, nil, function(p1, p2)
					-- upvalues: LoadFunction (copy)
					return LoadFunction().createEntryViewModel(p1, p2)
				end)
			}
		})
	end
	
	return {
		create = function()
			-- upvalues: build (copy)
			return build().registry
		end,
		createNavigationStructure = function()
			-- upvalues: build (copy)
			return build().structure
		end
	}
end)()
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost

local function createHost(p1)
	-- upvalues: CreateTestRobloxAppHostModule (copy)
	return (CreateTestRobloxAppHostModule(p1))
end

local Callback1 = createHost
Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: Callback1 (ref)
	return function(p1)
		-- upvalues: Callback1 (upval)
		return Callback1(p1)
	end
end)
local DemoSessionModule = require(Parent.RobloxAppHost.demoSession)
local AppFrameworkDemoReactModule = require(Parent.AppFrameworkDemo.View.React.AppFrameworkDemoReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local Callback = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)

local function _(Name, Label, p1)
	return { name = Name, label = Label, openItems = p1 or {} }
end

local list = {
	{
		id = "screens",
		title = "Screens and tabs",
		description = "Screen Switching.",
		entries = {
			{
				name = "MockRootDiscovery",
				label = "Root Discovery (MockRootDiscovery)",
				openItems = {}
			}
		}
	},
	{
		id = "pages",
		title = "Page navigation",
		description = "Page Navigation.",
		entries = {
			{
				name = "MockPageDiscovery",
				label = "Page Discovery (MockPageDiscovery)",
				openItems = {}
			}
		}
	},
	{
		id = "regions",
		title = "Regions and panes",
		description = "Screen Regions.",
		entries = {
			{
				name = "MockAffixedConditional",
				label = "Affixed: Conditional (MockAffixedConditional)",
				openItems = {}
			}
		}
	},
	{
		id = "transients",
		title = "Transients",
		description = "Transient Presentation.",
		entries = {
			{
				name = "MockBottomSheet",
				label = "Bottom Sheet (MockBottomSheet)",
				openItems = { "O3" } or {}
			}
		}
	},
	{
		id = "focus",
		title = "Focus and input",
		description = "Where focus lands.",
		entries = {
			{
				name = "MockNoFocusTargetBare",
				label = "No focus target (bare) (MockNoFocusTargetBare)",
				openItems = {}
			}
		}
	},
	{
		id = "data",
		title = "Data and async",
		description = "Fixtures and Reload.",
		entries = {}
	}
}
DemoSessionModule.setGroups(list)
DemoSessionModule.setTemplateWide({ "LPLAT-138", "R4" })

local _ = function(p1)
	-- upvalues: Callback2 (copy), ExpectFunction (copy), Callback (copy)
	Callback2(function()
		-- upvalues: p1 (copy), ExpectFunction (upval)
		ExpectFunction(p1.getByTestId("--foundation-header-bar--actions--back").Parent.AbsoluteSize.X).toBeGreaterThan(0)
	end)
	Callback(p1.getByTestId("--foundation-header-bar--actions--back"))
end

local List = {}
local List1 = {}

local _ = function(p1, p2)
	-- upvalues: v1 (copy), ActFunction (copy)
	v1.coreGui.setSelection(p1.getByTestId("ContentPane"))
	ActFunction(function()
		-- upvalues: v1 (upval), p2 (copy)
		v1.coreGui.press(p2)
	end)
end

local function render()
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), AppFrameworkDemoReactModule (copy), Registry (copy), Parent (copy), Callback2 (copy), ExpectFunction (copy)
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(AppFrameworkDemoReactModule, {
		registry = Registry,
		pageStrings = require(Parent.DevPages.DevPagesStrings)
	}))
	Callback2(function()
		-- upvalues: ExpectFunction (upval), RenderResult (copy)
		ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
	end)
	
	return RenderResult
end

local _ = function(p1, p2)
	-- upvalues: Callback2 (copy), ActFunction (copy), ExpectFunction (copy), DeliverSignalsModule (copy), Callback (copy)
	Callback2(function()
		-- upvalues: p1 (copy), p2 (copy), ActFunction (upval), ExpectFunction (upval)
		local ByText = p1.getByText(p2)
		local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
		
		if ScrollingFrame == nil then return end
		local Frame = ByText
		while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
			Frame = Frame.Parent
		end
		local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
		local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
		
		if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
			ActFunction(function()
				-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
				ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
			end)
			error(`scrolling to {p2}`)
		end
		local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
		ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
	end)
	DeliverSignalsModule()
	Callback(p1.getByText(p2))
end

local function activeBar(p3)
	local v2 = nil
	local ZIndex = -1
	
	for _, value in p3.getAllByTestId("AppTopBar") do
		local Parent = value:FindFirstAncestor("Header").Parent
		
		if ZIndex < Parent.ZIndex then
			v2 = value
			ZIndex = Parent.ZIndex
		end
	end
	return v2
end

local function isOnContentPane(p4, DemoListViewByTestId): boolean
	local ContentPaneByTestId = p4.getByTestId("ContentPane")
	local Parent = DemoListViewByTestId
	while Parent ~= nil do
		for _, tag in Parent:GetTags() do
			if string.find(tag, "^data%-testid=HeaderKey%-") then
				return Parent.Position == ContentPaneByTestId.Position and Parent.Size == ContentPaneByTestId.Size
			end
		end
		Parent = Parent.Parent
	end
	return false
end

local function inHeaderBar(p5, p6): boolean
	-- upvalues: activeBar (copy)
	local ActiveBarResult = activeBar(p5)
	
	for _, value in p5.queryAllByText(p6) do
		if value:IsDescendantOf(ActiveBarResult) then
			return true
		end
	end
	return false
end

DescribeFunction("AppFrameworkDemo", function()
	-- upvalues: BeforeAllFunction (copy), CreateTestRobloxAppHostModule (copy), SetRuntimeHostFunction (copy), AwaitFontsPreloadedModule (copy), CreateTestDisplayStoreModule (copy), BeforeEachFunction (copy), v1 (copy), List (copy), List1 (copy), Callback1 (ref), AfterEachFunction (copy), createHost (copy), ReactTestingLibraryModule (copy), ItFunction (copy), render (copy), ExpectFunction (copy), isOnContentPane (copy), inHeaderBar (copy), list (copy), DescribeFunction (copy), Callback2 (copy), ActFunction (copy), DeliverSignalsModule (copy), Callback (copy)
	BeforeAllFunction(function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), SetRuntimeHostFunction (upval), AwaitFontsPreloadedModule (upval), CreateTestDisplayStoreModule (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ fixtures = {} })
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		AwaitFontsPreloadedModule(CreateTestDisplayStoreModule(), TestRobloxAppHostModule)
		SetRuntimeHostFunction(nil)
	end)
	BeforeEachFunction(function()
		-- upvalues: v1 (upval), List (upval), List1 (upval), Callback1 (upval), CreateTestRobloxAppHostModule (upval), CreateTestDisplayStoreModule (upval)
		v1.coreGui.setSelection(nil)
		table.clear(List)
		table.clear(List1)
		
		Callback1 = function(p7)
			-- upvalues: CreateTestRobloxAppHostModule (upval), CreateTestDisplayStoreModule (upval), List1 (upval), List (upval)
			local TestRobloxAppHostModule = CreateTestRobloxAppHostModule(p7)
			local TestDisplayStoreModule = CreateTestDisplayStoreModule()
			table.insert(List1, TestDisplayStoreModule)
			
			function TestRobloxAppHostModule.getDisplayStore()
				-- upvalues: TestDisplayStoreModule (copy)
				return TestDisplayStoreModule
			end
			
			table.insert(List, TestRobloxAppHostModule)
			
			return TestRobloxAppHostModule
		end
	end)
	AfterEachFunction(function()
		-- upvalues: Callback1 (upval), createHost (upval), ReactTestingLibraryModule (upval)
		Callback1 = createHost
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("starts on the demo page in the content pane under the top bar title, with no preview chrome", function()
		-- upvalues: render (upval), ExpectFunction (upval), isOnContentPane (upval), inHeaderBar (upval)
		local RenderResult = render()
		ExpectFunction((isOnContentPane(RenderResult, RenderResult.getByTestId("DemoListView")))).toBe(true)
		ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(true)
		ExpectFunction(RenderResult.getByText("Root Discovery (MockRootDiscovery)")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Page Discovery (MockPageDiscovery)")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("Previews (DemoList)")).toBeNil()
		ExpectFunction(RenderResult.getByText("Fixtures")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Reload")).toBeDefined()
	end)
	ItFunction("shows one section per group, in order, with its heading, description and routes", function()
		-- upvalues: render (upval), list (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult = render()
		local LayoutOrder = -1
		
		for _, value in list do
			local ByTestId = RenderResult.getByTestId(`DemoListGroup-{value.id}`)
			ExpectFunction(LayoutOrder < ByTestId.LayoutOrder).toBe(true)
			LayoutOrder = ByTestId.LayoutOrder
			local WithinResult = ReactTestingLibraryModule.within(ByTestId)
			ExpectFunction(WithinResult.getByText(value.title)).toBeDefined()
			ExpectFunction(WithinResult.getByText(value.description)).toBeDefined()
			
			for _, entry in value.entries do
				ExpectFunction(WithinResult.getByText(entry.label)).toBeDefined()
			end
		end
		ExpectFunction(ReactTestingLibraryModule.within(RenderResult.getByTestId("DemoListGroup-data")).getByText("Reload")).toBeDefined()
		ExpectFunction(ReactTestingLibraryModule.within(RenderResult.getByTestId("DemoListGroup-screens")).getByTestId("DemoListBadgePreview")).toBeDefined()
	end)
	ItFunction("marks pages with open items as not to the specification, per row, and template-wide items once", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render()
		ExpectFunction(RenderResult.getByText("Not to the specification: O3")).toBeDefined()
		ExpectFunction(#RenderResult.queryAllByText("Not to the specification: O3")).toBe(1)
		ExpectFunction(RenderResult.getByText("Not to the specification: LPLAT-138, R4")).toBeDefined()
		ExpectFunction(RenderResult.getByText("All pages (generated page template)")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Affixed: Conditional (MockAffixedConditional)").Parent:FindFirstChild("NotToSpec")).toBeNil()
		ExpectFunction(RenderResult.getByText("Bottom Sheet (MockBottomSheet)").Parent.Parent:FindFirstChild("NotToSpec", true)).toBeDefined()
	end)
	DescribeFunction("a page is pushed and Back returns to the demo page", function()
		-- upvalues: Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval), ItFunction (upval), render (upval), v1 (upval)
		local function _(p7)
			-- upvalues: Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval)
			local v3 = "Page Discovery (MockPageDiscovery)"
			Callback2(function()
				-- upvalues: p7 (copy), v3 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = p7.getByText(v3)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v3}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(p7.getByText("Page Discovery (MockPageDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), inHeaderBar (upval), p7 (copy)
				ExpectFunction((inHeaderBar(p7, "Page Discovery"))).toBe(true)
				ExpectFunction((inHeaderBar(p7, "Previews"))).toBe(false)
			end)
		end
		
		local _ = function(p8)
			-- upvalues: Callback2 (upval), ExpectFunction (upval), inHeaderBar (upval)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), p8 (copy), inHeaderBar (upval)
				ExpectFunction(p8.getByTestId("DemoListView")).toBeDefined()
				ExpectFunction((inHeaderBar(p8, "Previews"))).toBe(true)
			end)
		end
		
		ItFunction("by the top bar button", function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval)
			local RenderResult = render()
			local v4 = "Page Discovery (MockPageDiscovery)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v4 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v4)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v4}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("Page Discovery (MockPageDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), inHeaderBar (upval), RenderResult (copy)
				ExpectFunction((inHeaderBar(RenderResult, "Page Discovery"))).toBe(true)
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(false)
			end)
			Callback2(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval)
				ExpectFunction(RenderResult.getByTestId("--foundation-header-bar--actions--back").Parent.AbsoluteSize.X).toBeGreaterThan(0)
			end)
			Callback(RenderResult.getByTestId("--foundation-header-bar--actions--back"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy), inHeaderBar (upval)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(true)
			end)
		end)
		ItFunction("by gamepad B", function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval), v1 (upval)
			local RenderResult = render()
			local v5 = "Page Discovery (MockPageDiscovery)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v5 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v5)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v5}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("Page Discovery (MockPageDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), inHeaderBar (upval), RenderResult (copy)
				ExpectFunction((inHeaderBar(RenderResult, "Page Discovery"))).toBe(true)
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(false)
			end)
			local ButtonB = Enum.KeyCode.ButtonB
			v1.coreGui.setSelection(RenderResult.getByTestId("ContentPane"))
			ActFunction(function()
				-- upvalues: v1 (upval), ButtonB (copy)
				v1.coreGui.press(ButtonB)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy), inHeaderBar (upval)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(true)
			end)
		end)
		ItFunction("by Escape", function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval), v1 (upval)
			local RenderResult = render()
			local v6 = "Page Discovery (MockPageDiscovery)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v6 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v6)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v6}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("Page Discovery (MockPageDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), inHeaderBar (upval), RenderResult (copy)
				ExpectFunction((inHeaderBar(RenderResult, "Page Discovery"))).toBe(true)
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(false)
			end)
			local Escape = Enum.KeyCode.Escape
			v1.coreGui.setSelection(RenderResult.getByTestId("ContentPane"))
			ActFunction(function()
				-- upvalues: v1 (upval), Escape (copy)
				v1.coreGui.press(Escape)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy), inHeaderBar (upval)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
				ExpectFunction((inHeaderBar(RenderResult, "Previews"))).toBe(true)
			end)
		end)
	end)
	
	for _, value in { Enum.KeyCode.ButtonB, Enum.KeyCode.Escape } do
		ItFunction(`returns from the bare page (nothing selectable) by {value.Name} with nothing selected`, function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), v1 (upval), value (copy)
			local RenderResult = render()
			local v6 = "No focus target (bare) (MockNoFocusTargetBare)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v6 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v6)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v6}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("No focus target (bare) (MockNoFocusTargetBare)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("MockNoFocusTargetBareView")).toBeDefined()
			end)
			v1.coreGui.setSelection(nil)
			ActFunction(function()
				-- upvalues: v1 (upval), value (upval)
				v1.coreGui.press(value)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
				ExpectFunction(RenderResult.queryByTestId("MockNoFocusTargetBareView")).toBeNil()
			end)
		end)
	end
	DescribeFunction("a global Screen is switched to and the demo page returns", function()
		-- upvalues: Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), isOnContentPane (upval), inHeaderBar (upval), ItFunction (upval), render (upval), v1 (upval)
		local function _(p8)
			-- upvalues: Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), isOnContentPane (upval), inHeaderBar (upval)
			local v6 = "Root Discovery (MockRootDiscovery)"
			Callback2(function()
				-- upvalues: p8 (copy), v6 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = p8.getByText(v6)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v6}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(p8.getByText("Root Discovery (MockRootDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), isOnContentPane (upval), p8 (copy), inHeaderBar (upval)
				ExpectFunction((isOnContentPane(p8, p8.getByText("Hello from a recorded fixture")))).toBe(true)
				ExpectFunction((inHeaderBar(p8, "Root Discovery"))).toBe(true)
				ExpectFunction(p8.getByTestId("AppNavigationRail--item-MockRootDiscovery--caption").Text).toBe("Discovery")
			end)
		end
		
		ItFunction("by goBack", function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), isOnContentPane (upval), inHeaderBar (upval), v1 (upval)
			local RenderResult = render()
			local v7 = "Root Discovery (MockRootDiscovery)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v7 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v7)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v7}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("Root Discovery (MockRootDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), isOnContentPane (upval), RenderResult (copy), inHeaderBar (upval)
				ExpectFunction((isOnContentPane(RenderResult, RenderResult.getByText("Hello from a recorded fixture")))).toBe(true)
				ExpectFunction((inHeaderBar(RenderResult, "Root Discovery"))).toBe(true)
				ExpectFunction(RenderResult.getByTestId("AppNavigationRail--item-MockRootDiscovery--caption").Text).toBe("Discovery")
			end)
			local ButtonB = Enum.KeyCode.ButtonB
			v1.coreGui.setSelection(RenderResult.getByTestId("ContentPane"))
			ActFunction(function()
				-- upvalues: v1 (upval), ButtonB (copy)
				v1.coreGui.press(ButtonB)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
			end)
		end)
		ItFunction("by the demo page's nav tab", function()
			-- upvalues: render (upval), Callback2 (upval), ActFunction (upval), ExpectFunction (upval), DeliverSignalsModule (upval), Callback (upval), isOnContentPane (upval), inHeaderBar (upval)
			local RenderResult = render()
			local v8 = "Root Discovery (MockRootDiscovery)"
			Callback2(function()
				-- upvalues: RenderResult (copy), v8 (copy), ActFunction (upval), ExpectFunction (upval)
				local ByText = RenderResult.getByText(v8)
				local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
				
				if ScrollingFrame == nil then return end
				local Frame = ByText
				while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
					Frame = Frame.Parent
				end
				local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
				local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
				
				if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
					ActFunction(function()
						-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
						ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
					end)
					error(`scrolling to {v8}`)
				end
				local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
				ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
			end)
			DeliverSignalsModule()
			Callback(RenderResult.getByText("Root Discovery (MockRootDiscovery)"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), isOnContentPane (upval), RenderResult (copy), inHeaderBar (upval)
				ExpectFunction((isOnContentPane(RenderResult, RenderResult.getByText("Hello from a recorded fixture")))).toBe(true)
				ExpectFunction((inHeaderBar(RenderResult, "Root Discovery"))).toBe(true)
				ExpectFunction(RenderResult.getByTestId("AppNavigationRail--item-MockRootDiscovery--caption").Text).toBe("Discovery")
			end)
			Callback(RenderResult.getByTestId("AppNavigationRail--item-DemoList--row"))
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
			end)
		end)
	end)
	ItFunction("draws a page's custom header action and its press calls the ViewModel's binding", function()
		-- upvalues: render (upval), List (upval), ActFunction (upval), List1 (upval), Callback2 (upval), ExpectFunction (upval), Callback (upval)
		local RenderResult = render()
		local Navigation = List[1].navigation
		ActFunction(function()
			-- upvalues: List1 (upval)
			List1[1].setViewportSize(Vector2.new(1000, 700))
		end)
		ActFunction(function()
			-- upvalues: Navigation (copy)
			Navigation.navigate("MockPageDetail")
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("MockPageDetailView")).toBeDefined()
		end)
		Callback(RenderResult.getByTestId("--foundation-header-bar--actions--createChat"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByText("Header createChat presses: 1")).toBeDefined()
		end)
	end)
	ItFunction("keeps the host when a preview is selected, and rebuilds host and app on Reload and Fixtures", function()
		-- upvalues: render (upval), ExpectFunction (upval), List (upval), Callback2 (upval), ActFunction (upval), DeliverSignalsModule (upval), Callback (upval), inHeaderBar (upval)
		local RenderResult = render()
		ExpectFunction(#List).toBe(1)
		local v8 = "Page Discovery (MockPageDiscovery)"
		Callback2(function()
			-- upvalues: RenderResult (copy), v8 (copy), ActFunction (upval), ExpectFunction (upval)
			local ByText = RenderResult.getByText(v8)
			local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
			
			if ScrollingFrame == nil then return end
			local Frame = ByText
			while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
				Frame = Frame.Parent
			end
			local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
			local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
			
			if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
				ActFunction(function()
					-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
					ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
				end)
				error(`scrolling to {v8}`)
			end
			local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
			ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
		end)
		DeliverSignalsModule()
		Callback(RenderResult.getByText("Page Discovery (MockPageDiscovery)"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), inHeaderBar (upval), RenderResult (copy)
			ExpectFunction((inHeaderBar(RenderResult, "Page Discovery"))).toBe(true)
		end)
		ExpectFunction(#List).toBe(1)
		Callback2(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			ExpectFunction(RenderResult.getByTestId("--foundation-header-bar--actions--back").Parent.AbsoluteSize.X).toBeGreaterThan(0)
		end)
		Callback(RenderResult.getByTestId("--foundation-header-bar--actions--back"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
		end)
		local v9 = "Reload"
		Callback2(function()
			-- upvalues: RenderResult (copy), v9 (copy), ActFunction (upval), ExpectFunction (upval)
			local ByText = RenderResult.getByText(v9)
			local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
			
			if ScrollingFrame == nil then return end
			local Frame = ByText
			while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
				Frame = Frame.Parent
			end
			local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
			local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
			
			if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
				ActFunction(function()
					-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
					ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
				end)
				error(`scrolling to {v9}`)
			end
			local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
			ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
		end)
		DeliverSignalsModule()
		Callback(RenderResult.getByText("Reload"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), List (upval), RenderResult (copy)
			ExpectFunction(#List).toBe(2)
			ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
		end)
		local v10 = "Fixtures"
		Callback2(function()
			-- upvalues: RenderResult (copy), v10 (copy), ActFunction (upval), ExpectFunction (upval)
			local ByText = RenderResult.getByText(v10)
			local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
			
			if ScrollingFrame == nil then return end
			local Frame = ByText
			while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
				Frame = Frame.Parent
			end
			local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
			local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
			
			if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
				ActFunction(function()
					-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
					ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
				end)
				error(`scrolling to {v10}`)
			end
			local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
			ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
		end)
		DeliverSignalsModule()
		Callback(RenderResult.getByText("Fixtures"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), List (upval), RenderResult (copy)
			ExpectFunction(#List).toBe(3)
			ExpectFunction(RenderResult.getByTestId("DemoListView")).toBeDefined()
		end)
		local v11 = "Root Discovery (MockRootDiscovery)"
		Callback2(function()
			-- upvalues: RenderResult (copy), v11 (copy), ActFunction (upval), ExpectFunction (upval)
			local ByText = RenderResult.getByText(v11)
			local ScrollingFrame = ByText:FindFirstAncestorWhichIsA("ScrollingFrame")
			
			if ScrollingFrame == nil then return end
			local Frame = ByText
			while Frame.AbsoluteSize.Y == 0 and Frame.Parent ~= ScrollingFrame do
				Frame = Frame.Parent
			end
			local Y: number = ScrollingFrame.AbsoluteWindowSize.Y
			local ClampedValue = math.clamp(ScrollingFrame.CanvasPosition.Y + Frame.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y - Y / 2, 0, (math.max(0, ScrollingFrame.AbsoluteCanvasSize.Y - Y)))
			
			if math.abs(ScrollingFrame.CanvasPosition.Y - ClampedValue) >= 1 then
				ActFunction(function()
					-- upvalues: ScrollingFrame (copy), ClampedValue (copy)
					ScrollingFrame.CanvasPosition = Vector2.new(0, ClampedValue)
				end)
				error(`scrolling to {v11}`)
			end
			local YDelta = ByText.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
			ExpectFunction(YDelta >= 0 and YDelta + ByText.AbsoluteSize.Y <= Y).toBe(true)
		end)
		DeliverSignalsModule()
		Callback(RenderResult.getByText("Root Discovery (MockRootDiscovery)"))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), inHeaderBar (upval), RenderResult (copy)
			ExpectFunction((inHeaderBar(RenderResult, "Root Discovery"))).toBe(true)
		end)
		ExpectFunction(RenderResult.queryByText("Hello from a recorded fixture")).toBeNil()
	end)
end)