local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PageFrameMockFunction = require(Parent.Dev.PageRuntimeDev.View.React.pageFrameMock).pageFrameMock
JestGlobalsModule.jest.mock(Parent.PageRuntime.View.React.PageFrame, function()
	-- upvalues: PageFrameMockFunction (copy), JestGlobalsModule (copy), Parent (copy)
	return PageFrameMockFunction(JestGlobalsModule.jest.requireActual(Parent.PageRuntime.View.React.PageFrame))
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateScrollProbeModule = require(Parent.Dev.PageRuntimeDev.View.React.createScrollProbe)
local FormatProfileFunction = require(Parent.Dev.PageRuntimeDev.profileDepths).formatProfile
local ProfileDepthsFunction = require(Parent.Dev.PageRuntimeDev.profileDepths).profileDepths
local HttpService = game:GetService("HttpService")
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback1 = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local DevPagesModule = require(Parent.DevPages.DevPages)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local ListItemsOfModule = require(Parent.PageRuntime.listItemsOf)
local ListMountsOfModule = require(Parent.PageRuntime.listMountsOf)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ResolveSduiCacheEntryModule = require(Parent.SduiBuilder.Response.resolveSduiCacheEntry)
local NodeFunction = require(Parent.SduiRenderer.createSduiNode).node
local Callback = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
end)

local function scaled(ResponseList, p1, p2, p3)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(ResponseList)
	local Value = Data.page_entries[1].input_data.kind.value
	local Input = nil
	local Entry = nil
	
	for _, value in Value.entry_order do
		Entry = Value.entry_map[value]
		
		if Entry ~= nil and Entry.input_data.kind.type == "experience_carousel" and #Entry.input_data.kind.value.universe_items > 0 then
			Input = Entry
			break
		end
	end
	local Entry_map = {}
	local Entry_order = {}
	
	for i = p1, p1 + p2 - 1 do
		local SortName: string = `sort-{i}`
		local Data1 = HttpService:JSONDecode(HttpService:JSONEncode(Input))
		local Value1 = Data1.input_data.kind.value
		Value1.sort_id = SortName
		Value1.title = `Row {i}`
		local UniverseItems = Value1.universe_items
		local Universe_items = {}
		local v1 = 1
		local P3 = p3 or #UniverseItems
		for i1 = v1, P3 do
			Universe_items[i1] = table.clone(UniverseItems[(i1 - 1) % #UniverseItems + 1])
		end
		Value1.universe_items = Universe_items
		Entry_map[SortName] = Data1
		table.insert(Entry_order, SortName)
	end
	Value.entry_map = Entry_map
	Value.entry_order = Entry_order
	
	return HttpService:JSONEncode(Data)
end

local function useDisplay(p4, X)
	-- upvalues: CreateTestDisplayStoreModule (copy)
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(X, 500) })
	
	function p4.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
end

local function render(p4, p5, ReactResult, XOffset)
	-- upvalues: ListMountsOfModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageOfModule (copy), Callback (copy)
	p4.watchMounts((ListMountsOfModule(p5.viewModel)))
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(XOffset, 500) }, { Page = p5.element(ReactResult, {}) })
	}))
	local ScrollStore = PageOfModule(p5.viewModel).scrollStore
	local ScrollingFrame = nil
	Callback(function()
		-- upvalues: ScrollingFrame (ref), ScrollStore (copy), p4 (copy)
		ScrollingFrame = ScrollStore.getScrollingFrame(false)
		assert(ScrollingFrame ~= nil and p4.visited() > 0, "no rows")
	end)
	p4.watchInstances(RenderResult.container)
	
	return RenderResult, ScrollingFrame
end

local function finish(Probe, p4, Frame: Frame, p5, Cleanup)
	-- upvalues: ListItemsOfModule (copy), ProfileDepthsFunction (copy)
	local function rows(): number
		-- upvalues: ListItemsOfModule (upval), p5 (copy)
		return #ListItemsOfModule(p5.viewModel)(false)
	end
	
	return {
		probe = Probe,
		frame = Frame,
		rows = rows,
		profile = function(Depths)
			-- upvalues: ProfileDepthsFunction (upval), Probe (copy), Frame (copy), p4 (copy), rows (copy)
			return ProfileDepthsFunction({
				stepSize = 150,
				measureSteps = 5,
				horizontalSteps = 3,
				probe = Probe,
				frame = Frame,
				root = p4.container,
				depths = Depths,
				rowCount = rows
			})
		end,
		loadMore = function()
			error("loadMore: Charts sessions only")
		end,
		dataUpdatedTimestamp = function()
			error("dataUpdatedTimestamp: Charts sessions only")
		end,
		sduiContext = function()
			error("sduiContext: Charts sessions only")
		end,
		cleanup = Cleanup
	}
end

return {
	openMockListPage = function(p4)
		-- upvalues: CreateScrollProbeModule (copy), ReactTestingLibraryModule (copy), CreateRobloxAppHostModule (copy), Flags (copy), RecordedFixturesModule (copy), DevPagesModule (copy), useDisplay (copy), SetRuntimeHostFunction (copy), Callback1 (copy), render (copy), finish (copy)
		local P14 = p4 or 700
		local ScrollProbeModule = CreateScrollProbeModule(ReactTestingLibraryModule.act)
		ScrollProbeModule.install()
		local RobloxAppHostModule = CreateRobloxAppHostModule({
			flags = Flags,
			fixtures = RecordedFixturesModule(DevPagesModule)
		})
		useDisplay(RobloxAppHostModule, P14)
		SetRuntimeHostFunction(RobloxAppHostModule)
		local LoadResult = DevPagesModule.MockListPage.load()
		local CallbackResult = Callback1(LoadResult)
		local RenderResult, RenderResult2 = render(ScrollProbeModule, CallbackResult, LoadResult.react(), P14)
		
		return (finish(ScrollProbeModule, RenderResult, RenderResult2, CallbackResult, function()
			-- upvalues: ScrollProbeModule (copy), ReactTestingLibraryModule (upval)
			ScrollProbeModule.uninstall()
			ReactTestingLibraryModule.cleanup()
		end))
	end,
	openChartsList = function(p4, p5)
		-- upvalues: CreateScrollProbeModule (copy), ReactTestingLibraryModule (copy), PageFixturesModule (copy), PageFixturesModule1 (copy), scaled (copy), CreateRobloxAppHostModule (copy), Flags (copy), useDisplay (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback1 (copy), render (copy), finish (copy), ResolveSduiCacheEntryModule (copy), ListItemsOfModule (copy), NodeFunction (copy), GetSduiActionHandlerRegistryModule (copy), GetSduiLoggerFunction (copy)
		local ScrollProbeModule = CreateScrollProbeModule(ReactTestingLibraryModule.act)
		ScrollProbeModule.install()
		local Fixtures = PageFixturesModule.Charts.fixtures
		
		local function served(NewRowsResult, p6)
			-- upvalues: PageFixturesModule1 (upval), Fixtures (copy), scaled (upval), p5 (copy)
			return PageFixturesModule1({
				Charts = {
					fixtures = {
						path = Fixtures.path,
						proto = Fixtures.proto,
						load = function()
							-- upvalues: scaled (upval), Fixtures (upval), NewRowsResult (copy), p6 (copy), p5 (upval)
							return {
								response = scaled(Fixtures.load().responseList, NewRowsResult, p6, p5)
							}
						end
					}
				}
			})
		end
		
		local ServedResult = served(1, p4)
		local RobloxAppHostModule = CreateRobloxAppHostModule({ flags = Flags, fixtures = ServedResult })
		useDisplay(RobloxAppHostModule, 700)
		SetRuntimeHostFunction(RobloxAppHostModule)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		InstallAppSduiModule()
		local CallbackResult = Callback1(PageFixturesModule.Charts.load(), {})
		local RenderResult, RenderResult2 = render(ScrollProbeModule, CallbackResult, require(Parent.Charts.ChartsPage).react(), 700)
		local FinishResult = finish(ScrollProbeModule, RenderResult, RenderResult2, CallbackResult, function()
			-- upvalues: ScrollProbeModule (copy), ReactTestingLibraryModule (upval)
			ScrollProbeModule.uninstall()
			ReactTestingLibraryModule.cleanup()
		end)
		
		function FinishResult.dataUpdatedTimestamp()
			-- upvalues: CallbackResult (copy), ResolveSduiCacheEntryModule (upval)
			return ResolveSduiCacheEntryModule(CallbackResult.viewModel.sdui(false).resource.data(false).entries, "ChartsPage", "ChartsPage_charts_feed").dataUpdatedTimestamp
		end
		
		function FinishResult.sduiContext()
			-- upvalues: ListItemsOfModule (upval), CallbackResult (copy), NodeFunction (upval)
			local Node = nil
			for _, value in ListItemsOfModule(CallbackResult.viewModel)(false) do
				Node = value.view.node
				
				if Node ~= nil then
					return NodeFunction(Node).sduiContext(false)
				end
			end
			error("sduiContext: no List row has a node")
		end
		
		function FinishResult.loadMore(p6)
			-- upvalues: FinishResult (copy), ServedResult (copy), Fixtures (copy), served (copy), p4 (copy), GetSduiActionHandlerRegistryModule (upval), ScrollProbeModule (copy), ReactTestingLibraryModule (upval), GetSduiLoggerFunction (upval), RenderResult2 (copy)
			ServedResult[Fixtures.path] = served(FinishResult.rows() + 1, p6 or p4)[Fixtures.path]
			local LoadMoreFromApi = GetSduiActionHandlerRegistryModule().get("LoadMoreFromApi")
			local SnapshotResult = ScrollProbeModule.snapshot()
			ReactTestingLibraryModule.act(function()
				-- upvalues: LoadMoreFromApi (copy), GetSduiLoggerFunction (upval)
				LoadMoreFromApi.handler({
					actionType = "LoadMoreFromApi",
					actionParams = { surfaceKey = "ChartsPage", configKey = "ChartsPage" }
				}, {}, {
					appPage = "Games",
					configKey = "ChartsPage",
					dependencies = { logger = GetSduiLoggerFunction() }
				})
			end)
			ScrollProbeModule.scrollTo(RenderResult2, RenderResult2.CanvasPosition)
			ScrollProbeModule.scrollTo(RenderResult2, RenderResult2.CanvasPosition)
			
			return ScrollProbeModule.since(SnapshotResult)
		end
		
		return FinishResult
	end,
	printProfile = function(p6, p7, Depths)
		-- upvalues: FormatProfileFunction (copy)
		local ProfileResult = p7.profile(Depths)
		print("PROFILE window", p7.frame.AbsoluteWindowSize, "canvas", p7.frame.AbsoluteCanvasSize, "rows", p7.rows())
		
		for _, value in FormatProfileFunction(p6, ProfileResult) do
			print(value)
		end
	end,
	printLoadMore = function(p8, p9, p10, p11)
		p9.profile({ p10 })
		local SourceSnapshotResult = p9.probe.sourceSnapshot()
		local RowsResult = p9.rows()
		local More = p9.loadMore(p11)
		local List = {}
		
		for i in More do
			table.insert(List, i)
		end
		table.sort(List)
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, `{value}={More[value]}`)
		end
		print(`PROFILE {p8} depth={p10} load-more rows={RowsResult}..{p9.rows()} {table.concat(List1, " ")}`)
		
		for _, value1 in p9.probe.topSources(8, SourceSnapshotResult) do
			print(`PROFILE {p8} depth={p10} load-more-src {value1.runs} {value1.source}`)
		end
	end
}