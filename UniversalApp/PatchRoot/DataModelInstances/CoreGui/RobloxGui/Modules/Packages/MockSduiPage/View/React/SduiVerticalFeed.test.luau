local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.IntervalPerformanceTracker.createScrollIntervalPerformanceTracker, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local Callback3 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local Callback2 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function installHost(p1, p2)
	-- upvalues: AllOnHostFlagsModuleResult (copy), Callback (copy), InstallTestEnvironmentModule (copy), Parent (copy)
	local Copy = table.clone(p2 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	local CallbackResult = Callback(p1, Copy)
	InstallTestEnvironmentModule()
	require(Parent.AppSdui.View.React.registerAppSdui)()
	
	return CallbackResult
end

local Callback1: (() -> ())? = nil
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback1 (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback1 ~= nil then
		Callback1()
		Callback1 = nil
	end
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function badge(Text)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "Badge",
		props = { text = Text },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local t = {}

local function feed(Props)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "VerticalFeed",
		props = Props,
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
end

local function render(Props, p1)
	-- upvalues: InstallFunction (copy), installHost (copy), Callback1 (ref), Jest (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback2 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), PageOfModule (copy), TypedReactModule (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), SduiNodeModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), PageFrameModule (copy), t (copy)
	InstallFunction()
	local InstallHostResult = installHost({ viewport = Vector2.new(800, 600) }, p1)
	local HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function(DeltaTime)
		-- upvalues: InstallHostResult (copy)
		InstallHostResult.advance(DeltaTime)
	end)
	
	Callback1 = function()
		-- upvalues: HeartbeatConnection (copy)
		HeartbeatConnection:Disconnect()
	end
	
	local Config = {
		__isClientBinding = true,
		componentType = "VerticalFeed",
		props = Props,
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
	local SduiContext = {
		appPage = "Games",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "Feed",
			layout = { content = "scroll", composition = "none" }
		}),
		adapter = JsonAdapterModule
	})
	local CallbackResult = Callback2({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy)
			return (CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					return {}
				end
			}))
		end
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				fieldReaders = TestFieldReadersModule,
				entry = CallbackResult.entry,
				resource = Page,
				body = function()
					-- upvalues: PageOfModule (upval), CallbackResult (copy), TypedReactModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), Config (copy), SduiContext (copy), SduiNodeModule (upval)
					local PageOfModuleResult = PageOfModule(CallbackResult.viewModel)
					local Registrations = PageOfModuleResult.registrations
					local ScrollStore = PageOfModuleResult.scrollStore
					local UseMemoResult = TypedReactModule.useMemo(function()
						-- upvalues: CreateViewModelParentModule (upval), ScrollStore (copy), Registrations (copy), ChildNodeFunction (upval), SignalsModule (upval), Config (upval), SduiContext (upval)
						local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
							page = { scrollStore = ScrollStore, registrations = Registrations }
						})
						local Node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
							debugName = "VerticalFeed",
							config = Config,
							sduiContext = SduiContext
						})))(false)
						assert(Node ~= nil, "the VerticalFeed node")
						
						return { node = Node, dispose = ViewModelParentModule2 }
					end, {})
					TypedReactModule.useEffect(function()
						-- upvalues: UseMemoResult (copy)
						return UseMemoResult.dispose
					end, {})
					
					return TypedReactModule.createElement(SduiNodeModule, { node = UseMemoResult.node })
				end,
				viewModel = CallbackResult.viewModel
			})
		})
	}))
	t.retapTarget = CallbackResult.retapTarget()
	
	return RenderResult
end

DescribeFunction("VerticalFeed", function()
	-- upvalues: ItFunction (copy), render (copy), badge (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), Jest (copy), t (copy), feed (copy), FnResult (copy), Callback3 (copy), WaitForLayoutModule (copy)
	ItFunction("SHOULD render its feed items in order in the page's scroller", function()
		-- upvalues: render (upval), badge (upval), ExpectFunction (upval)
		local RenderResult = render({ feedItems = { badge("First"), (badge("Second")) } })
		local FirstByText = RenderResult.getByText("First")
		local SecondByText = RenderResult.getByText("Second")
		ExpectFunction(FirstByText:FindFirstAncestorWhichIsA("ScrollingFrame")).toBe(SecondByText:FindFirstAncestorWhichIsA("ScrollingFrame"))
		ExpectFunction(FirstByText:FindFirstAncestorWhichIsA("ScrollingFrame")).never.toBeNil()
		ExpectFunction(FirstByText.AbsolutePosition.Y < SecondByText.AbsolutePosition.Y).toBe(true)
	end)
	ItFunction("SHOULD pin its sticky items with the page frame, outside the scroller", function()
		-- upvalues: render (upval), badge (upval), ExpectFunction (upval)
		local RenderResult = render({
			feedItems = { (badge("Body")) },
			stickyItems = { (badge("Pinned")) }
		})
		ExpectFunction(RenderResult.getByText("Pinned"):FindFirstAncestorWhichIsA("ScrollingFrame")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("PageStickyBackground")).toBeDefined()
	end)
	ItFunction("SHOULD mount the pull-to-refresh row and run onRefresh on a tab re-tap only with onRefresh", function()
		-- upvalues: render (upval), badge (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Jest (upval), t (upval)
		ExpectFunction(render({ feedItems = { (badge("Body")) } }).queryByTestId("PullToRefresh")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		local FnResult = Jest.fn()
		ExpectFunction(render({ feedItems = { (badge("Body")) }, onRefresh = FnResult }).queryByTestId("PullToRefresh")).toBeDefined()
		ReactTestingLibraryModule.act(function()
			-- upvalues: t (upval)
			t.retapTarget.refresh({ cause = "tab-retap" })
		end)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD register only the root feed's sticky items and refresh handler", function()
		-- upvalues: Jest (upval), render (upval), feed (upval), badge (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), t (upval)
		local FnResult = Jest.fn()
		local FnResult1 = Jest.fn()
		local RenderResult = render({
			feedItems = {
				(feed({
					feedItems = { (badge("InnerBody")) },
					stickyItems = { (badge("InnerPinned")) },
					onRefresh = FnResult1
				}))
			},
			stickyItems = { (badge("OuterPinned")) },
			onRefresh = FnResult
		})
		ExpectFunction(RenderResult.getByText("InnerBody")).toBeDefined()
		ExpectFunction(RenderResult.getByText("OuterPinned")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("InnerPinned")).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: t (upval)
			t.retapTarget.refresh({ cause = "tab-retap" })
		end)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD start back to top, scroll telemetry, the end threshold and the scroll fill with the page's scroller", function()
		-- upvalues: FnResult (upval), Jest (upval), badge (upval), render (upval), ExpectFunction (upval), Callback3 (upval), ReactTestingLibraryModule (upval)
		local config = {
			onScrollTick = function() end,
			cleanup = function() end
		}
		FnResult.mockImplementation(function()
			-- upvalues: config (copy)
			return config
		end)
		local FnResult1 = Jest.fn()
		local FeedItems = {}
		
		for i = 1, 8 do
			table.insert(FeedItems, (badge(`Short{i}`)))
		end
		local RenderResult = render({
			scrollPerformanceIntervalName = "Test_Scroll",
			progressiveFillOnScroll = true,
			feedItems = FeedItems,
			onScrollToEnd = FnResult1
		})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe("Test_Scroll")
		ExpectFunction((typeof(FnResult.mock.calls[1][2]))).toBe("Instance")
		Callback3(function()
			-- upvalues: ExpectFunction (upval), FnResult1 (copy), RenderResult (copy)
			ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
			ExpectFunction(RenderResult.getByText("Short8")).toBeDefined()
		end)
		ReactTestingLibraryModule.cleanup()
		local FeedItems1 = {}
		
		for i1 = 1, 10 do
			table.insert(FeedItems1, (badge(`Tall{i1}`)))
		end
		local RenderResult1 = render({
			gapBetweenFeedItems = 100,
			enableBackToTop = true,
			feedItems = FeedItems1
		}, {
			localeTables = {
				["en-us"] = { ["Feature.GamePage.Action.BackToTop"] = "Back to top" }
			}
		})
		Callback3(function()
			-- upvalues: ExpectFunction (upval), RenderResult1 (copy)
			ExpectFunction(RenderResult1.getByTestId("BackToTopButton")).toBeDefined()
		end)
	end)
	
	local function _(Props, p1)
		-- upvalues: render (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval)
		local RenderResult = render(Props)
		WaitForLayoutModule(RenderResult.container)
		local Y = RenderResult.getByText(p1).AbsolutePosition.Y
		ReactTestingLibraryModule.cleanup()
		
		return Y
	end
	
	ItFunction("SHOULD start the feed feedTopMargin below the top with no sticky items", function()
		-- upvalues: badge (upval), render (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local RenderResult = render({
			gapBetweenFeedItems = 0,
			feedItems = { (badge("First")) }
		})
		WaitForLayoutModule(RenderResult.container)
		local Y = RenderResult.getByText("First").AbsolutePosition.Y
		ReactTestingLibraryModule.cleanup()
		local RenderResult1 = render({
			gapBetweenFeedItems = 0,
			feedTopMargin = 24,
			feedItems = { (badge("First")) }
		})
		WaitForLayoutModule(RenderResult1.container)
		local Y1 = RenderResult1.getByText("First").AbsolutePosition.Y
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(Y1 - Y).toBe(24)
	end)
	ItFunction("SHOULD put the sticky header's top padding, not feedTopMargin, below the top with sticky items", function()
		-- upvalues: badge (upval), render (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function pinnedTop(List)
			-- upvalues: badge (upval), render (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval)
			local config = {
				feedItems = { (badge("Body")) },
				stickyItems = { (badge("Pinned")) }
			}
			
			for i, value in List do
				config[i] = value
			end
			local RenderResult = render(config)
			WaitForLayoutModule(RenderResult.container)
			local Y = RenderResult.getByText("Pinned").AbsolutePosition.Y
			ReactTestingLibraryModule.cleanup()
			
			return Y
		end
		
		ExpectFunction(pinnedTop({ stickyPaddingTop = 12, feedTopMargin = 24 }) - pinnedTop({ stickyPaddingTop = 0 })).toBe(12)
		local RenderResult = render({
			feedTopMargin = 24,
			feedItems = { (badge("Body")) },
			stickyItems = { (badge("Pinned")) }
		})
		WaitForLayoutModule(RenderResult.container)
		local Y = RenderResult.getByText("Body").AbsolutePosition.Y
		ReactTestingLibraryModule.cleanup()
		local RenderResult1 = render({
			feedItems = { (badge("Body")) },
			stickyItems = { (badge("Pinned")) }
		})
		WaitForLayoutModule(RenderResult1.container)
		local Y1 = RenderResult1.getByText("Body").AbsolutePosition.Y
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(Y).toBe(Y1)
	end)
end)