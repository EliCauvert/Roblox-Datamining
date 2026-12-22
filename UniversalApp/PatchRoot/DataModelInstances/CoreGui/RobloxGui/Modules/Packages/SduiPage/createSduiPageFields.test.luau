local Parent = script:FindFirstAncestor("SduiPage").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DefaultVideoElectionPolicyModule = require(Parent.Dev.HostDev.defaultVideoElectionPolicy)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local GetSduiListAdapterModule = require(Parent.SduiPage.List.getSduiListAdapter)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local LazyListRowsMapperModule = require(Parent.SduiPage.List.lazyListRowsMapper)
local ResolvePageLayoutModule = require(Parent.PageRuntime.resolvePageLayout)
local PageFieldReadersModule = require(Parent.PageRuntime.pageFieldReaders)
local GetSduiRouteInfoModule = require(Parent.SduiPage.getSduiRouteInfo)
local ImpressionDataVersionModule = require(Parent.SduiPage.impressionDataVersion)
local SignalsModule = require(Parent.Signals)
local CreateEntryScopeModule = require(Parent.AppShell.createEntryScope)
local GetAppActiveModule = require(Parent.AppLifecycle.getAppActive)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateSduiPageFieldsModule = require(script.Parent.createSduiPageFields)
local v1 = nil
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy), DefaultVideoElectionPolicyModule (copy), GetSduiNodeDefinitionsModule (copy), SduiComponentTypeModule (copy)
	v1 = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule({
		getDependencies = function()
			-- upvalues: GetSduiLoggerFunction (upval)
			return { logger = GetSduiLoggerFunction() }
		end,
		getVideoElectionPolicy = function()
			-- upvalues: DefaultVideoElectionPolicyModule (upval)
			return DefaultVideoElectionPolicyModule()
		end
	})
	GetSduiNodeDefinitionsModule().register(SduiComponentTypeModule.Text, function()
		return {}
	end)
end)
local Frozen = table.freeze({
	name = "SduiFieldsPage",
	route = "Games",
	title = "SDUI Fields Page",
	adapter = "sdui",
	data = {
		request = {
			name = "GetSduiFields",
			method = "POST",
			base = "apis",
			path = "/sdui-fields/v1",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json"
		}
	},
	sduiPage = {
		surfaceKey = "SduiFieldsSurface",
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse"
		}
	}
})

local function withSduiPage(List)
	-- upvalues: Frozen (copy)
	local Copy = table.clone(Frozen.sduiPage)
	
	for i, value in List do
		Copy[i] = value
	end
	local Copy1 = table.clone(Frozen)
	Copy1.sduiPage = Copy
	
	return table.freeze(Copy1)
end

local function textEntry(Roblox_component, Literal)
	return {
		page_entry = {
			roblox_component = Roblox_component,
			identifier = Roblox_component
		},
		template = {
			text = {
				shared = { component_type = "UI_COMPONENT_TYPE_TEXT" },
				props = { text = { literal = Literal } }
			}
		}
	}
end

local function response(List)
	-- upvalues: textEntry (copy)
	local config = { page_entries = {}, templates = {} }
	
	for Roblox_component, value in List do
		local TextEntryResult = textEntry(Roblox_component, value)
		table.insert(config.page_entries, { page_entry = TextEntryResult.page_entry })
		config.templates[Roblox_component] = {
			roblox_component = Roblox_component,
			template = TextEntryResult.template
		}
	end
	return config
end

local v2 = nil

local function createFields(Frozen, IsView, p1, ComponentTypes, p2, FullPage)
	-- upvalues: CreateSduiAdapterModule (copy), SignalsModule (copy), response (copy), GetSduiListAdapterModule (copy), CreateEntryScopeModule (copy), List (copy), CreatePageViewModelModule (copy), v2 (ref), CountNodesModule (copy), CreateSduiPageFieldsModule (copy)
	local SduiAdapterModule = CreateSduiAdapterModule(Frozen)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local function send(p3)
		-- upvalues: SduiAdapterModule (copy), response (upval), Frozen (copy), Signal (copy), ComponentTypes (copy), p2 (copy), FullPage (copy), Signal2 (copy)
		local Copy = table.clone(SduiAdapterModule.apply(SduiAdapterModule.decode(response(p3), Frozen.data.request), Signal(false)))
		
		if ComponentTypes then
			local Copy1 = table.clone(Copy.entries)
			
			for i, value in Copy1 do
				local Copy2 = table.clone(value.config)
				Copy2.props = table.clone(Copy2.props)
				local Items = {}
				
				if type(ComponentTypes) == "table" then
					for _, componentType in ComponentTypes do
						table.insert(Items, { componentType = componentType })
					end
				end
				Copy2.props.items = Items
				Copy1[i] = table.freeze((setmetatable({
					config = table.freeze(Copy2),
					surfacing = { fullPage = { listContent = { itemsProp = "items" } } }
				}, { __index = value })))
			end
			Copy.entries = Copy1
		end
		if p2 then
			local Copy3 = table.clone(Copy.entries)
			
			for i1, value1 in Copy3 do
				local Copy4 = table.clone(value1.config)
				Copy4.props = table.clone(Copy4.props)
				Copy4.props.feedItems = {}
				Copy3[i1] = table.freeze((setmetatable({ config = table.freeze(Copy4) }, { __index = value1 })))
			end
			Copy.entries = Copy3
		end
		if FullPage then
			local Copy5 = table.clone(Copy.entries)
			
			for i2, value2 in Copy5 do
				Copy5[i2] = table.freeze((setmetatable({ surfacing = { fullPage = FullPage } }, { __index = value2 })))
			end
			Copy.entries = Copy5
		end
		Signal2(Copy)
	end
	
	local Resource = { page = Frozen.name, data = Signal }
	
	if p1 ~= nil then
		GetSduiListAdapterModule().set(function()
			-- upvalues: p1 (copy)
			return p1
		end)
	end
	local EntryScopeModule, EntryScopeModule2 = CreateEntryScopeModule()
	table.insert(List, EntryScopeModule2)
	local v3 = nil
	local _, PageViewModelModule2 = CreatePageViewModelModule({
		resource = Resource,
		create = function(p4)
			-- upvalues: v2 (upval), CountNodesModule (upval), v3 (ref), CreateSduiPageFieldsModule (upval), Frozen (copy), Resource (copy), EntryScopeModule (copy), IsView (copy)
			v2 = CountNodesModule(function()
				-- upvalues: v3 (upval), CreateSduiPageFieldsModule (upval), Frozen (upval), Resource (upval), p4 (copy), EntryScopeModule (upval), IsView (upval)
				v3 = CreateSduiPageFieldsModule({
					definition = Frozen,
					resource = function()
						-- upvalues: Resource (upval)
						return Resource
					end,
					routeParameters = p4.routeParameters,
					entry = { key = "entry", name = "Page", scope = EntryScopeModule },
					isView = IsView
				}, p4)
			end)
			
			return v3
		end
	})
	table.insert(List, PageViewModelModule2)
	
	return v3, send
end

DescribeFunction("createSduiPageFields listSidecar", function()
	-- upvalues: ItFunction (copy), createFields (copy), Frozen (copy), ExpectFunction (copy)
	ItFunction("SHOULD be a source, nil, on a page with no list adapter (a View reads it with useSignalState)", function()
		-- upvalues: createFields (upval), Frozen (upval), ExpectFunction (upval)
		local Fields = createFields(Frozen)
		local Count = 0
		ExpectFunction((Fields.listSidecar(function(_)
			-- upvalues: Count (ref)
			Count += 1
			
			return function() end
		end))).toBeNil()
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("createSduiPageFields sduiRoot", function()
	-- upvalues: ItFunction (copy), createFields (copy), Frozen (copy), ExpectFunction (copy), withSduiPage (copy), GetSduiRouteInfoModule (copy), ImpressionDataVersionModule (copy)
	ItFunction("SHOULD be the root config's node once the page data has one, and follow the next response", function()
		-- upvalues: createFields (upval), Frozen (upval), ExpectFunction (upval)
		local Fields, Fields2 = createFields(Frozen)
		ExpectFunction(Fields.sduiRoot(false)).toBeNil()
		Fields2({ Title = "Hello" })
		local SduiRootResult = Fields.sduiRoot(false)
		ExpectFunction(SduiRootResult.props(false).text).toBe("Hello")
		ExpectFunction(SduiRootResult.status(false)).toBe("ready")
		Fields2({ Title = "Updated" })
		ExpectFunction(Fields.sduiRoot(false).props(false).text).toBe("Updated")
	end)
	ItFunction("SHOULD render the contentIdentifier entry", function()
		-- upvalues: createFields (upval), withSduiPage (upval), ExpectFunction (upval)
		local Fields, Fields2 = createFields(withSduiPage({ contentIdentifier = "Second" }))
		Fields2({ First = "First", Second = "Second" })
		ExpectFunction(Fields.sduiRoot(false).props(false).text).toBe("Second")
	end)
	ItFunction("SHOULD hand the root a frozen context from the edge adapter, linked to its owners", function()
		-- upvalues: Frozen (upval), createFields (upval), ExpectFunction (upval), GetSduiRouteInfoModule (upval)
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in { appPage = "Games", routeName = "GamesList" } do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Fields, Fields2 = createFields((table.freeze(Copy1)))
		Fields2({ Title = "Owned" })
		local SduiContextResult = Fields.sduiRoot(false).sduiContext(false)
		ExpectFunction(table.isfrozen(SduiContextResult)).toBe(true)
		ExpectFunction(SduiContextResult.appPage).toBe("Games")
		ExpectFunction(SduiContextResult.routeName).toBe("GamesList")
		local SduiRouteInfoModule = GetSduiRouteInfoModule(SduiContextResult)
		assert(SduiRouteInfoModule, "the edge adapter links the owners")
		ExpectFunction(SduiRouteInfoModule.route.configKey).toBe("Games")
		ExpectFunction(Fields.sdui(false).configKey).toBe("Games")
	end)
	ItFunction("SHOULD give the root the page's feed video playback only when the page declares videoPlayback", function()
		-- upvalues: createFields (upval), withSduiPage (upval), ExpectFunction (upval), Frozen (upval)
		local Fields, Fields2 = createFields(withSduiPage({ videoPlayback = {} }))
		Fields2({ Title = "Owned" })
		local VideoPlaybackContext = Fields.sduiRoot(false).sduiContext(false).videoPlaybackContext
		ExpectFunction(VideoPlaybackContext).never.toBe(nil)
		ExpectFunction(Fields.sduiRoot(false).sduiContext(false).videoPlaybackContext).toBe(VideoPlaybackContext)
		local Fields1, Fields2_1 = createFields(Frozen)
		Fields2_1({ Title = "Owned" })
		ExpectFunction(Fields1.sduiRoot(false).sduiContext(false).videoPlaybackContext).toBe(nil)
	end)
	ItFunction("SHOULD give each rebuilt entry a new data version, read through impressionDataVersion", function()
		-- upvalues: createFields (upval), Frozen (upval), ImpressionDataVersionModule (upval), ExpectFunction (upval)
		local Fields, Fields2 = createFields(Frozen)
		Fields2({ Title = "One" })
		local SduiContextResult = Fields.sduiRoot(false).sduiContext(false)
		local v4 = ImpressionDataVersionModule(function()
			-- upvalues: SduiContextResult (copy)
			return SduiContextResult
		end)(false)
		Fields2({ Title = "Two" })
		local SduiContextResult1 = Fields.sduiRoot(false).sduiContext(false)
		local v5 = ImpressionDataVersionModule(function()
			-- upvalues: SduiContextResult1 (copy)
			return SduiContextResult1
		end)(false)
		ExpectFunction(v4).never.toBeNil()
		ExpectFunction(v5).never.toBeNil()
		ExpectFunction(v5).never.toBe(v4)
		ExpectFunction(SduiContextResult1).never.toBe(SduiContextResult)
	end)
	ItFunction("SHOULD give an SDUI context with no route entry behind it no data version", function()
		-- upvalues: ExpectFunction (upval), ImpressionDataVersionModule (upval)
		ExpectFunction(ImpressionDataVersionModule(function()
			return {}
		end)(false)).toBeNil()
	end)
	ItFunction("SHOULD give a view's root the sub-tab top margin (the desktop value), and other pages none", function()
		-- upvalues: createFields (upval), Frozen (upval), ExpectFunction (upval)
		local Fields, Fields2 = createFields(Frozen, true)
		Fields2({ Title = "View" })
		ExpectFunction(Fields.sduiRoot(false).props(false).feedTopMargin).toBeGreaterThan(0)
		local Fields1, Fields2_1 = createFields(Frozen, false)
		Fields2_1({ Title = "Page" })
		ExpectFunction(Fields1.sduiRoot(false).props(false).feedTopMargin).toBeNil()
	end)
	ItFunction("SHOULD give the root feed no bottom spacer on a page that declares layout.padding.bottom", function()
		-- upvalues: Frozen (upval), createFields (upval), ExpectFunction (upval)
		local Copy = table.clone(Frozen)
		Copy.layout = { padding = { bottom = 38 } }
		local Fields, Fields2 = createFields(table.freeze(Copy), false)
		Fields2({ Title = "Padded" })
		ExpectFunction(Fields.sduiRoot(false).props(false).pageBottomPadding).toBe(0)
		local Fields1, Fields2_1 = createFields(Frozen, false)
		Fields2_1({ Title = "Plain" })
		ExpectFunction(Fields1.sduiRoot(false).props(false).pageBottomPadding).toBeNil()
	end)
	ItFunction("SHOULD add the response's contentTopPadding to the feed top margin only on a page that declares it", function()
		-- upvalues: createFields (upval), Frozen (upval), ExpectFunction (upval)
		local FullPage = { contentTopPadding = 12 }
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in { addSurfacingTopPadding = true } do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local Fields, Fields2 = createFields(table.freeze(Copy1), false, nil, nil, nil, FullPage)
		Fields2({ Title = "Home" })
		ExpectFunction(Fields.sduiRoot(false).props(false).feedTopMargin).toBe(12)
		local Copy2 = table.clone(Frozen.sduiPage)
		
		for i1, value1 in { addSurfacingTopPadding = true } do
			Copy2[i1] = value1
		end
		local Copy21 = table.clone(Frozen)
		Copy21.sduiPage = Copy2
		local Fields1, Fields2_1 = createFields(table.freeze(Copy21), true, nil, nil, nil, FullPage)
		Fields2_1({ Title = "View" })
		local FeedTopMargin = Fields1.sduiRoot(false).props(false).feedTopMargin
		local Fields3, Fields2_2 = createFields(Frozen, true)
		Fields2_2({ Title = "View" })
		ExpectFunction(FeedTopMargin).toBe(Fields3.sduiRoot(false).props(false).feedTopMargin + 12)
		local Fields4, Fields2_3 = createFields(Frozen, false, nil, nil, nil, FullPage)
		Fields2_3({ Title = "Other" })
		ExpectFunction(Fields4.sduiRoot(false).props(false).feedTopMargin).toBeNil()
	end)
end)

local function stubAdapter(p4)
	-- upvalues: SignalsModule (copy), CreateMountedKeysModule (copy)
	local config = { sources = 0, lastRootType = nil }
	
	return {
		hasListContent = function(p5, _, _, p6): boolean
			local ListContent = if p5.surfacing == nil or p5.surfacing.fullPage == nil then nil else p5.surfacing.fullPage.listContent
			local FeedItems = if ListContent == nil then if p6 then "feedItems" else nil else ListContent.itemsProp
			
			return FeedItems ~= nil and type(p5.config.props[FeedItems]) == "table"
		end,
		buildPageRows = function(_, Callback)
			-- upvalues: SignalsModule (upval), config (copy), CreateMountedKeysModule (upval), p4 (copy)
			return {
				items = SignalsModule.createComputed(function(p5)
					-- upvalues: Callback (copy), config (upval)
					local CallbackResult = Callback(p5)
					
					if CallbackResult ~= nil then
						config.sources += 1
						config.lastRootType = CallbackResult.componentType
					end
					return {}
				end),
				mounts = CreateMountedKeysModule(),
				sidecar = SignalsModule.createComputed(function()
					return nil
				end),
				focus = function()
					return {}
				end,
				overscan = function()
					-- upvalues: p4 (upval)
					return p4
				end
			}
		end
	}, config
end

local function surfacing(ContentDefault)
	-- upvalues: Frozen (copy)
	local Copy = table.clone(Frozen)
	Copy.layout = { content = "surfacing", contentDefault = ContentDefault }
	
	return table.freeze(Copy)
end

local function switchCount(): number
	-- upvalues: v1 (ref)
	local Count = 0
	
	for _, value in v1.recorded.telemetry do
		if value.data and value.data.customFields and value.data.customFields.from ~= nil then
			Count += 1
		end
	end
	return Count
end

DescribeFunction("createSduiPageFields surfacing content", function()
	-- upvalues: ItFunction (copy), stubAdapter (copy), createFields (copy), Frozen (copy), ExpectFunction (copy), switchCount (copy)
	ItFunction("SHOULD switch once and count it once when the first response disagrees with the default", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), switchCount (upval)
		local StubAdapterResult = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "scroll" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, true)
		ExpectFunction(Fields.content(false)).toBe("scroll")
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("list")
		Fields2({ Title = "Second" })
		ExpectFunction(Fields.content(false)).toBe("list")
		ExpectFunction((switchCount())).toBe(1)
	end)
	ItFunction("SHOULD count no switch when the response agrees with the default", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), switchCount (upval)
		local StubAdapterResult = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "list" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, true)
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("list")
		ExpectFunction((switchCount())).toBe(0)
	end)
	ItFunction("SHOULD build the root's children once on the first response, scroll to list", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), ExpectFunction (upval)
		local StubAdapterResult, StubAdapterResult2 = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "scroll" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, true)
		Fields2({ Title = "First" })
		ExpectFunction(Fields.sduiRoot(false)).toBeNil()
		Fields.listItems(false)
		ExpectFunction(StubAdapterResult2.sources).toBe(1)
	end)
	ItFunction("SHOULD render a list-default page as List from the root feed's feedItems when the response names no list content", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), switchCount (upval)
		local StubAdapterResult, StubAdapterResult2 = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "list" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, false, true)
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("list")
		ExpectFunction(Fields.sduiRoot(false)).toBeNil()
		Fields.listItems(false)
		ExpectFunction(StubAdapterResult2.sources).toBe(1)
		ExpectFunction((switchCount())).toBe(0)
	end)
	ItFunction("SHOULD fall back to scroll when a list-default page's root has no feedItems", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), switchCount (upval)
		local StubAdapterResult, StubAdapterResult2 = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "list" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, false)
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("scroll")
		ExpectFunction(Fields.sduiRoot(false)).toBe(Fields.sduiRoot(false))
		ExpectFunction(Fields.sduiRoot(false)).never.toBeNil()
		Fields.listItems(false)
		ExpectFunction(StubAdapterResult2.sources).toBe(0)
		ExpectFunction((switchCount())).toBe(1)
	end)
end)
DescribeFunction("createSduiPageFields list overscan", function()
	-- upvalues: ItFunction (copy), createFields (copy), Frozen (copy), stubAdapter (copy), ExpectFunction (copy)
	ItFunction("SHOULD take the page's overscan from the registered adapter (the feed's, not core's, rule)", function()
		-- upvalues: createFields (upval), Frozen (upval), stubAdapter (upval), ExpectFunction (upval)
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "list" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, stubAdapter(4), { "Text" })
		Fields2({ Title = "First" })
		ExpectFunction(Fields.listOverscan(false)).toBe(4)
		local Copy1 = table.clone(Frozen)
		Copy1.layout = { content = "surfacing", contentDefault = "list" }
		local Fields1, Fields2_1 = createFields(table.freeze(Copy1), nil, stubAdapter(), { "Text" })
		Fields2_1({ Title = "First" })
		ExpectFunction(Fields1.listOverscan(false)).toBeNil()
	end)
end)
DescribeFunction("SDUI List contract (core)", function()
	-- upvalues: ItFunction (copy), stubAdapter (copy), createFields (copy), Frozen (copy), SduiComponentTypeModule (copy), ExpectFunction (copy), PageFieldReadersModule (copy), ResolvePageLayoutModule (copy), SignalsModule (copy), GetSduiListRowsRegistryModule (copy), LazyListRowsMapperModule (copy), GetSduiListAdapterModule (copy), surfacing (copy)
	ItFunction("R1 SHOULD run List on a surfacing SDUI page by its listContent, whatever the root's component type", function()
		-- upvalues: stubAdapter (upval), createFields (upval), Frozen (upval), SduiComponentTypeModule (upval), ExpectFunction (upval)
		local StubAdapterResult, StubAdapterResult2 = stubAdapter()
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "scroll" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, StubAdapterResult, { SduiComponentTypeModule.Text })
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("list")
		ExpectFunction(Fields.sduiRoot(false)).toBeNil()
		Fields.listItems(false)
		ExpectFunction(StubAdapterResult2.sources).toBe(1)
		ExpectFunction(StubAdapterResult2.lastRootType).toBe(SduiComponentTypeModule.Text)
	end)
	ItFunction("R1 SHOULD run the same List mode on a hand-written page that declares layout.content list", function()
		-- upvalues: PageFieldReadersModule (upval), ResolvePageLayoutModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local PageFieldReadersModuleResult = PageFieldReadersModule()
		local list = {
			{
				key = "a",
				kind = "text",
				estimatedHeight = 20,
				view = {}
			}
		}
		local config = {
			listItems = SignalsModule.createComputed(function()
				-- upvalues: list (copy)
				return list
			end)
		}
		ExpectFunction(PageFieldReadersModuleResult.content(config, (ResolvePageLayoutModule({ content = "list", rows = { "text" } })))(false)).toBe("list")
		ExpectFunction(PageFieldReadersModuleResult.listItems(config)(false)).toBe(list)
	end)
	ItFunction("R2/R3 SHOULD find List rows only for a registered type, loading its mapper on first read", function()
		-- upvalues: GetSduiListRowsRegistryModule (upval), SduiComponentTypeModule (upval), LazyListRowsMapperModule (upval), ExpectFunction (upval)
		local Count = 0
		GetSduiListRowsRegistryModule().registerAll({
			[SduiComponentTypeModule.CollectionGrid] = LazyListRowsMapperModule(function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function()
					return { rows = {} }
				end
			end)
		})
		ExpectFunction(GetSduiListRowsRegistryModule().get(SduiComponentTypeModule.Text)).toBeNil()
		ExpectFunction(Count).toBe(0)
		ExpectFunction(GetSduiListRowsRegistryModule().get(SduiComponentTypeModule.CollectionGrid)).never.toBeNil()
		GetSduiListRowsRegistryModule().get(SduiComponentTypeModule.CollectionGrid)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD keep a surfacing page Scroll, its root drawn normally, when no adapter is registered", function()
		-- upvalues: createFields (upval), Frozen (upval), SduiComponentTypeModule (upval), ExpectFunction (upval)
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "surfacing", contentDefault = "scroll" }
		local Fields, Fields2 = createFields(table.freeze(Copy), nil, nil, { SduiComponentTypeModule.Text })
		Fields2({ Title = "First" })
		ExpectFunction(Fields.content(false)).toBe("scroll")
		ExpectFunction(Fields.sduiRoot(false)).never.toBeNil()
		ExpectFunction(Fields.listMounts).toBeNil()
	end)
	ItFunction("SHOULD load the adapter only for a surfacing page", function()
		-- upvalues: stubAdapter (upval), GetSduiListAdapterModule (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), surfacing (upval)
		local Count = 0
		local StubAdapterResult = stubAdapter()
		GetSduiListAdapterModule().set(function()
			-- upvalues: Count (ref), StubAdapterResult (copy)
			Count += 1
			
			return StubAdapterResult
		end)
		local Fields = createFields(Frozen)
		ExpectFunction(Count).toBe(0)
		ExpectFunction(Fields.content).toBeNil()
		createFields(surfacing("scroll"))
		createFields(surfacing("list"))
		ExpectFunction(Count).toBe(1)
	end)
end)
DescribeFunction("createSduiPageFields session mirror", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), withSduiPage (copy), createFields (copy), v1 (ref), ExpectFunction (copy)
	ItFunction("SHOULD set the host page session for each non-empty session id while the page is attached", function()
		-- upvalues: SignalsModule (upval), withSduiPage (upval), createFields (upval), v1 (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal("")
		local config = {
			get = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			refresh = function()
				-- upvalues: Signal (copy)
				return Signal(false)
			end,
			getSessionId = Signal
		}
		local Copy = table.clone(withSduiPage({}))
		Copy.requestOptions = table.freeze({
			session = {
				rotation = "none",
				getStore = function()
					-- upvalues: config (copy)
					return config
				end,
				mirrorToHost = { page = "Games", metadataKey = "discoverSessionId" }
			}
		})
		createFields(table.freeze(Copy))
		Signal2("first")
		local List = {}
		
		for _, call in v1.calls do
			if call.method == "setMetadata" then
				table.insert(List, call.arguments)
			end
		end
		ExpectFunction(List).toEqual({
			{ "discoverPageSessionInfo", "discoverSessionId", "first" }
		})
	end)
end)
DescribeFunction("createSduiPageFields budget", function()
	-- upvalues: ItFunction (copy), GetAppActiveModule (copy), createFields (copy), Frozen (copy), ExpectFunction (copy), v2 (ref)
	ItFunction("SHOULD make at most 3 computeds (finding E3) and 3 effects for a non-surfacing page with no List adapter", function()
		-- upvalues: GetAppActiveModule (upval), createFields (upval), Frozen (upval), ExpectFunction (upval), v2 (upval)
		GetAppActiveModule()
		createFields(Frozen)
		ExpectFunction(v2.computeds).toBeLessThanOrEqual(3)
		ExpectFunction(v2.effects).toBeLessThanOrEqual(3)
	end)
end)
DescribeFunction("createSduiPageFields isEmpty", function()
	-- upvalues: textEntry (copy), Frozen (copy), CreateSduiAdapterModule (copy), SignalsModule (copy), CreateEntryScopeModule (copy), List (copy), CreatePageViewModelModule (copy), CreateSduiPageFieldsModule (copy), ItFunction (copy), ExpectFunction (copy), v1 (ref)
	local function isFeedEmpty(Callback): boolean
		local SearchResultsFeed = Callback("search_results_feed")
		
		if typeof(SearchResultsFeed) == "table" then
			local EntryMap = SearchResultsFeed.entry_map
			local HasNextEntry: boolean = typeof(EntryMap) == "table" and next(EntryMap) ~= nil
			local EntryOrder = SearchResultsFeed.entry_order
			
			return if EntryOrder == nil then not HasNextEntry else not (typeof(EntryOrder) == "table" and next(EntryOrder) ~= nil) or not HasNextEntry
		else
			return false
		end
	end
	
	local function feedResponse(Sandbox_content)
		-- upvalues: textEntry (upval)
		local SearchResultsFeed = textEntry("search_results_feed", "results")
		
		return {
			page_entries = {
				{
					page_entry = SearchResultsFeed.page_entry,
					input_data = { sandbox_content = Sandbox_content }
				}
			},
			templates = {
				search_results_feed = {
					roblox_component = "search_results_feed",
					template = SearchResultsFeed.template
				}
			}
		}
	end
	
	local function mountWithRule(IsFeedEmpty, p4)
		-- upvalues: Frozen (upval), CreateSduiAdapterModule (upval), SignalsModule (upval), CreateEntryScopeModule (upval), List (upval), CreatePageViewModelModule (upval), CreateSduiPageFieldsModule (upval), feedResponse (copy)
		local Definition = if p4 and p4.definition then p4.definition else Frozen
		local Data = { isEmpty = IsFeedEmpty }
		local SduiAdapterModule = CreateSduiAdapterModule(Definition, Data)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local Resolved, Resolved2 = SignalsModule.createSignal("Resolved")
		local Resource = { page = Frozen.name, data = Signal, uiStatus = Resolved }
		local EntryScopeModule, EntryScopeModule2 = CreateEntryScopeModule()
		table.insert(List, EntryScopeModule2)
		local v4 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = Resource,
			create = function(p5)
				-- upvalues: v4 (ref), CreateSduiPageFieldsModule (upval), Definition (copy), Data (copy), Resource (copy), EntryScopeModule (copy), p4 (copy)
				v4 = CreateSduiPageFieldsModule({
					definition = Definition,
					data = Data,
					resource = function()
						-- upvalues: Resource (upval)
						return Resource
					end,
					routeParameters = p5.routeParameters,
					entry = { key = "entry", name = "Page", scope = EntryScopeModule },
					isView = if p4 then p4.isView else nil
				}, p5)
				
				return v4
			end
		})
		table.insert(List, PageViewModelModule2)
		
		return v4, function(Sandbox_content)
			-- upvalues: SduiAdapterModule (copy), feedResponse (upval), Definition (copy), Signal (copy), p4 (copy), Signal2 (copy)
			local ApplyResult = SduiAdapterModule.apply(SduiAdapterModule.decode(feedResponse(Sandbox_content), Definition.data.request), Signal(false))
			assert(ApplyResult, "the fed response applies")
			
			if p4 and p4.fullPage then
				local Copy = table.clone(ApplyResult.entries)
				
				for i, value in Copy do
					Copy[i] = table.freeze((setmetatable({ surfacing = { fullPage = p4.fullPage } }, { __index = value })))
				end
				ApplyResult.entries = Copy
			end
			Signal2(ApplyResult)
		end, Resolved2
	end
	
	ItFunction("SHOULD ask the rule only while the page is Resolved, never over a Loading or Error status's data", function()
		-- upvalues: mountWithRule (copy), isFeedEmpty (copy), ExpectFunction (upval)
		local Count = 0
		local MountWithRuleResult, MountWithRuleResult2, MountWithRuleResult3 = mountWithRule(function(p5)
			-- upvalues: Count (ref), isFeedEmpty (upval)
			Count += 1
			
			return (isFeedEmpty(p5))
		end)
		MountWithRuleResult3("Loading")
		MountWithRuleResult2({ entry_map = {}, entry_order = {} })
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
		ExpectFunction(MountWithRuleResult.sduiRoot(false)).never.toBeNil()
		ExpectFunction(Count).toBe(0)
		MountWithRuleResult3("Resolved")
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(true)
		MountWithRuleResult3("Error")
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
	end)
	ItFunction("SHOULD report a rule that throws and show the page's content, never the empty content", function()
		-- upvalues: mountWithRule (copy), ExpectFunction (upval), v1 (upval)
		local MountWithRuleResult, MountWithRuleResult2 = mountWithRule(function()
			error("the rule failed")
		end)
		MountWithRuleResult2({ entry_map = {}, entry_order = {} })
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
		ExpectFunction(MountWithRuleResult.sduiRoot(false)).never.toBeNil()
		ExpectFunction(#v1.takeReportedErrors()).toBe(1)
	end)
	ItFunction("SHOULD build no root while the owned isEmpty holds for the response's feed, and the root once it has entries", function()
		-- upvalues: mountWithRule (copy), isFeedEmpty (copy), ExpectFunction (upval)
		local MountWithRuleResult, MountWithRuleResult2 = mountWithRule(isFeedEmpty)
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
		MountWithRuleResult2({ entry_map = {}, entry_order = {} })
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(true)
		ExpectFunction(MountWithRuleResult.hasRoot(false)).toBe(true)
		ExpectFunction(MountWithRuleResult.sduiRoot(false)).toBeNil()
		MountWithRuleResult2({ entry_map = {}, entry_order = { "section1" } })
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(true)
		MountWithRuleResult2({
			entry_map = { section1 = { id = "section1" } },
			entry_order = { "section1" }
		})
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
		ExpectFunction(MountWithRuleResult.sduiRoot(false)).never.toBeNil()
	end)
	ItFunction("SHOULD drop the page's top padding while the empty content shows, and restore it with the entries", function()
		-- upvalues: Frozen (upval), mountWithRule (copy), isFeedEmpty (copy), ExpectFunction (upval)
		local Copy = table.clone(Frozen.sduiPage)
		
		for i, value in { addSurfacingTopPadding = true } do
			Copy[i] = value
		end
		local Copy1 = table.clone(Frozen)
		Copy1.sduiPage = Copy
		local MountWithRuleResult, MountWithRuleResult2 = mountWithRule(isFeedEmpty, {
			isView = true,
			definition = table.freeze(Copy1),
			fullPage = { contentTopPadding = 12 }
		})
		MountWithRuleResult2({
			entry_map = { section1 = { id = "section1" } },
			entry_order = { "section1" }
		})
		ExpectFunction(MountWithRuleResult.sduiRoot(false).props(false).feedTopMargin).toBeGreaterThan(11)
		MountWithRuleResult2({ entry_map = {}, entry_order = {} })
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(true)
		ExpectFunction(MountWithRuleResult.sduiRoot(false)).toBeNil()
		MountWithRuleResult2({
			entry_map = { section1 = { id = "section1" } },
			entry_order = { "section1" }
		})
		ExpectFunction(MountWithRuleResult.isEmpty(false)).toBe(false)
		ExpectFunction(MountWithRuleResult.sduiRoot(false).props(false).feedTopMargin).toBeGreaterThan(11)
	end)
end)