local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local GameImpressionsTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GameImpressionsTelemetry)
local ItemImpressionsTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.ItemImpressionsTelemetry)
local SduiFeedImpressionsTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.SduiFeedImpressionsTelemetry)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local DevPagesModule = require(Parent.DevPages.DevPages)

local function _(p1)
	-- upvalues: PageFixturesModule (copy), DevPagesModule (copy)
	return PageFixturesModule[p1] or DevPagesModule[p1]
end

local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local ReactResult = require(Parent.ChartsSortDetail.ChartsSortDetailPage).react()
local ReactResult1 = require(Parent.MockSortDetailList.MockSortDetailListPage).react()

local function pageFor(Fixture)
	-- upvalues: ReactResult1 (copy), ReactResult (copy)
	return if Fixture == "responseList" then {
		page = "MockSortDetailList",
		route = "MockSortDetailList",
		fixture = "responseList",
		view = ReactResult1
	} else {
		page = "ChartsSortDetail",
		route = "GamesList",
		view = ReactResult,
		fixture = Fixture
	}
end

local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local v1 = require(Parent.Dev.HostDev.createStepFrame)(ActFunction)
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), ReactTestingLibraryModule (copy), GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
	ReactTestingLibraryModule.cleanup()
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function forParity(LoadResultEntry, Dwell)
	-- upvalues: HttpService (copy)
	local Data = HttpService:JSONDecode(LoadResultEntry)
	
	for _, template in Data.templates do
		local Value = if template.template.kind.type == "collection_grid" then template.template.kind.value else nil
		
		if Value ~= nil then
			Value.props.initial_feed_visible_rows = nil
			Value.props.visible_rows_per_reveal = nil
			
			if Dwell then
				Value.props.dwell_logging_enabled = { kind = { type = "literal", value = true } }
			end
		end
	end
	return HttpService:JSONEncode(Data)
end

local function mountPage(Fixture, Vector, p1)
	-- upvalues: pageFor (copy), PageFixturesModule (copy), DevPagesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), forParity (copy), CreateTestDisplayStoreModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageOfModule (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), v1 (copy)
	local PageForResult = pageFor(Fixture)
	local Page = PageForResult.page
	local Fixtures = (PageFixturesModule[Page] or DevPagesModule[Page]).fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			[PageForResult.page] = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: PageFixturesModule (upval), PageForResult (copy), forParity (upval), p1 (copy)
						return {
							response = forParity(PageFixturesModule.ChartsSortDetail.fixtures.load()[PageForResult.fixture], p1 ~= nil and p1.dwell)
						}
					end
				}
			}
		})
	})
	local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector })
	
	function TestRobloxAppHostModule.getDisplayStore()
		-- upvalues: TestDisplayStoreModule (copy)
		return TestDisplayStoreModule
	end
	
	if p1 then
		p1.prepare(TestRobloxAppHostModule)
	end
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate(PageForResult.route, { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local Page1 = PageForResult.page
	local CallbackResult = Callback((PageFixturesModule[Page1] or DevPagesModule[Page1]).load(), {
		name = PageForResult.route,
		routeParameters = { sortId = "top-playing-now" }
	})
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
			Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(Vector.X, Vector.Y) }, { Page = CallbackResult.element(PageForResult.view, {}) })
		})
	}))
	local ScrollStore = PageOfModule(CallbackResult.viewModel).scrollStore
	Callback1(function()
		-- upvalues: ExpectFunction (upval), ScrollStore (copy)
		ExpectFunction(ScrollStore.getScrollingFrame(false)).never.toBeNil()
	end)
	local ScrollingFrame = ScrollStore.getScrollingFrame(false)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), ScrollingFrame (copy)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y > 0).toBe(true)
		ExpectFunction(ScrollingFrame.AbsoluteWindowSize.Y < ScrollingFrame.AbsoluteCanvasSize.Y).toBe(true)
	end)
	WaitForStableCanvasModule(ScrollingFrame, v1)
	
	return CallbackResult.viewModel, ScrollingFrame
end

local function record(Key)
	-- upvalues: mountPage (copy), List (copy), Jest (copy), ActFunction (copy), DeliverSignalsModule (copy), ReactTestingLibraryModule (copy)
	local Clock = nil
	local List1 = {}
	local _, MountPageResult2 = mountPage(Key, Vector2.new(800, 600), {
		dwell = true,
		prepare = function(p1)
			-- upvalues: Clock (ref), List (upval), Jest (upval), List1 (copy)
			Clock = p1.clock
			table.insert(List, Clock.stop)
			
			for _, Method in { "logEvent", "logCounter", "logStat" } do
				local Analytic = p1.analytics[Method]
				Jest.spyOn(p1.analytics, Method).mockImplementation(function(p2, Data, Value)
					-- upvalues: List1 (upval), Method (copy), Analytic (copy)
					table.insert(List1, {
						method = Method,
						eventName = p2.eventName,
						data = Data,
						value = Value
					})
					
					return Analytic(p2, Data, Value)
				end)
			end
		end
	})
	
	local function scrollTo(Y)
		-- upvalues: ActFunction (upval), MountPageResult2 (copy), DeliverSignalsModule (upval), Clock (ref)
		ActFunction(function()
			-- upvalues: MountPageResult2 (upval), Y (copy)
			MountPageResult2.CanvasPosition = Vector2.new(0, Y)
		end)
		ActFunction(function()
			-- upvalues: DeliverSignalsModule (upval)
			DeliverSignalsModule()
		end)
		ActFunction(function()
			-- upvalues: Clock (upval)
			Clock.advance(1.2)
		end)
	end
	
	scrollTo(1)
	local Smallest = -1
	
	for _ = 1, 40 do
		local Smallest1 = math.min(MountPageResult2.CanvasPosition.Y + MountPageResult2.AbsoluteWindowSize.Y * 0.75, MountPageResult2.AbsoluteCanvasSize.Y - MountPageResult2.AbsoluteWindowSize.Y)
		
		if Smallest1 == Smallest then break end
		Smallest = Smallest1
		scrollTo(Smallest1)
	end
	scrollTo(Smallest)
	ReactTestingLibraryModule.cleanup()
	
	return List1
end

local config = {
	interactionUuid = true,
	viewUuids = true,
	sampledStartTimestampsMs = true,
	sampledEndTimestampsMs = true,
	precedingScanGapsMs = true,
	maxObservationGapsMs = true,
	lastPresentOffsetsMs = true,
	visibleSampleCounts = true,
	dwellTimesMs = true,
	endReasons = true,
	startRowNumber = true
}
local config1 = {
	gameImpressions = "absPositions",
	itemImpressions = "itemPositions",
	itemImpressionsShadow = "itemPositions",
	sduiFeedImpressions = "feedItemPositions",
	gameDwellStart = "absPositions",
	gameDwellEnd = "absPositions"
}

local function tilesOf(p2)
	-- upvalues: config1 (copy), config (copy)
	local CustomFields = p2.data.customFields
	local Entry = config1[p2.eventName]
	local Parts = string.split(CustomFields[Entry], ",")
	local t = {}
	
	for i, part in Parts do
		t[part] = {}
	end
	for i, customField in CustomFields do
		if not config[i] then
			local Parts1 = if type(customField) == "string" then string.split(customField, ",") else {}
			
			if #Parts1 == #Parts and (#Parts > 1 or string.sub(i, -4) == "_arr" or i == Entry) then
				for i1, value in Parts1 do
					t[Parts[i1]][i] = value
				end
			else
				for _, value1 in t do
					value1[i] = tostring(customField)
				end
			end
		end
	end
	return t
end

local function describeTile(EventName, List): string
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	local List2 = {}
	
	for _, value in List1 do
		table.insert(List2, `{value}={List[value]}`)
	end
	return `{EventName} {table.concat(List2, " ")}`
end

local function tileLines(Response, List)
	-- upvalues: tilesOf (copy), describeTile (copy)
	local List1 = {}
	
	for _, value in Response do
		if table.find(List, value.eventName) then
			for _, value1 in tilesOf(value) do
				table.insert(List1, (describeTile(value.eventName, value1)))
			end
		end
	end
	table.sort(List1)
	
	return List1
end

local _ = function(List, EventName): number
	local Total = 0
	
	for _, value in List do
		Total += if value.eventName == EventName then 1 else 0
	end
	return Total
end

local t = {}

local _ = function(Key)
	-- upvalues: t (copy), record (copy)
	if t[Key] == nil then
		t[Key] = record(Key)
	end
	return t[Key]
end

local list = {
	"gameImpressions",
	"itemImpressions",
	"itemImpressionsShadow"
}

local _ = function()
	-- upvalues: HttpService (copy), PageFixturesModule (copy)
	return HttpService:JSONDecode(PageFixturesModule.ChartsSortDetail.fixtures.load().response).page_entries[1].input_data.kind.value
end

local _ = function()
	-- upvalues: HttpService (copy), PageFixturesModule (copy)
	local List = {}
	
	for _, universeItem in HttpService:JSONDecode(PageFixturesModule.ChartsSortDetail.fixtures.load().response).page_entries[1].input_data.kind.value.universe_items do
		table.insert(List, universeItem.universe_id)
	end
	return List
end

local function expectedItemImpression(Number: number, ItemIds, Count)
	-- upvalues: HttpService (copy), PageFixturesModule (copy)
	local Ceiled = math.ceil(Number / 6)
	
	return {
		itemsPerRow = "6",
		feedItemPosition = "2",
		collectionPosition = "2",
		componentType = "CollectionGrid",
		collectionComponentType = "CollectionGrid",
		itemComponentType = "CollectionGrid",
		appPage = "Games",
		configKey = "ChartsSortDetail-top-playing-now",
		itemPositions = tostring(Number),
		positionsInTopic = tostring(Number),
		itemIds = ItemIds,
		rowNumbers = tostring(Ceiled),
		feedRowNumbers = tostring(Ceiled + 1),
		positionsInRow = tostring((Number - 1) % 6 + 1),
		totalNumberOfItems = tostring(Count),
		collectionId = tostring(HttpService:JSONDecode(PageFixturesModule.ChartsSortDetail.fixtures.load().response).page_entries[1].input_data.kind.value.primary_sort_id)
	}
end

DescribeFunction("Charts sort detail grid telemetry, Scroll and List", function()
	-- upvalues: ItFunction (copy), t (copy), record (copy), HttpService (copy), PageFixturesModule (copy), ExpectFunction (copy), ItemImpressionsTelemetryModule (copy), tilesOf (copy), expectedItemImpression (copy), GameImpressionsTelemetryModule (copy), tileLines (copy), list (copy), SduiFeedImpressionsTelemetryModule (copy), SduiPageTelemetryModule (copy), mountPage (copy), WaitUntilModule (copy), ReactTestingLibraryModule (copy)
	ItFunction("SHOULD send each tile's impression once in Scroll, as lua-apps sends it", function()
		-- upvalues: t (upval), record (upval), HttpService (upval), PageFixturesModule (upval), ExpectFunction (upval), ItemImpressionsTelemetryModule (upval), tilesOf (upval), expectedItemImpression (upval), GameImpressionsTelemetryModule (upval)
		if t.response == nil then
			t.response = record("response")
		end
		local Response = t.response
		local List = {}
		
		for _, universeItem in HttpService:JSONDecode(PageFixturesModule.ChartsSortDetail.fixtures.load().response).page_entries[1].input_data.kind.value.universe_items do
			table.insert(List, universeItem.universe_id)
		end
		ExpectFunction(#List > 0).toBe(true)
		local t1 = {}
		
		for _, value in Response do
			if value.eventName == ItemImpressionsTelemetryModule.eventNames.itemImpressions then
				for i, value1 in tilesOf(value) do
					ExpectFunction(t1[i]).toBeNil()
					t1[i] = value1
				end
			end
		end
		ExpectFunction(t1["1"]).never.toBeNil()
		ExpectFunction(t1[tostring(#List)]).never.toBeNil()
		
		for i1, value2 in t1 do
			local Number: number? = tonumber(i1)
			
			for i2, value3 in expectedItemImpression(Number, List[Number], #List) do
				ExpectFunction(`{i2}={value2[i2]}`).toBe(`{i2}={value3}`)
			end
		end
		local t2 = {}
		
		for _, value4 in Response do
			if value4.eventName == GameImpressionsTelemetryModule.eventNames.gameImpressions then
				for i3, value5 in tilesOf(value4) do
					t2[i3] = (t2[i3] or 0) + 1
					ExpectFunction(value5.universeIds).toBe(List[tonumber(i3)])
				end
			end
		end
		for i4 in t1 do
			ExpectFunction(t2[i4]).toBe(1)
		end
	end)
	ItFunction("SHOULD send the same impressions per tile in List as in Scroll", function()
		-- upvalues: ExpectFunction (upval), tileLines (upval), t (upval), record (upval), list (upval)
		if t.responseList == nil then
			t.responseList = record("responseList")
		end
		local ToEqualFunction: (any) -> () = ExpectFunction((tileLines(t.responseList, list))).toEqual
		
		if t.response == nil then
			t.response = record("response")
		end
		ToEqualFunction((tileLines(t.response, list)))
	end)
	ItFunction("SHOULD send a List grid entry the same sduiFeedImpressions payload as Scroll once its header is visible", function()
		-- upvalues: ExpectFunction (upval), tileLines (upval), t (upval), record (upval), SduiFeedImpressionsTelemetryModule (upval)
		if t.responseList == nil then
			t.responseList = record("responseList")
		end
		local ToEqualFunction: (any) -> () = ExpectFunction((tileLines(t.responseList, {
			SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions
		}))).toEqual
		
		if t.response == nil then
			t.response = record("response")
		end
		ToEqualFunction((tileLines(t.response, {
			SduiFeedImpressionsTelemetryModule.eventNames.sduiFeedImpressions
		})))
	end)
	ItFunction("SHOULD log the same game dwell visits per tile in List as in Scroll", function()
		-- upvalues: ExpectFunction (upval), tileLines (upval), t (upval), record (upval)
		local list = { "gameDwellStart", "gameDwellEnd" }
		
		if t.responseList == nil then
			t.responseList = record("responseList")
		end
		local ToEqualFunction: (any) -> () = ExpectFunction((tileLines(t.responseList, list))).toEqual
		
		if t.response == nil then
			t.response = record("response")
		end
		ToEqualFunction((tileLines(t.response, list)))
	end)
	ItFunction("SHOULD load more once in each mode", function()
		-- upvalues: ExpectFunction (upval), t (upval), record (upval), SduiPageTelemetryModule (upval)
		if t.responseList == nil then
			t.responseList = record("responseList")
		end
		local SduiLoadMoreFromApi = SduiPageTelemetryModule.eventNames.Sdui_LoadMoreFromApi
		local Total = 0
		
		for _, value in t.responseList do
			Total += if value.eventName == SduiLoadMoreFromApi then 1 else 0
		end
		local ToBeFunction: (any) -> () = ExpectFunction(Total).toBe
		
		if t.response == nil then
			t.response = record("response")
		end
		local SduiLoadMoreFromApi1 = SduiPageTelemetryModule.eventNames.Sdui_LoadMoreFromApi
		local Total1 = 0
		
		for _, value1 in t.response do
			Total1 += if value1.eventName == SduiLoadMoreFromApi1 then 1 else 0
		end
		ToBeFunction(Total1)
	end)
	ItFunction("SHOULD draw the List grid as band rows of the page list, keyed once and kept on a refresh", function()
		-- upvalues: mountPage (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local ResponseList = mountPage("responseList", Vector2.new(800, 600))
		WaitUntilModule(function()
			-- upvalues: ResponseList (copy)
			return ResponseList.hasRoot(false)
		end, "the List page's root", 200)
		ExpectFunction(ResponseList.content(false)).toBe("list")
		
		local function rows()
			-- upvalues: ResponseList (copy)
			local Keys = {}
			local Kinds = {}
			
			for _, value in ResponseList.listItems(false) do
				table.insert(Keys, value.key)
				table.insert(Kinds, value.kind)
			end
			return Keys, Kinds
		end
		
		local RowsResult, RowsResult2 = rows()
		ExpectFunction(RowsResult2[1]).toBe("sduiFeedRow")
		ExpectFunction(RowsResult2[2]).toBe("header")
		
		for i = 3, #RowsResult2 - 1 do
			ExpectFunction(RowsResult2[i]).toBe("band")
		end
		ExpectFunction(RowsResult2[#RowsResult2]).toBe("sduiBottomSpacer")
		ExpectFunction(#RowsResult2).toBeGreaterThan(3)
		local t = {}
		
		for _, value in RowsResult do
			ExpectFunction(t[value]).toBeNil()
			t[value] = true
		end
		ResponseList.listMounts.mount(RowsResult[3])()
		ResponseList.sdui(false).resource.refresh({ cause = "retry" }):expect()
		task.wait()
		ExpectFunction((rows())).toEqual(RowsResult)
	end)
	ItFunction("SHOULD bind one band row fewer than lua-apps' grid window at a phone viewport (accepted deviation)", function()
		-- upvalues: mountPage (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local ResponseList, ResponseList2 = mountPage("responseList", Vector2.new(400, 400))
		local EstimatedHeight = 0
		local NewEstimatedHeight = 0
		local Count = 0
		local Count1 = 0
		
		for _, value in ResponseList.listItems(false) do
			if value.kind == "band" then
				EstimatedHeight = value.estimatedHeight
				Count += 1
				
				if ResponseList.listMounts.attached(value.key, false) then
					Count1 += 1
				end
			elseif Count == 0 then
				NewEstimatedHeight += value.estimatedHeight
			end
		end
		local Smallest = math.min(Count, math.ceil(ResponseList2.AbsoluteWindowSize.Y / EstimatedHeight) + 1 + 4 + math.floor(-NewEstimatedHeight / EstimatedHeight))
		ExpectFunction(Smallest).toBeLessThan(Count)
		ExpectFunction(Smallest).toEqual(7)
		ExpectFunction(Count1).toEqual(6)
		ReactTestingLibraryModule.cleanup()
	end)
end)