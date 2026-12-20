local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback2 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local Callback = TestEntriesModule(AfterEachFunction)

local function entryFor(Resource, ViewModel, ChromeLayout, Presentation)
	-- upvalues: Callback (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy)
	return Callback({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Resource (copy), ViewModel (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Resource,
				create = function()
					-- upvalues: ViewModel (upval)
					return ViewModel or {}
				end
			})
		end
	}, { chromeLayout = ChromeLayout, presentation = Presentation })
end

local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local StepFrameModule = CreateStepFrameModule(ActFunction)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value.destroy()
	end
	table.clear(List)
end)
local t = {}

local function Body(p1)
	-- upvalues: t (copy), PageOfModule (copy), TypedReactModule (copy)
	t.store = PageOfModule(p1.viewModel).scrollStore
	
	return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 2000) })
end

local function StickyHeader(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Sticky", Size = UDim2.new(1, 0, 0, 40) })
end

local function render(p1)
	-- upvalues: InstallFunction (copy), CreatePageFunction (copy), JsonAdapterModule (copy), t (copy), entryFor (copy), TypedReactModule (copy), PageFrameModule (copy), TestFieldReadersModule (copy), Body (copy), StickyHeader (copy), FoundationModule (copy), ReactTestingLibraryModule (copy)
	InstallFunction(if p1 then p1.engine else nil)
	local P8 = p1 or {}
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "Frame",
			layout = P8.layout,
			data = if P8.fetches then {
				request = {
					name = "Frame",
					method = "GET",
					base = "apis",
					path = "/frame/v1",
					encoding = "json"
				}
			} else nil
		}),
		adapter = JsonAdapterModule
	})
	t.resource = Page
	local EntryForResult = entryFor(Page, P8.viewModel, P8.chrome, P8.presentation)
	t.entry = EntryForResult.entry
	
	local function treeFor(Entry)
		-- upvalues: TypedReactModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), Page (copy), Body (upval), StickyHeader (upval), EntryForResult (copy), P8 (copy), FoundationModule (upval)
		return TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Host = TypedReactModule.createElement("Frame", {
				Size = UDim2.fromOffset(P8.hostWidth or 700, 500),
				[TypedReactModule.Tag] = "data-testid=TestHost"
			}, {
				Page = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					resource = Page,
					body = Body,
					stickyHeader = StickyHeader,
					viewModel = EntryForResult.viewModel
				})
			})
		})
	end
	
	local RenderResult = ReactTestingLibraryModule.render(treeFor(EntryForResult.entry))
	
	function t.rerenderWith(p2)
		-- upvalues: RenderResult (copy), treeFor (copy)
		RenderResult.rerender(treeFor(p2))
	end
	
	return RenderResult, RenderResult.getByTestId("TestHost"), (RenderResult.getByTestId("PageScroller"))
end

local function _(Frame, Frame1)
	return Frame.AbsolutePosition.Y - Frame1.AbsolutePosition.Y
end

local _ = function(List)
	local config = { content = "scroll", composition = "none", sticky = true }
	
	if List then
		for i, value in List do
			config[i] = value
		end
	end
	return config
end

local _ = function(p1, p2)
	-- upvalues: CreateChromeLayoutStoreModule (copy)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	ChromeLayoutStoreModule.setHeight(p1 or 56)
	ChromeLayoutStoreModule.setScrollAwayHeight(p2)
	ChromeLayoutStoreModule.setLiveHeight(p2 or (p1 or 56))
	
	return ChromeLayoutStoreModule
end

local _ = function(Frame: Frame, Frame1): string
	local AbsolutePositionDelta = Frame.AbsolutePosition - Frame1.AbsolutePosition
	
	return `{AbsolutePositionDelta.X},{AbsolutePositionDelta.Y},{Frame.AbsoluteSize.X},{Frame.AbsoluteSize.Y}`
end

local function rectsOf(p1, Frame: Frame)
	local PageScrollerByTestId = p1.getByTestId("PageScroller")
	local AbsolutePositionDelta = PageScrollerByTestId.AbsolutePosition - Frame.AbsolutePosition
	local Text: string = `{AbsolutePositionDelta.X},{AbsolutePositionDelta.Y},{PageScrollerByTestId.AbsoluteSize.X},{PageScrollerByTestId.AbsoluteSize.Y}`
	local PageCanvasByTestId = p1.getByTestId("PageCanvas")
	local AbsolutePositionDelta1 = PageCanvasByTestId.AbsolutePosition - Frame.AbsolutePosition
	local Text1: string = `{AbsolutePositionDelta1.X},{AbsolutePositionDelta1.Y},{PageCanvasByTestId.AbsoluteSize.X},{PageCanvasByTestId.AbsoluteSize.Y}`
	local StickyByText = p1.getByText("Sticky")
	local AbsolutePositionDelta2 = StickyByText.AbsolutePosition - Frame.AbsolutePosition
	local Text2: string = `{AbsolutePositionDelta2.X},{AbsolutePositionDelta2.Y},{StickyByText.AbsoluteSize.X},{StickyByText.AbsoluteSize.Y}`
	local BodyByText = p1.getByText("Body")
	local AbsolutePositionDelta3 = BodyByText.AbsolutePosition - Frame.AbsolutePosition
	
	return {
		scroller = Text,
		canvas = Text1,
		sticky = Text2,
		body = `{AbsolutePositionDelta3.X},{AbsolutePositionDelta3.Y},{BodyByText.AbsoluteSize.X},{BodyByText.AbsoluteSize.Y}`
	}
end

DescribeFunction("PageFrame Scroll page first frame", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), render (copy), ActFunction (copy), ExpectFunction (copy), rectsOf (copy), Callback2 (copy), t (copy)
	for _, HostWidth in { 1200, 400 } do
		ItFunction(`draws the sticky header and content arriving in the scroller at their settled rects on its first frame at {HostWidth} px`, function()
			-- upvalues: Callback1 (upval), render (upval), HostWidth (copy), ActFunction (upval), ExpectFunction (upval), rectsOf (upval), Callback2 (upval)
			local List = {}
			
			Callback1().transport.request = function(_, p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
				
				return function() end
			end
			
			local RenderResult, RenderResult2 = render({
				fetches = true,
				layout = { content = "scroll", composition = "none", sticky = true },
				hostWidth = HostWidth
			})
			local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
			ActFunction(function()
				-- upvalues: List (copy)
				List[1]({ ok = true, status = 200, body = "{}", headers = {} })
			end)
			ExpectFunction(RenderResult.getByTestId("PageScroller")).toBe(PageScrollerByTestId)
			ExpectFunction(RenderResult.getByText("Body")).toBeDefined()
			local RectsOfResult = rectsOf(RenderResult, RenderResult2)
			
			for _ = 1, 5 do
				ActFunction(function() end)
				ExpectFunction((rectsOf(RenderResult, RenderResult2))).toEqual(RectsOfResult)
			end
			Callback2(function()
				-- upvalues: ExpectFunction (upval), rectsOf (upval), RenderResult (copy), RenderResult2 (copy), RectsOfResult (copy)
				ExpectFunction((rectsOf(RenderResult, RenderResult2))).toEqual(RectsOfResult)
			end)
		end)
	end
	ItFunction("never unmounts the scroller while a Resolved page refreshes", function()
		-- upvalues: Callback1 (upval), render (upval), ActFunction (upval), rectsOf (upval), t (upval), ExpectFunction (upval)
		local List = {}
		
		Callback1().transport.request = function(_, p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
		
		local RenderResult, RenderResult2 = render({
			fetches = true,
			layout = { content = "scroll", composition = "none", sticky = true }
		})
		ActFunction(function()
			-- upvalues: List (copy)
			List[1]({ ok = true, status = 200, body = "{}", headers = {} })
		end)
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		local RectsOfResult = rectsOf(RenderResult, RenderResult2)
		local Flag = false
		PageScrollerByTestId.AncestryChanged:Connect(function(_, NewParent)
			-- upvalues: Flag (ref)
			if NewParent == nil then
				Flag = true
			end
		end)
		local Resource = t.resource
		ActFunction(function()
			-- upvalues: Resource (copy)
			Resource.refresh({ cause = "pull" })
		end)
		ExpectFunction(#List).toBe(2)
		ExpectFunction(RenderResult.getByTestId("PageScroller")).toBe(PageScrollerByTestId)
		ExpectFunction(RenderResult.queryByText("Body")).never.toBeNil()
		ExpectFunction((rectsOf(RenderResult, RenderResult2))).toEqual(RectsOfResult)
		ActFunction(function()
			-- upvalues: List (copy)
			List[2]({ ok = true, status = 200, body = "{}", headers = {} })
		end)
		ExpectFunction(RenderResult.getByTestId("PageScroller")).toBe(PageScrollerByTestId)
		ExpectFunction(RenderResult.queryByText("Body")).never.toBeNil()
		ExpectFunction(Flag).toBe(false)
		ExpectFunction((rectsOf(RenderResult, RenderResult2))).toEqual(RectsOfResult)
	end)
end)
DescribeFunction("PageFrame scroller", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), render (copy), ExpectFunction (copy), ActFunction (copy), t (copy), Callback2 (copy), InstallFunction (copy)
	ItFunction("exists from the first frame, under the Loading status, and stays the same instance through Resolved", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval), ActFunction (upval), t (upval)
		local List = {}
		
		Callback1().transport.request = function(_, p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
		
		local RenderResult, RenderResult2, RenderResult3 = render({ fetches = true })
		local PageStatusOverlayByTestId = RenderResult.getByTestId("PageStatusOverlay")
		local AbsolutePositionDelta = PageStatusOverlayByTestId.AbsolutePosition - RenderResult2.AbsolutePosition
		local ToBeFunction: (any) -> () = ExpectFunction(`{AbsolutePositionDelta.X},{AbsolutePositionDelta.Y},{PageStatusOverlayByTestId.AbsoluteSize.X},{PageStatusOverlayByTestId.AbsoluteSize.Y}`).toBe
		local AbsolutePositionDelta1 = RenderResult3.AbsolutePosition - RenderResult2.AbsolutePosition
		ToBeFunction(`{AbsolutePositionDelta1.X},{AbsolutePositionDelta1.Y},{RenderResult3.AbsoluteSize.X},{RenderResult3.AbsoluteSize.Y}`)
		ExpectFunction(RenderResult3.ZIndex < PageStatusOverlayByTestId.ZIndex).toBe(true)
		ActFunction(function()
			-- upvalues: List (copy)
			List[1]({ ok = true, status = 200, body = "{}", headers = {} })
		end)
		ExpectFunction(RenderResult.getByText("Body")).toBeDefined()
		ExpectFunction(RenderResult.getByTestId("PageScroller")).toBe(RenderResult3)
		ExpectFunction(t.store.getScrollingFrame(false)).toBe(RenderResult3)
	end)
	ItFunction("keeps a contained Spotlight card's Loading and Error status in its canvas, so the card's measured height holds it", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval), ActFunction (upval)
		local List = {}
		
		Callback1().transport.request = function(_, p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return function() end
		end
		
		local RenderResult = render({ fetches = true, presentation = "spotlightContained" })
		local PageCanvasByTestId = RenderResult.getByTestId("PageCanvas")
		ExpectFunction(RenderResult.queryByTestId("PageStatusOverlay")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("PageBody"):IsDescendantOf(PageCanvasByTestId)).toBe(true)
		ActFunction(function()
			-- upvalues: List (copy)
			List[1]({ ok = false, status = 500, body = "", headers = {} })
		end)
		ExpectFunction(RenderResult.queryByTestId("PageStatusOverlay")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("PageBody"):IsDescendantOf(PageCanvasByTestId)).toBe(true)
	end)
	ItFunction("is a clipped, elastic, vertical scroller whose canvas grows with the content", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval), Callback2 (upval)
		Callback1()
		local _, _, RenderResult3 = render()
		ExpectFunction(RenderResult3.ScrollingDirection).toBe(Enum.ScrollingDirection.Y)
		ExpectFunction(RenderResult3.AutomaticCanvasSize).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(RenderResult3.CanvasSize).toBe(UDim2.fromScale(1, 0))
		ExpectFunction(RenderResult3.ElasticBehavior).toBe(Enum.ElasticBehavior.Always)
		ExpectFunction(RenderResult3.ClipsDescendants).toBe(true)
		ExpectFunction(RenderResult3.Selectable).toBe(false)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2000)
		end)
	end)
	ItFunction("drag-scrolls only under cursor input; focus navigation scrolls by selection", function()
		-- upvalues: Callback1 (upval), InstallFunction (upval), render (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local InstallResult = InstallFunction()
		local _, _, RenderResult3 = render({ engine = InstallResult })
		ExpectFunction(RenderResult3.ScrollingEnabled).toBe(true)
		
		for _, value in { "Focus", "None" } do
			ActFunction(function()
				-- upvalues: InstallResult (copy), value (copy)
				InstallResult.setLastInputMode(value)
			end)
			ExpectFunction(RenderResult3.ScrollingEnabled).toBe(false)
		end
	end)
	ItFunction("puts padding spacers inside the canvas, so they scroll with the content", function()
		-- upvalues: Callback1 (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local RenderResult, _, RenderResult3 = render({
			layout = {
				content = "scroll",
				composition = "none",
				padding = { top = 24, bottom = 16 }
			}
		})
		local BodyByText = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), BodyByText (copy), RenderResult3 (copy)
			ExpectFunction(BodyByText.AbsolutePosition.Y - RenderResult3.AbsolutePosition.Y).toBe(24)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2040)
		end)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, 100)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), BodyByText (copy), RenderResult3 (copy)
			ExpectFunction(BodyByText.AbsolutePosition.Y - RenderResult3.AbsolutePosition.Y).toBe(-76)
		end)
	end)
end)
DescribeFunction("PageFrame sticky header", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), render (copy), ExpectFunction (copy), Callback2 (copy), ActFunction (copy), CreateChromeLayoutStoreModule (copy)
	ItFunction("mounts only when the page definition sets layout.sticky", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval)
		Callback1()
		ExpectFunction(render().queryByText("Sticky")).toBeNil()
	end)
	ItFunction("pins above the scroller, under its top spacer", function()
		-- upvalues: Callback1 (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local t = {}
		local config = { padding = { stickyTop = 24 } }
		local Layout = { content = "scroll", composition = "none", sticky = true }
		
		if config then
			for i, value in config do
				Layout[i] = value
			end
		end
		t.layout = Layout
		local RenderResult, RenderResult2, RenderResult3 = render(t)
		local StickyByText = RenderResult.getByText("Sticky")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), StickyByText (copy), RenderResult2 (copy), RenderResult3 (copy)
			ExpectFunction(StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(24)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(64)
		end)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, 200)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(200)
		end)
		ExpectFunction(StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(24)
	end)
	ItFunction("extends its background over the strip the chrome vacates", function()
		-- upvalues: Callback1 (upval), render (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), Callback2 (upval)
		Callback1()
		local config = {
			layout = { content = "scroll", composition = "none", sticky = true }
		}
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(nil)
		ChromeLayoutStoreModule.setLiveHeight(56)
		config.chrome = ChromeLayoutStoreModule
		local PageStickyBackgroundByTestId = render(config).getByTestId("PageStickyBackground")
		ExpectFunction(PageStickyBackgroundByTestId.AnchorPoint).toBe(Vector2.new(0, 1))
		Callback2(function()
			-- upvalues: ExpectFunction (upval), PageStickyBackgroundByTestId (copy)
			ExpectFunction(PageStickyBackgroundByTestId.AbsoluteSize.Y).toBe(96)
		end)
	end)
	ItFunction("takes its height from its content in the layout pass that mounts it, so the scroller does not jump", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval)
		Callback1()
		local Parent = render({
			layout = { content = "scroll", composition = "none", sticky = true }
		}).getByTestId("PageStickyBackground").Parent
		ExpectFunction(Parent.Parent.AutomaticSize).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(Parent.AutomaticSize).toBe(Enum.AutomaticSize.Y)
	end)
end)
DescribeFunction("PageFrame chrome clearance", function()
	-- upvalues: ItFunction (copy), Callback1 (copy), CreateChromeLayoutStoreModule (copy), render (copy), ActFunction (copy), Callback2 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), StepFrameModule (copy), Jest (copy), SignalsReactModule (copy), TypedReactModule (copy)
	ItFunction("reserves the static chrome above the whole page and fills a resized host", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), ActFunction (upval), Callback2 (upval), ExpectFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		local RenderResult, RenderResult2, RenderResult3 = render({
			layout = { content = "scroll", composition = "none", sticky = true },
			chrome = ChromeLayoutStoreModule
		})
		local StickyByText = RenderResult.getByText("Sticky")
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.Size = UDim2.fromOffset(400, 800)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteSize).toBe(Vector2.new(400, 704))
		end)
		ExpectFunction(StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(56)
		ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(96)
	end)
	
	for _, Top in { 0, 24 } do
		ItFunction(`moves the column with scroll-away chrome; content and scroll range stay put ({Top}px padding)`, function()
			-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), Top (copy), Callback2 (upval), ExpectFunction (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), ActFunction (upval)
			Callback1()
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(56)
			ChromeLayoutStoreModule.setScrollAwayHeight(nil)
			ChromeLayoutStoreModule.setLiveHeight(56)
			local t = {}
			local config = { padding = { top = Top } }
			local Layout = { content = "scroll", composition = "none", sticky = true }
			
			if config then
				for i, value in config do
					Layout[i] = value
				end
			end
			t.layout = Layout
			t.chrome = ChromeLayoutStoreModule
			local RenderResult, RenderResult2, RenderResult3 = render(t)
			local StickyByText = RenderResult.getByText("Sticky")
			local BodyByText = RenderResult.getByText("Body")
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy)
				ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(96)
				ExpectFunction(RenderResult3.AbsoluteWindowSize.Y < RenderResult3.AbsoluteCanvasSize.Y).toBe(true)
			end)
			WaitForStableCanvasModule(RenderResult3, StepFrameModule)
			ActFunction(function()
				-- upvalues: RenderResult3 (copy)
				RenderResult3.CanvasPosition = Vector2.new(0, 200)
			end)
			local Y = nil
			local YDelta = nil
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult3 (copy), Y (ref), BodyByText (copy), YDelta (ref)
				ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(200)
				Y = BodyByText.AbsolutePosition.Y
				YDelta = RenderResult3.AbsoluteCanvasSize.Y - RenderResult3.AbsoluteWindowSize.Y
			end)
			
			for _, value1 in { 28, 0, 56 } do
				ActFunction(function()
					-- upvalues: ChromeLayoutStoreModule (copy), value1 (copy)
					ChromeLayoutStoreModule.setLiveHeight(value1)
				end)
				Callback2(function()
					-- upvalues: ExpectFunction (upval), StickyByText (copy), RenderResult2 (copy), value1 (copy)
					ExpectFunction(StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(value1)
				end)
				ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(value1 + 40)
				ExpectFunction(RenderResult3.AbsoluteSize).toBe(Vector2.new(700, 460 - value1))
				ExpectFunction(BodyByText.AbsolutePosition.Y).toBe(Y)
				ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(200)
				ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y - RenderResult3.AbsoluteWindowSize.Y).toBe(YDelta)
			end
		end)
	end
	ItFunction("follows scroll-away chrome without a sticky header", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), ActFunction (upval), Callback2 (upval), ExpectFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(nil)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local _, RenderResult2, RenderResult3 = render({
			layout = { content = "scroll", composition = "none" },
			chrome = ChromeLayoutStoreModule
		})
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setLiveHeight(0)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy)
			ExpectFunction(RenderResult3.AbsolutePosition).toBe(RenderResult2.AbsolutePosition)
			ExpectFunction(RenderResult3.AbsoluteSize).toBe(RenderResult2.AbsoluteSize)
		end)
	end)
	ItFunction("keeps the part of the clearance that doesn't scroll away; the whole travel moves, with no notch term", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), ActFunction (upval), Callback2 (upval), ExpectFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(72)
		ChromeLayoutStoreModule.setScrollAwayHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local RenderResult, RenderResult2, RenderResult3 = render({
			layout = { content = "scroll", composition = "none", sticky = true },
			chrome = ChromeLayoutStoreModule
		})
		local StickyByText = RenderResult.getByText("Sticky")
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setLiveHeight(0)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), StickyByText (copy), RenderResult2 (copy)
			ExpectFunction(StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(16)
		end)
		ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(56)
		ExpectFunction(RenderResult3.AbsoluteSize.Y).toBe(444)
	end)
	ItFunction("pads the scroll end by the chrome's bottom inset, so the last row scrolls clear of the bar", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), Jest (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(72)
		local FnResult = Jest.fn()
		local RenderResult, RenderResult2, RenderResult3 = render({
			layout = {
				content = "scroll",
				composition = "none",
				padding = { bottom = 16 }
			},
			viewModel = { onEndReached = FnResult },
			chrome = ChromeLayoutStoreModule
		})
		local BodyByText = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteWindowSize.Y).toBe(500)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2088)
		end)
		local YDelta = RenderResult3.AbsoluteCanvasSize.Y - RenderResult3.AbsoluteWindowSize.Y
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), YDelta (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, YDelta)
		end)
		Callback2(function()
			-- upvalues: BodyByText (copy), RenderResult2 (copy), ExpectFunction (upval), FnResult (copy)
			ExpectFunction(BodyByText.AbsolutePosition.Y + BodyByText.AbsoluteSize.Y - RenderResult2.AbsolutePosition.Y).toBe(412)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
	end)
	ItFunction("centres a focus selection in the window above the bar", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setBottomInset(100)
		local RenderResult, _, RenderResult3 = render({
			layout = { content = "scroll", composition = "none" },
			chrome = ChromeLayoutStoreModule
		})
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 20)
		Button.Position = UDim2.fromOffset(0, 1000)
		Button.Selectable = true
		Button.Parent = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2100)
		end)
		ActFunction(function()
			-- upvalues: Button (copy)
			game:GetService("GuiService").SelectedObject = Button
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(810)
		end)
		game:GetService("GuiService").SelectedObject = nil
	end)
	ItFunction("never fires onEndReached from chrome travel alone", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), Jest (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(nil)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local FnResult = Jest.fn()
		local _, _, RenderResult3 = render({
			layout = { content = "scroll", composition = "none", sticky = true },
			viewModel = { onEndReached = FnResult },
			chrome = ChromeLayoutStoreModule
		})
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteWindowSize.Y).toBe(404)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2000)
		end)
		local YDelta = RenderResult3.AbsoluteCanvasSize.Y - RenderResult3.AbsoluteWindowSize.Y
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), YDelta (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, YDelta - 10)
		end)
		
		for _, value in { 28, 0, 56 } do
			ActFunction(function()
				-- upvalues: ChromeLayoutStoreModule (copy), value (copy)
				ChromeLayoutStoreModule.setLiveHeight(value)
			end)
			Callback2(function()
				-- upvalues: ExpectFunction (upval), RenderResult3 (copy), YDelta (copy)
				ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y - RenderResult3.AbsoluteWindowSize.Y).toBe(YDelta)
			end)
		end
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), YDelta (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, YDelta)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), FnResult (copy)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		end)
		
		for _, value1 in { 28, 0, 56 } do
			ActFunction(function()
				-- upvalues: ChromeLayoutStoreModule (copy), value1 (copy)
				ChromeLayoutStoreModule.setLiveHeight(value1)
			end)
		end
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD hold one subscription to the chrome's bottom inset per page, lua-apps' ceiling", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), SignalsReactModule (upval), TypedReactModule (upval), render (upval), ExpectFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		local Count = 0
		
		function SignalsReactModule.useSignalState(GetBottomInset, ...)
			-- upvalues: TypedReactModule (upval), ChromeLayoutStoreModule (copy), Count (ref), UseSignalStateFunction (copy)
			local UseRefResult = TypedReactModule.useRef(false)
			
			if GetBottomInset == ChromeLayoutStoreModule.getBottomInset and not UseRefResult.current then
				UseRefResult.current = true
				Count += 1
			end
			return UseSignalStateFunction(GetBottomInset, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: render (upval), ChromeLayoutStoreModule (copy)
			render({
				layout = { content = "scroll", composition = "none" },
				chrome = ChromeLayoutStoreModule
			})
		end)
		SignalsReactModule.useSignalState = UseSignalStateFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("PageFrame content bleed", function()
	-- upvalues: CreateChromeLayoutStoreModule (copy), ItFunction (copy), Callback1 (copy), render (copy), Callback2 (copy), ExpectFunction (copy), ActFunction (copy), ReactTestingLibraryModule (copy), t (copy), CreateFakeEngineInterfaceModule (copy), List (copy)
	local function bleedChrome(p1)
		-- upvalues: CreateChromeLayoutStoreModule (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setContentBleed({ top = 48, bottom = 0 })
		ChromeLayoutStoreModule.setHeight(104)
		ChromeLayoutStoreModule.setScrollAwayHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(p1)
		
		return ChromeLayoutStoreModule
	end
	
	local Layout = { content = "scroll", composition = "none" }
	ItFunction("draws the scroller's clip from the host's top at rest and with the bar scrolled away", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), Layout (copy), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), ReactTestingLibraryModule (upval), bleedChrome (copy)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local RenderResult, RenderResult2, RenderResult3 = render({ layout = Layout, chrome = ChromeLayoutStoreModule })
		local YDelta = 0
		local YDelta1 = 0
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy), YDelta (ref), RenderResult (copy)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(56)
			YDelta = RenderResult.getByText("Body").AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y
		end)
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			ChromeLayoutStoreModule.setLiveHeight(0)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy), YDelta1 (ref), RenderResult (copy)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(0)
			YDelta1 = RenderResult.getByText("Body").AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y
		end)
		ReactTestingLibraryModule.cleanup()
		local BleedChromeResult = bleedChrome(56)
		local RenderResult1, RenderResult2_1, RenderResult3_1 = render({ layout = Layout, chrome = BleedChromeResult })
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3_1 (copy), RenderResult2_1 (copy), RenderResult1 (copy), YDelta (ref)
			ExpectFunction(RenderResult3_1.AbsolutePosition.Y - RenderResult2_1.AbsolutePosition.Y).toBe(0)
			ExpectFunction(RenderResult1.getByText("Body").AbsolutePosition.Y - RenderResult2_1.AbsolutePosition.Y).toBe(YDelta + 48)
		end)
		ActFunction(function()
			-- upvalues: BleedChromeResult (copy)
			BleedChromeResult.setLiveHeight(0)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3_1 (copy), RenderResult2_1 (copy), RenderResult1 (copy), YDelta1 (ref)
			ExpectFunction(RenderResult3_1.AbsolutePosition.Y - RenderResult2_1.AbsolutePosition.Y).toBe(0)
			ExpectFunction(RenderResult1.getByText("Body").AbsolutePosition.Y - RenderResult2_1.AbsolutePosition.Y).toBe(YDelta1 + 48)
			ExpectFunction(RenderResult3_1.AbsoluteSize.Y).toBe(500)
		end)
	end)
	ItFunction("moves a mounted page's clip when the switch flips after it mounted", function()
		-- upvalues: Callback1 (upval), CreateChromeLayoutStoreModule (upval), render (upval), Layout (copy), Callback2 (upval), ExpectFunction (upval), t (upval), ActFunction (upval)
		Callback1()
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local RenderResult, RenderResult2, RenderResult3 = render({ layout = Layout, chrome = ChromeLayoutStoreModule })
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(56)
		end)
		local Entry = t.entry
		local RerenderWithFunction = t.rerenderWith
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy), Entry (copy), RerenderWithFunction (copy)
			ChromeLayoutStoreModule.setContentBleed({ top = 48, bottom = 0 })
			ChromeLayoutStoreModule.setHeight(104)
			local Copy = table.clone(Entry)
			Copy.contentBleedTop = 48
			RerenderWithFunction(table.freeze(Copy))
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy), RenderResult (copy)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(0)
			ExpectFunction(RenderResult.getByText("Body").AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(104)
		end)
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule (copy), RerenderWithFunction (copy), Entry (copy)
			ChromeLayoutStoreModule.setContentBleed({ top = 0, bottom = 0 })
			ChromeLayoutStoreModule.setHeight(56)
			RerenderWithFunction(Entry)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy), RenderResult2 (copy)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(56)
		end)
	end)
	ItFunction("keeps a sticky page's clip below its sticky header", function()
		-- upvalues: Callback1 (upval), bleedChrome (copy), render (upval), Callback2 (upval), ExpectFunction (upval)
		Callback1()
		local RenderResult, RenderResult2, RenderResult3 = render({
			layout = { content = "scroll", composition = "none", sticky = true },
			chrome = bleedChrome(56)
		})
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), RenderResult2 (copy), RenderResult3 (copy)
			ExpectFunction(RenderResult.getByText("Sticky").AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(104)
			ExpectFunction(RenderResult3.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(144)
		end)
	end)
	ItFunction("keeps a focus selection below the bar and the notch, centred in the clip under them", function()
		-- upvalues: Callback1 (upval), bleedChrome (copy), render (upval), Layout (copy), Callback2 (upval), ExpectFunction (upval), ActFunction (upval)
		Callback1()
		local RenderResult, RenderResult2, RenderResult3 = render({ layout = Layout, chrome = bleedChrome(56) })
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 20)
		Button.Position = UDim2.fromOffset(0, 1000)
		Button.Selectable = true
		Button.Parent = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2104)
		end)
		ActFunction(function()
			-- upvalues: Button (copy)
			game:GetService("GuiService").SelectedObject = Button
		end)
		Callback2(function()
			-- upvalues: Button (copy), RenderResult2 (copy), ExpectFunction (upval)
			ExpectFunction(Button.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y + 10).toBe(302)
		end)
		game:GetService("GuiService").SelectedObject = nil
	end)
	ItFunction("scrolls a gamepad selection that the engine leaves under the notch clear of it", function()
		-- upvalues: Callback1 (upval), CreateFakeEngineInterfaceModule (upval), List (upval), bleedChrome (copy), render (upval), Layout (copy), Callback2 (upval), ExpectFunction (upval), t (upval), ActFunction (upval)
		Callback1()
		local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule({
			autoScrollsSelection = true,
			guiService = game:GetService("GuiService")
		})
		table.insert(List, FakeEngineInterfaceModule)
		local RenderResult, RenderResult2, RenderResult3 = render({ layout = Layout, chrome = bleedChrome(56) })
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 20)
		Button.Position = UDim2.fromOffset(0, 1000)
		Button.Selectable = true
		Button.Parent = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2104)
		end)
		t.store.scrollToSelection.setRevealOnly(true)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, 1094)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Button (copy), RenderResult2 (copy)
			ExpectFunction(Button.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(10)
		end)
		ActFunction(function()
			-- upvalues: FakeEngineInterfaceModule (copy), Button (copy)
			FakeEngineInterfaceModule.setSelection(Button)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Button (copy), RenderResult2 (copy)
			ExpectFunction(Button.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBeGreaterThanOrEqual(104)
		end)
	end)
	ItFunction("reveals a selection scrolled above the clip below the bar, not under it", function()
		-- upvalues: Callback1 (upval), bleedChrome (copy), render (upval), Layout (copy), Callback2 (upval), ExpectFunction (upval), t (upval), ActFunction (upval)
		Callback1()
		local RenderResult, RenderResult2, RenderResult3 = render({ layout = Layout, chrome = bleedChrome(56) })
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(100, 20)
		Button.Position = UDim2.fromOffset(0, 1000)
		Button.Selectable = true
		Button.Parent = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.AbsoluteCanvasSize.Y).toBe(2104)
		end)
		t.store.scrollToSelection.setRevealOnly(true)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, 1134)
		end)
		ActFunction(function()
			-- upvalues: Button (copy)
			game:GetService("GuiService").SelectedObject = Button
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Button (copy), RenderResult2 (copy)
			ExpectFunction(Button.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBeGreaterThanOrEqual(104)
		end)
		game:GetService("GuiService").SelectedObject = nil
	end)
end)