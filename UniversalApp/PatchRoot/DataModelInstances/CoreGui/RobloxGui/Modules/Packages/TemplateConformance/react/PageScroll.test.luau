local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local CompositionTagsModule = require(Parent.AppComposition.CompositionTags)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local CreateSettleWithActModule = require(Parent.Dev.HostDev.createSettleWithAct)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local Callback2 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local Callback3 = CreateSettleWithActModule(ActFunction)
local StepFrameModule = CreateStepFrameModule(ActFunction)
local Callback1 = TestEntriesModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _(X)
	-- upvalues: Callback (copy)
	return (Callback({ viewport = Vector2.new(X, 500) }))
end

local t = {}

local _ = function(p1)
	-- upvalues: PageOfModule (copy), t (copy)
	local PageOfModuleResult = PageOfModule(p1)
	
	if PageOfModuleResult ~= nil then
		t.store = PageOfModuleResult.scrollStore
	end
end

local function Body(p1)
	-- upvalues: PageOfModule (copy), t (copy), TypedReactModule (copy)
	local PageOfModuleResult = PageOfModule(p1.viewModel)
	
	if PageOfModuleResult ~= nil then
		t.store = PageOfModuleResult.scrollStore
	end
	return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 2000) })
end

local _ = function(Key, Label)
	return {
		kind = "note",
		estimatedHeight = 40,
		key = Key,
		label = Label
	}
end

local list = {
	{
		key = "note1",
		kind = "note",
		estimatedHeight = 40,
		label = "First note"
	},
	{
		key = "note2",
		kind = "note",
		estimatedHeight = 40,
		label = "Second note"
	}
}

local _ = function()
	-- upvalues: SignalsModule (copy), list (copy)
	return SignalsModule.createComputed(function()
		-- upvalues: list (upval)
		return list
	end)
end

local Items = {}

local function NoteRow(p1)
	-- upvalues: PageOfModule (copy), t (copy), Items (copy), TypedReactModule (copy)
	local PageOfModuleResult = PageOfModule(p1.viewModel)
	
	if PageOfModuleResult ~= nil then
		t.store = PageOfModuleResult.scrollStore
	end
	Items[p1.item.key] = p1.item
	local Item = p1.item
	
	return TypedReactModule.createElement("TextLabel", {
		Text = Item.label,
		Size = UDim2.new(1, 0, 0, 40),
		[TypedReactModule.Tag] = `data-testid=Note_{Item.key}`
	})
end

local function StickyHeader(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Sticky", Size = UDim2.new(1, 0, 0, 40) })
end

local function render(p1)
	-- upvalues: Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), CreateChromeLayoutStoreModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), StickyHeader (copy)
	local CallbackResult = Callback({ viewport = Vector2.new(p1.width or 700, 500) })
	
	if p1.pending then
		local Pending = p1.pending
		
		function CallbackResult.transport:request(p2)
			-- upvalues: Pending (copy)
			table.insert(Pending, p2)
			
			return function() end
		end
	end
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "Scroll",
			layout = p1.layout,
			data = if p1.pending then {
				request = {
					name = "GetScroll",
					method = "GET",
					base = "apis",
					path = "/scroll/v1"
				}
			} else nil
		}),
		adapter = JsonAdapterModule
	})
	local CallbackResult1 = Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), Page (copy), p1 (copy), TestFieldReadersModule (upval)
			return (CreateEntryViewModelModule({
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					-- upvalues: p1 (upval)
					return p1.viewModel or {}
				end,
				fieldReaders = TestFieldReadersModule
			}))
		end
	}, {
		chromeLayout = p1.chrome or CreateChromeLayoutStoreModule()
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(p1.width or 700, 500),
			[TypedReactModule.Tag] = "data-testid=ConformanceHost"
		}, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				entry = CallbackResult1.entry,
				resource = Page,
				body = Body,
				stickyHeader = StickyHeader,
				row = p1.row,
				viewModel = CallbackResult1.viewModel,
				fieldReaders = TestFieldReadersModule
			})
		})
	}))
	
	return RenderResult, (RenderResult.getByTestId("ConformanceHost"))
end

local Body1 = CompositionTagsModule.ContentRegion.Body

local function hasTag(PageCanvasByTestId, Body)
	return game:GetService("CollectionService"):HasTag(PageCanvasByTestId, Body)
end

local function hasTaggedRegion(Frame, ScrollingFrame, Tag): boolean
	local Parent = Frame.Parent
	while Parent ~= nil and Parent ~= ScrollingFrame do
		if game:GetService("CollectionService"):HasTag(Parent, Tag) then
			return true
		end
		Parent = Parent.Parent
	end
	return false
end

local _ = function(Frame: Frame, Y)
	-- upvalues: ActFunction (copy), DeliverSignalsModule (copy)
	ActFunction(function()
		-- upvalues: Frame (copy), Y (copy)
		Frame.CanvasPosition = Vector2.new(0, Y)
	end)
	DeliverSignalsModule()
end

local _ = function(ScrollFrame)
	return ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y
end

local _ = function(ScrollFrame)
	-- upvalues: WaitForStableCanvasModule (copy), StepFrameModule (copy), ExpectFunction (copy)
	WaitForStableCanvasModule(ScrollFrame, StepFrameModule)
	ExpectFunction(ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y > 0).toBe(true)
end

DescribeFunction("page scroll conformance", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), Items (copy), t (copy), ItFunction (copy), render (copy), ExpectFunction (copy), ActFunction (copy), WaitForStableCanvasModule (copy), StepFrameModule (copy), DeliverSignalsModule (copy), Callback2 (copy), SignalsModule (copy), list (copy), NoteRow (copy), Callback3 (copy), CreateChromeLayoutStoreModule (copy), WaitForLayoutModule (copy), hasTaggedRegion (copy), Body1 (copy), Jest (copy), hasTag (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), Items (upval), t (upval)
		ReactTestingLibraryModule.cleanup()
		table.clear(Items)
		t.store = nil
	end)
	ItFunction("keeps one scroller from Loading through Resolved and publishes live geometry to nested content", function()
		-- upvalues: render (upval), ExpectFunction (upval), ActFunction (upval), t (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), DeliverSignalsModule (upval), Callback2 (upval)
		local Pending = {}
		local RenderResult = render({ pending = Pending })
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		ExpectFunction(PageScrollerByTestId).toBeDefined()
		ActFunction(function()
			-- upvalues: Pending (copy)
			Pending[1]({ ok = true, status = 200, body = "{}", headers = {} })
		end)
		ExpectFunction(RenderResult.getByTestId("PageScroller")).toBe(PageScrollerByTestId)
		local Store = t.store
		ExpectFunction(Store.getScrollingFrame(false)).toBe(PageScrollerByTestId)
		WaitForStableCanvasModule(PageScrollerByTestId, StepFrameModule)
		ExpectFunction(PageScrollerByTestId.AbsoluteCanvasSize.Y - PageScrollerByTestId.AbsoluteWindowSize.Y > 0).toBe(true)
		local Y = 150
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), Y (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, Y)
		end)
		DeliverSignalsModule()
		Callback2(function()
			-- upvalues: ExpectFunction (upval), Store (copy), PageScrollerByTestId (copy)
			ExpectFunction(Store.getCanvasPosition(false)).toBe(150)
			ExpectFunction(Store.getContentHeight(false)).toBe(2000)
			ExpectFunction(Store.getViewportHeight(false)).toBe(PageScrollerByTestId.AbsoluteWindowSize.Y)
		end)
	end)
	ItFunction("mounts the sticky header above the content while the page is still loading", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render({
			pending = {},
			layout = { content = "scroll", composition = "none", sticky = true }
		})
		ExpectFunction(RenderResult.getByTestId("PageScroller")).toBeDefined()
		ExpectFunction(RenderResult.getByText("Sticky")).toBeDefined()
	end)
	ItFunction("hands a List row its item whole and draws the page's own fields from it, in the page's order", function()
		-- upvalues: render (upval), SignalsModule (upval), list (upval), NoteRow (upval), Callback3 (upval), ExpectFunction (upval), Items (upval)
		local RenderResult = render({
			layout = { content = "list", composition = "none" },
			viewModel = {
				listItems = SignalsModule.createComputed(function()
					-- upvalues: list (upval)
					return list
				end)
			},
			row = NoteRow
		})
		Callback3(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			local FirstNoteByText = RenderResult.getByText("First note")
			ExpectFunction(RenderResult.getByText("Second note").AbsolutePosition.Y).toBe(FirstNoteByText.AbsolutePosition.Y + FirstNoteByText.AbsoluteSize.Y)
		end)
		ExpectFunction(Items.note1).toBe(list[1])
		ExpectFunction(Items.note2).toBe(list[2])
	end)
	ItFunction("branches on the declared content mode only: scroll mounts the scroller and body, list its rows", function()
		-- upvalues: SignalsModule (upval), render (upval), list (upval), NoteRow (upval), ExpectFunction (upval), Items (upval), ReactTestingLibraryModule (upval), Callback3 (upval)
		local function _(p1)
			-- upvalues: SignalsModule (upval)
			return SignalsModule.createComputed(function()
				-- upvalues: p1 (copy)
				return p1
			end)
		end
		
		local v1 = "list"
		local RenderResult = render({
			layout = { content = "scroll", composition = "none" },
			viewModel = {
				listItems = SignalsModule.createComputed(function()
					-- upvalues: list (upval)
					return list
				end),
				content = SignalsModule.createComputed(function()
					-- upvalues: v1 (copy)
					return v1
				end)
			},
			row = NoteRow
		})
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		ExpectFunction(PageScrollerByTestId.AutomaticCanvasSize).toBe(Enum.AutomaticSize.Y)
		ExpectFunction(PageScrollerByTestId.CanvasSize).toEqual(UDim2.fromScale(1, 0))
		ExpectFunction(RenderResult.getByText("Body")).toBeDefined()
		ExpectFunction(RenderResult.queryByTestId("PageList")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("Note_note1")).toBeNil()
		local Count = 0
		
		for _ in Items do
			Count += 1
		end
		ExpectFunction(Count).toBe(0)
		ReactTestingLibraryModule.cleanup()
		local v2 = "scroll"
		local RenderResult1 = render({
			layout = { content = "list", composition = "none" },
			viewModel = {
				listItems = SignalsModule.createComputed(function()
					-- upvalues: list (upval)
					return list
				end),
				content = SignalsModule.createComputed(function()
					-- upvalues: v2 (copy)
					return v2
				end)
			},
			row = NoteRow
		})
		ExpectFunction(RenderResult1.queryByTestId("PageScroller")).toBeNil()
		ExpectFunction(RenderResult1.queryByTestId("PageList")).never.toBeNil()
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult1 (copy)
			ExpectFunction(RenderResult1.getByTestId("Note_note1")).toBeDefined()
		end)
		ExpectFunction(RenderResult1.queryByText("Body")).toBeNil()
	end)
	ItFunction("keeps the sticky header, composition, chrome clearance and scroll store in List mode", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), SignalsModule (upval), list (upval), NoteRow (upval), Callback3 (upval), t (upval), ExpectFunction (upval), ActFunction (upval), WaitForLayoutModule (upval), hasTaggedRegion (upval), Body1 (upval), ReactTestingLibraryModule (upval)
		local function geometryOf(Content)
			-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), SignalsModule (upval), list (upval), NoteRow (upval), Callback3 (upval), t (upval), ExpectFunction (upval), ActFunction (upval), WaitForLayoutModule (upval), hasTaggedRegion (upval), Body1 (upval), ReactTestingLibraryModule (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(64)
			local RenderResult, RenderResult2 = render({
				width = 2560,
				layout = { composition = "detail", sticky = true, content = Content },
				viewModel = {
					listItems = SignalsModule.createComputed(function()
						-- upvalues: list (upval)
						return list
					end)
				},
				row = NoteRow,
				chrome = ChromeLayoutStoreModule
			})
			local ByText = nil
			local StickyByText = nil
			local ScrollingFrame = nil
			Callback3(function()
				-- upvalues: ByText (ref), RenderResult (copy), Content (copy), StickyByText (ref), t (upval), ExpectFunction (upval), ScrollingFrame (ref)
				ByText = RenderResult.getByText(if Content == "scroll" then "Body" else "First note")
				StickyByText = RenderResult.getByText("Sticky")
				local Store = t.store
				ExpectFunction(Store).never.toBeNil()
				ScrollingFrame = Store.getScrollingFrame(false)
				ExpectFunction(ScrollingFrame).never.toBeNil()
				ExpectFunction(ByText:IsDescendantOf(ScrollingFrame)).toBe(true)
			end)
			ActFunction(function()
				-- upvalues: WaitForLayoutModule (upval), RenderResult2 (copy)
				WaitForLayoutModule(RenderResult2)
			end)
			ExpectFunction(ByText.AbsoluteSize.X > 0).toBe(true)
			local config = {
				stickyTop = StickyByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y,
				contentTop = ByText.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y,
				contentLeft = ByText.AbsolutePosition.X - RenderResult2.AbsolutePosition.X,
				contentWidth = ByText.AbsoluteSize.X,
				isRegionTagged = hasTaggedRegion(ByText, ScrollingFrame, Body1),
				isScrollerTagged = game:GetService("CollectionService"):HasTag(ScrollingFrame, Body1)
			}
			ReactTestingLibraryModule.cleanup()
			t.store = nil
			
			return config
		end
		
		local Scroll = geometryOf("scroll")
		ExpectFunction(Scroll.contentWidth).toBe(848)
		ExpectFunction(Scroll.stickyTop + 40 <= Scroll.contentTop).toBe(true)
		ExpectFunction(Scroll.isRegionTagged).toBe(true)
		ExpectFunction(Scroll.isScrollerTagged).toBe(false)
		ExpectFunction((geometryOf("list"))).toEqual(Scroll)
	end)
	ItFunction("fires onEndReached once per entry into the end zone, honours the threshold, stops on unmount", function()
		-- upvalues: Jest (upval), render (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), ExpectFunction (upval), ActFunction (upval), DeliverSignalsModule (upval), ReactTestingLibraryModule (upval)
		local FnResult = Jest.fn()
		local PageScrollerByTestId = render({
			layout = {
				content = "scroll",
				composition = "none",
				endReachedThreshold = 100
			},
			viewModel = { onEndReached = FnResult }
		}).getByTestId("PageScroller")
		WaitForStableCanvasModule(PageScrollerByTestId, StepFrameModule)
		ExpectFunction(PageScrollerByTestId.AbsoluteCanvasSize.Y - PageScrollerByTestId.AbsoluteWindowSize.Y > 0).toBe(true)
		local YDelta = PageScrollerByTestId.AbsoluteCanvasSize.Y - PageScrollerByTestId.AbsoluteWindowSize.Y
		local YDeltaDelta = YDelta - 150
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), YDeltaDelta (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, YDeltaDelta)
		end)
		DeliverSignalsModule()
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		local YDeltaDelta1 = YDelta - 90
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), YDeltaDelta1 (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, YDeltaDelta1)
		end)
		DeliverSignalsModule()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), YDelta (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, YDelta)
		end)
		DeliverSignalsModule()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		local Y = 0
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), Y (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, Y)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), YDelta (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, YDelta)
		end)
		DeliverSignalsModule()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		local Y1 = 0
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), Y1 (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, Y1)
		end)
		DeliverSignalsModule()
		ReactTestingLibraryModule.cleanup()
		PageScrollerByTestId.CanvasPosition = Vector2.new(0, YDelta)
		DeliverSignalsModule()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
	end)
	ItFunction("defaults to Discovery, takes Detail on request and opts out with none, as canvas geometry", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), hasTag (upval), Body1 (upval), ReactTestingLibraryModule (upval)
		for _, value in {
			{ composition = "discovery", width = 2048 },
			{ composition = "detail", width = 976 }
		} do
			local RenderResult = render({
				width = 2560,
				layout = { content = "scroll", composition = value.composition }
			})
			local PageCanvasByTestId = RenderResult.getByTestId("PageCanvas")
			local PageCanvasPaddingByTestId = RenderResult.getByTestId("PageCanvas--padding")
			Callback2(function()
				-- upvalues: ExpectFunction (upval), PageCanvasByTestId (copy), value (copy)
				ExpectFunction(PageCanvasByTestId.AbsoluteSize.X).toBe(value.width)
			end)
			ExpectFunction(hasTag(PageCanvasByTestId, Body1)).toBe(true)
			ExpectFunction(hasTag(RenderResult.getByTestId("PageScroller"), Body1)).toBe(false)
			ExpectFunction(PageCanvasPaddingByTestId.PaddingLeft).toEqual(UDim.new(0, 64))
			ExpectFunction(PageCanvasPaddingByTestId.PaddingRight).toEqual(UDim.new(0, 64))
			ExpectFunction(PageCanvasByTestId.AbsolutePosition.X + PageCanvasByTestId.AbsoluteSize.X / 2).toBe(1280)
			ReactTestingLibraryModule.cleanup()
		end
		local RenderResult = render({
			width = 2560,
			layout = { content = "scroll", composition = "none" }
		})
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		ExpectFunction(RenderResult.queryByTestId("PageCanvas--padding")).toBeNil()
		ExpectFunction(hasTag(RenderResult.getByTestId("PageCanvas"), Body1)).toBe(false)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), PageScrollerByTestId (copy)
			ExpectFunction(RenderResult.getByTestId("PageCanvas").AbsoluteSize.X).toBe(PageScrollerByTestId.AbsoluteSize.X)
		end)
	end)
	ItFunction("scrolls padding with the content instead of padding the scroller", function()
		-- upvalues: render (upval), Callback2 (upval), ExpectFunction (upval), ActFunction (upval), DeliverSignalsModule (upval)
		local RenderResult = render({
			layout = {
				content = "scroll",
				composition = "none",
				padding = { top = 24, bottom = 16 }
			}
		})
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		local BodyByText = RenderResult.getByText("Body")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), BodyByText (copy), PageScrollerByTestId (copy)
			ExpectFunction(BodyByText.AbsolutePosition.Y - PageScrollerByTestId.AbsolutePosition.Y).toBe(24)
			ExpectFunction(PageScrollerByTestId.AbsoluteCanvasSize.Y).toBe(2040)
		end)
		local Y = 100
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy), Y (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, Y)
		end)
		DeliverSignalsModule()
		Callback2(function()
			-- upvalues: ExpectFunction (upval), BodyByText (copy), PageScrollerByTestId (copy)
			ExpectFunction(BodyByText.AbsolutePosition.Y - PageScrollerByTestId.AbsolutePosition.Y).toBe(-76)
		end)
	end)
	ItFunction("reserves static chrome above the page and moves the column only with live chrome", function()
		-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), Callback2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ActFunction (upval)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(64)
		local RenderResult, RenderResult2 = render({
			layout = { content = "scroll", composition = "none" },
			chrome = ChromeLayoutStoreModule
		})
		local PageScrollerByTestId = RenderResult.getByTestId("PageScroller")
		Callback2(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (ref), RenderResult2 (ref)
			ExpectFunction(PageScrollerByTestId.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(64)
			ExpectFunction(PageScrollerByTestId.AbsoluteSize.Y).toBe(436)
		end)
		ReactTestingLibraryModule.cleanup()
		local ChromeLayoutStoreModule1 = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule1.setHeight(64)
		ChromeLayoutStoreModule1.setScrollAwayHeight(nil)
		ChromeLayoutStoreModule1.setLiveHeight(64)
		local RenderResult1, RenderResult2 = render({
			layout = { content = "scroll", composition = "none" },
			chrome = ChromeLayoutStoreModule1
		})
		PageScrollerByTestId = RenderResult1.getByTestId("PageScroller")
		ActFunction(function()
			-- upvalues: ChromeLayoutStoreModule1 (copy)
			ChromeLayoutStoreModule1.setLiveHeight(0)
		end)
		Callback2(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (ref), RenderResult2 (ref)
			ExpectFunction(PageScrollerByTestId.AbsolutePosition.Y - RenderResult2.AbsolutePosition.Y).toBe(0)
			ExpectFunction(PageScrollerByTestId.AbsoluteSize.Y).toBe(500)
		end)
	end)
	ItFunction("mounts the pull-to-refresh row only when the definition sets pullToRefresh", function()
		-- upvalues: render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		ExpectFunction(render({
			layout = {
				content = "scroll",
				composition = "none",
				pullToRefresh = true
			}
		}).queryByTestId("PullToRefresh")).toBeDefined()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render({ layout = { content = "scroll", composition = "none" } }).queryByTestId("PullToRefresh")).toBeNil()
	end)
end)