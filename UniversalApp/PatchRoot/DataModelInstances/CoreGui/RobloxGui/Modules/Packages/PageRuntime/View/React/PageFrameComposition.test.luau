local Parent = script:FindFirstAncestor("PageRuntime").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CompositionStyleSheetModule = require(Parent.AppComposition.View.React.CompositionStyleSheet)
local ConfirmDerivedWidthModule = require(Parent.Dev.LayoutCoreDev.confirmDerivedWidth)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)
local UseCollectionItemsPerRowModule = require(Parent.CollectionLayout.View.React.useCollectionItemsPerRow)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local SignalsModule = require(Parent.Signals)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsReactModule = require(Parent.SignalsReact)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)

local function _(Resource, p1, p2, p3)
	-- upvalues: Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy)
	return Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Resource (copy), p1 (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Resource,
				create = function()
					-- upvalues: p1 (upval)
					return p1 or {}
				end
			})
		end
	}, {
		width = if p2 then SignalsModule.createSignal(p2) else nil,
		margin = if p3 then SignalsModule.createSignal(p3) else nil
	})
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback2 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local list = {
	{
		name = "390 wide (Small)",
		tokenScale = 1,
		width = 390,
		composition = "discovery",
		left = 20,
		bodyWidth = 350,
		viewport = Vector2.new(390, 844)
	},
	{
		name = "1024 wide (Medium)",
		tokenScale = 1,
		width = 1024,
		composition = "discovery",
		left = 32,
		bodyWidth = 960,
		viewport = Vector2.new(1024, 768)
	},
	{
		name = "1920 wide (XLarge)",
		tokenScale = 1,
		width = 1920,
		composition = "discovery",
		left = 64,
		bodyWidth = 1792,
		viewport = Vector2.new(1920, 1080)
	},
	{
		name = "1920 wide at token scale 1.5 (Large in design space)",
		tokenScale = 1.5,
		width = 1280,
		composition = "discovery",
		left = 0,
		bodyWidth = 0,
		marginAtScale = true,
		viewport = Vector2.new(1920, 1080)
	},
	{
		name = "1280 design-space pixels wide at token scale 1.0667",
		tokenScale = 1.0667,
		width = 1280,
		composition = "discovery",
		left = 0,
		bodyWidth = 0,
		marginAtScale = true,
		viewport = Vector2.new(1365.376, 768)
	},
	{
		name = "2560 wide at the Discovery max width",
		tokenScale = 1,
		width = 2560,
		composition = "discovery",
		left = 320,
		bodyWidth = 1920,
		viewport = Vector2.new(2560, 1440)
	},
	{
		name = "1920 wide Detail",
		tokenScale = 1,
		width = 1920,
		composition = "detail",
		left = 536,
		bodyWidth = 848,
		viewport = Vector2.new(1920, 1080)
	},
	{
		name = "1920 wide without composition",
		tokenScale = 1,
		width = 1920,
		composition = "none",
		left = 0,
		bodyWidth = 1920,
		viewport = Vector2.new(1920, 1080)
	}
}

local function Body(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 100) })
end

local function StickyHeader(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = "Sticky", Size = UDim2.new(1, 0, 0, 40) })
end

DescribeFunction("PageFrame composition", function()
	-- upvalues: list (copy), ItFunction (copy), TokenScaleAtPreferenceModule (copy), Callback2 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), CompositionStyleSheetModule (copy), PageFrameModule (copy), Body (copy), StickyHeader (copy), GetCompositionLayoutModule (copy), Callback (copy), ExpectFunction (copy)
	for _, value in { true, false } do
		for _, value1 in list do
			ItFunction(`lays out the body and sticky header on {value1.name}{if value then "" else " (sheet unmounted)"}`, function()
				-- upvalues: TokenScaleAtPreferenceModule (upval), value1 (copy), Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), value (copy), CompositionStyleSheetModule (upval), PageFrameModule (upval), Body (upval), StickyHeader (upval), GetCompositionLayoutModule (upval), Callback (upval), ExpectFunction (upval)
				local _, CallbackResult2 = Callback2({
					viewport = value1.viewport / value1.tokenScale * TokenScaleAtPreferenceModule(value1.tokenScale)
				})
				CallbackResult2.setTokenScale(value1.tokenScale)
				local Page = CreatePageFunction({
					definition = table.freeze({
						name = "Composition",
						layout = {
							content = "scroll",
							sticky = true,
							composition = value1.composition
						}
					}),
					adapter = JsonAdapterModule
				})
				local v1 = nil
				local CallbackResult = Callback1({
					createEntryViewModel = function(Entry, ShellContext)
						-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
						return CreateEntryViewModelModule({
							fieldReaders = TestFieldReadersModule,
							entry = Entry,
							shellContext = ShellContext,
							resource = Page,
							create = function()
								-- upvalues: v1 (upval)
								return v1 or {}
							end
						})
					end
				}, { width = nil, margin = nil })
				local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
					Page = TypedReactModule.createElement("Frame", {
						Size = UDim2.fromOffset(value1.width, 600),
						[TypedReactModule.Tag] = "data-testid=TestHost"
					}, {
						CompositionStyleSheet = if value then TypedReactModule.createElement(CompositionStyleSheetModule) else nil,
						Frame = TypedReactModule.createElement(PageFrameModule, {
							fieldReaders = TestFieldReadersModule,
							entry = CallbackResult.entry,
							resource = Page,
							body = Body,
							stickyHeader = StickyHeader,
							viewModel = CallbackResult.viewModel
						})
					})
				}))
				local TestHostByTestId = RenderResult.getByTestId("TestHost")
				local BodyByText = RenderResult.getByText("Body")
				local StickyByText = RenderResult.getByText("Sticky")
				local Left = value1.left
				local BodyWidth = value1.bodyWidth
				
				if value1.marginAtScale then
					Left = GetCompositionLayoutModule().getLayout(false).margin
					BodyWidth = value1.width - Left * 2
				end
				Callback(function()
					-- upvalues: ExpectFunction (upval), BodyByText (copy), TestHostByTestId (copy), Left (ref), BodyWidth (ref)
					ExpectFunction(BodyByText.AbsolutePosition.X - TestHostByTestId.AbsolutePosition.X).toBe(Left)
					ExpectFunction(BodyByText.AbsoluteSize.X).toBe(BodyWidth)
				end)
				
				if value1.composition == "none" then
					ExpectFunction(RenderResult.queryByTestId("PageCanvas--padding")).toBeNil()
				else
					ExpectFunction(RenderResult.getByTestId("PageCanvas--padding")).toBeDefined()
				end
				ExpectFunction(StickyByText.AbsolutePosition.X - TestHostByTestId.AbsolutePosition.X).toBe(Left)
				ExpectFunction(StickyByText.AbsoluteSize.X).toBe(BodyWidth)
			end)
		end
	end
end)
DescribeFunction("PageFrame canvas margin", function()
	-- upvalues: Callback2 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), PageOfModule (copy), ItFunction (copy), GetCompositionLayoutModule (copy), ExpectFunction (copy), Callback (copy)
	local function renderMargin(Composition, p1, p2)
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), Body (upval), PageOfModule (upval)
		Callback2({ viewport = Vector2.new(1200, 800) })
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "Margin",
				layout = { content = "scroll", composition = Composition }
			}),
			adapter = JsonAdapterModule
		})
		local v1 = nil
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						-- upvalues: v1 (upval)
						return v1 or {}
					end
				})
			end
		}, {
			width = if p1 then SignalsModule.createSignal(p1) else nil,
			margin = if p2 then SignalsModule.createSignal(p2) else nil
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = TypedReactModule.createElement("Frame", {
				Size = UDim2.fromOffset(1200, 600),
				[TypedReactModule.Tag] = "data-testid=TestHost"
			}, {
				Frame = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = CallbackResult.entry,
					resource = Page,
					body = Body,
					viewModel = CallbackResult.viewModel
				})
			})
		}))
		local PageOfModuleResult = PageOfModule(CallbackResult.viewModel)
		assert(PageOfModuleResult, "the shell gives the entry its page handle")
		
		return RenderResult.getByTestId("TestHost"), RenderResult.getByText("Body"), PageOfModuleResult
	end
	
	for _, Composition in { "discovery", "none" } do
		ItFunction(`keeps the composition's margin for a {Composition} page whose entry has no width or margin`, function()
			-- upvalues: renderMargin (copy), Composition (copy), GetCompositionLayoutModule (upval), ExpectFunction (upval), Callback (upval)
			local RenderMarginResult, RenderMarginResult2, RenderMarginResult3 = renderMargin(Composition, 0, nil)
			local Margin = if Composition == "none" then 0 else GetCompositionLayoutModule().getLayout(false).margin
			ExpectFunction(RenderMarginResult3.canvasMargin(false)).toBe(Margin)
			Callback(function()
				-- upvalues: ExpectFunction (upval), RenderMarginResult2 (copy), RenderMarginResult (copy), Margin (copy)
				ExpectFunction(RenderMarginResult2.AbsolutePosition.X - RenderMarginResult.AbsolutePosition.X).toBe(Margin)
			end)
		end)
		
		for _, value in { 0, 800 } do
			ItFunction(`pads a {Composition} page by the shell's margin at width {value}`, function()
				-- upvalues: renderMargin (copy), Composition (copy), value (copy), ExpectFunction (upval), GetCompositionLayoutModule (upval), Callback (upval)
				local RenderMarginResult, RenderMarginResult2, RenderMarginResult3 = renderMargin(Composition, value, 24)
				ExpectFunction(RenderMarginResult3.canvasMargin(false)).toBe(24)
				ExpectFunction(GetCompositionLayoutModule().getLayout(false).margin).never.toBe(24)
				ExpectFunction(RenderMarginResult3.canvasPadding(false)).toBe(if value == 0 then 0 else 48)
				ExpectFunction(RenderMarginResult3.contentWidth(false)).toBe(if value == 0 then 0 else value - 48)
				Callback(function()
					-- upvalues: ExpectFunction (upval), RenderMarginResult2 (copy), RenderMarginResult (copy)
					ExpectFunction(RenderMarginResult2.AbsolutePosition.X - RenderMarginResult.AbsolutePosition.X).toBe(24)
				end)
			end)
		end
	end
end)
DescribeFunction("PageFrame scroller cost", function()
	-- upvalues: ItFunction (copy), Callback2 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Parent (copy), TypedReactModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), ExpectFunction (copy)
	ItFunction("SHOULD render the scroller no more at mount than lua-apps' PageWholeContent (2)", function()
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Parent (upval), TypedReactModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), Body (upval), ExpectFunction (upval)
		Callback2({ viewport = Vector2.new(1920, 1080) })
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "Scroller",
				layout = { content = "scroll", composition = "none" }
			}),
			adapter = JsonAdapterModule
		})
		local PageScrollerModule = require(Parent.PageRuntime.View.React.PageScroller)
		local CreateElementFunction = TypedReactModule.createElement
		local Count = 0
		local v1 = nil
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						-- upvalues: v1 (upval)
						return v1 or {}
					end
				})
			end
		}, { margin = nil, width = SignalsModule.createSignal(500) })
		
		function TypedReactModule.createElement(PageScrollerModule1, ...)
			-- upvalues: PageScrollerModule (copy), Count (ref), CreateElementFunction (copy)
			if PageScrollerModule1 == PageScrollerModule then
				Count += 1
			end
			return CreateElementFunction(PageScrollerModule1, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), CallbackResult (copy), Page (copy), Body (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Page = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 600) }, {
					Frame = TypedReactModule.createElement(PageFrameModule, {
						fieldReaders = TestFieldReadersModule,
						entry = CallbackResult.entry,
						resource = Page,
						body = Body,
						viewModel = CallbackResult.viewModel
					})
				})
			}))
		end)
		TypedReactModule.createElement = CreateElementFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(2)
	end)
	ItFunction("SHOULD NOT render the frame again when the shell's margin changes: the margin is bound to the one padding", function()
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Parent (upval), SignalsModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), Body (upval), ExpectFunction (upval)
		Callback2({ viewport = Vector2.new(1920, 1080) })
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "MarginRenders",
				layout = { content = "scroll", composition = "discovery" }
			}),
			adapter = JsonAdapterModule
		})
		local PageScrollerModule = require(Parent.PageRuntime.View.React.PageScroller)
		local Signal, Signal2 = SignalsModule.createSignal(24)
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						return {}
					end
				})
			end
		}, { width = SignalsModule.createSignal(800), margin = Signal })
		local CreateElementFunction = TypedReactModule.createElement
		local Count = 0
		
		function TypedReactModule.createElement(FoundationProvider, ...)
			-- upvalues: PageScrollerModule (copy), Count (ref), CreateElementFunction (copy)
			if FoundationProvider == PageScrollerModule then
				Count += 1
			end
			return CreateElementFunction(FoundationProvider, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), CallbackResult (copy), Page (copy), Body (upval), Count (ref), Signal2 (copy), ExpectFunction (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Page = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 600) }, {
					Frame = TypedReactModule.createElement(PageFrameModule, {
						fieldReaders = TestFieldReadersModule,
						entry = CallbackResult.entry,
						resource = Page,
						body = Body,
						viewModel = CallbackResult.viewModel
					})
				})
			}))
			local Count1 = Count
			ReactTestingLibraryModule.act(function()
				-- upvalues: Signal2 (upval)
				Signal2(32)
			end)
			task.wait()
			ExpectFunction(Count).toBe(Count1)
		end)
		TypedReactModule.createElement = CreateElementFunction
		
		if not Success then
			error(Result, 0)
		end
	end)
end)
DescribeFunction("PageFrame collection layout", function()
	-- upvalues: ItFunction (copy), Callback2 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), UseCollectionItemsPerRowModule (copy), PageOfModule (copy), TypedReactModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), ResolveItemsPerRowModule (copy), ExpectFunction (copy), Callback (copy), ConfirmDerivedWidthModule (copy)
	ItFunction("gives the canvas's collections items per row for the canvas width, not the viewport", function()
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), UseCollectionItemsPerRowModule (upval), PageOfModule (upval), TypedReactModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), ResolveItemsPerRowModule (upval), ExpectFunction (upval), Callback (upval)
		Callback2({ viewport = Vector2.new(1920, 1080) })
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "Collections",
				layout = { content = "scroll", composition = "none" }
			}),
			adapter = JsonAdapterModule
		})
		
		local function ItemsPerRow(p1)
			-- upvalues: UseCollectionItemsPerRowModule (upval), PageOfModule (upval), TypedReactModule (upval)
			return TypedReactModule.createElement("TextLabel", {
				Text = tostring((UseCollectionItemsPerRowModule("Small", PageOfModule(p1.viewModel).layoutStore))),
				Size = UDim2.new(1, 0, 0, 20)
			})
		end
		
		local v1 = nil
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						-- upvalues: v1 (upval)
						return v1 or {}
					end
				})
			end
		}, { margin = nil, width = SignalsModule.createSignal(500) })
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 600) }, {
				Frame = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = CallbackResult.entry,
					resource = Page,
					body = ItemsPerRow,
					viewModel = CallbackResult.viewModel
				})
			})
		}))
		local LuaAppsLive = ResolveItemsPerRowModule("LuaAppsLive", 500, "Small")
		ExpectFunction(LuaAppsLive < ResolveItemsPerRowModule("LuaAppsLive", 1920, "Small")).toBe(true)
		Callback(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), LuaAppsLive (copy)
			ExpectFunction(RenderResult.getByText((tostring(LuaAppsLive)))).toBeDefined()
		end)
	end)
	ItFunction("draws its canvas at the width the entry's layout store derived, wide (capped at the composition) and narrow", function()
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), PageOfModule (upval), TypedReactModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), SignalsModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), Callback (upval), ExpectFunction (upval), ConfirmDerivedWidthModule (upval)
		for _, value in {
			{ entry = 500, drawn = 500 },
			{ entry = 2560, drawn = 2048 }
		} do
			Callback2({ viewport = Vector2.new(2560, 1440) })
			local Page = CreatePageFunction({
				definition = table.freeze({
					name = "CanvasWidth",
					layout = { content = "scroll", composition = "discovery" }
				}),
				adapter = JsonAdapterModule
			})
			local ContainerWidths = {}
			
			local function Capture(p1)
				-- upvalues: PageOfModule (upval), ContainerWidths (copy), TypedReactModule (upval)
				ContainerWidths[1] = PageOfModule(p1.viewModel).layoutStore.getContainerWidth(false)
				
				return TypedReactModule.createElement("TextLabel", { Text = "Body", Size = UDim2.new(1, 0, 0, 20) })
			end
			
			local Entry = value.entry
			local v1 = nil
			local CallbackResult = Callback1({
				createEntryViewModel = function(Entry, ShellContext)
					-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
					return CreateEntryViewModelModule({
						fieldReaders = TestFieldReadersModule,
						entry = Entry,
						shellContext = ShellContext,
						resource = Page,
						create = function()
							-- upvalues: v1 (upval)
							return v1 or {}
						end
					})
				end
			}, {
				margin = nil,
				width = if Entry then SignalsModule.createSignal(Entry) else nil
			})
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Page = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(value.entry, 600) }, {
					Frame = TypedReactModule.createElement(PageFrameModule, {
						fieldReaders = TestFieldReadersModule,
						entry = CallbackResult.entry,
						resource = Page,
						body = Capture,
						viewModel = CallbackResult.viewModel
					})
				})
			}))
			Callback(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), value (copy), ConfirmDerivedWidthModule (upval), ContainerWidths (copy)
				local PageCanvasByTestId = RenderResult.getByTestId("PageCanvas")
				ExpectFunction(PageCanvasByTestId.AbsoluteSize.X).toBe(value.drawn)
				ConfirmDerivedWidthModule("PageScroller's canvas", PageCanvasByTestId.AbsoluteSize.X, ContainerWidths[1])
			end)
			ReactTestingLibraryModule.cleanup()
		end
	end)
end)
DescribeFunction("PageFrame load-more spinner cost", function()
	-- upvalues: ItFunction (copy), Callback2 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), SignalsReactModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold one subscription to the page's spinner signal", function()
		-- upvalues: Callback2 (upval), CreatePageFunction (upval), JsonAdapterModule (upval), SignalsReactModule (upval), Callback1 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), SignalsModule (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), PageFrameModule (upval), Body (upval), ExpectFunction (upval)
		Callback2({ viewport = Vector2.new(1920, 1080) })
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "Spinner",
				layout = { content = "scroll", composition = "none" }
			}),
			adapter = JsonAdapterModule
		})
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		local Count = 0
		local v1 = nil
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), v1 (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						-- upvalues: v1 (upval)
						return v1 or {}
					end
				})
			end
		}, { margin = nil, width = SignalsModule.createSignal(500) })
		
		function SignalsReactModule.useSignalState(IsLoadingMore, ...)
			-- upvalues: TypedReactModule (upval), Page (copy), Count (ref), UseSignalStateFunction (copy)
			local UseRefResult = TypedReactModule.useRef(false)
			
			if IsLoadingMore == Page.isLoadingMore and not UseRefResult.current then
				UseRefResult.current = true
				Count += 1
			end
			return UseSignalStateFunction(IsLoadingMore, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), PageFrameModule (upval), TestFieldReadersModule (upval), CallbackResult (copy), Page (copy), Body (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Page = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(500, 600) }, {
					Frame = TypedReactModule.createElement(PageFrameModule, {
						fieldReaders = TestFieldReadersModule,
						entry = CallbackResult.entry,
						resource = Page,
						body = Body,
						viewModel = CallbackResult.viewModel
					})
				})
			}))
		end)
		SignalsReactModule.useSignalState = UseSignalStateFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(Count).toBe(1)
	end)
end)