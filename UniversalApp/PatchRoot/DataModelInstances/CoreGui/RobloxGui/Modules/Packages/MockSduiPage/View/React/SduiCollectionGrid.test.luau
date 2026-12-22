local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local GameImpressionsTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GameImpressionsTelemetry)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local InstallFunction = v1.install
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.ServerConfiguredEvents.reportServerConfiguredImpressions, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FnResult1 = Jest.fn()
Jest.mock(Parent.DiscoveryAnalytics.Events.showMoreClickEvent, function()
	-- upvalues: FnResult1 (copy)
	return { showMoreClickEvent = FnResult1 }
end)
local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCollectionAnalyticsBuilderModule = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local Callback1 = nil

local function installHost(p1)
	-- upvalues: Callback (copy), AllOnHostFlagsModuleResult (copy), Parent (copy), Callback1 (ref)
	local CallbackResult = Callback(p1, { flags = AllOnHostFlagsModuleResult })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	Callback1()
	
	return CallbackResult
end

local t = {}

local function Probe(p1)
	-- upvalues: t (ref), TypedReactModule (copy), FoundationModule (copy)
	t[p1.testId] = p1
	
	return TypedReactModule.createElement(FoundationModule.View, { testId = p1.testId, Size = UDim2.fromOffset(10, 10) })
end

Callback1 = function()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy)
	GetSduiNodeDefinitionsModule().register("View", function()
		return { bindings = { cellVerticalPadding = "nonNil" } }
	end)
	GetSduiComponentViewsModule().register("View", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
	GetSduiNodeDefinitionsModule().register("Button", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("Button", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
end

local BuildAndValidateItemAnalyticsData = Jest.spyOn(SduiCollectionAnalyticsBuilderModule, "buildAndValidateItemAnalyticsData")
local ReportError = Jest.spyOn(DiscoveryEventErrorAnalyticsModule, "reportError")
BeforeAllFunction(function()
	-- upvalues: FnResult (copy), ReportError (copy)
	FnResult.mockImplementation(function() end)
	ReportError.mockImplementation(function() end)
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (ref), t (ref), BuildAndValidateItemAnalyticsData (copy), FnResult (copy), ReportError (copy), FnResult1 (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	List = {}
	t = {}
	BuildAndValidateItemAnalyticsData:mockClear()
	FnResult:mockClear()
	ReportError:mockClear()
	FnResult1.mockClear()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function createSduiContext()
	-- upvalues: Jest (copy)
	return {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
end

local function createItem(RealIndex: number)
	-- upvalues: Jest (copy)
	return {
		__isClientBinding = true,
		componentType = "View",
		props = { testId = `item-{RealIndex}` },
		analyticsData = { componentType = "View", id = `{1000 + RealIndex}` },
		analyticsContext = { setLocalAnalyticsData = Jest.fn() },
		realIndex = RealIndex
	}
end

local function createItems(p1)
	-- upvalues: createItem (copy)
	local t = {}
	
	for i = 1, p1 do
		t[i] = createItem(i)
	end
	return t
end

local function _()
	return {
		__isClientBinding = true,
		componentType = "Button",
		props = { text = "Reveal more", testId = "reveal-more" }
	}
end

local function renderGrid(List1)
	-- upvalues: InstallFunction (copy), installHost (copy), createSduiContext (copy), createItems (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), List (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	InstallFunction()
	InstallFunction()
	installHost({ viewport = Vector2.new(800, 600) })
	local SduiContext = createSduiContext()
	local AnalyticsContext = {
		analyticsData = {
			collectionId = "recommended-for-you",
			collectionPosition = 4,
			contentType = "Dialog"
		},
		ancestorAnalyticsData = {}
	}
	local Props = {
		index = 1,
		startRow = 1,
		collectionItemSize = "Small",
		itemHeightFromWidth = UDim.new(1, 0),
		items = createItems(3)
	}
	
	for i, value in List1 do
		if i == "analyticsContext" then
			AnalyticsContext = value
		else
			Props[i] = value
		end
	end
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local ChildNodeResult = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
		debugName = "grid",
		config = {
			__isClientBinding = true,
			componentType = "CollectionGrid",
			props = Props,
			analyticsContext = AnalyticsContext
		},
		sduiContext = SduiContext
	})))
	table.insert(List, ViewModelParentModule2)
	Props.sduiContext = SduiContext
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(800, 400) }, {
			Grid = TypedReactModule.createElement(SduiNodeModule, { node = ChildNodeResult(false) })
		})
	})), Props
end

local _ = function(p2)
	local Calls = p2.mock.calls
	
	return Calls[#Calls]
end

DescribeFunction("SduiCollectionGrid", function()
	-- upvalues: ItFunction (copy), renderGrid (copy), ExpectFunction (copy), t (ref), BuildAndValidateItemAnalyticsData (copy), createItem (copy), FnResult (copy), GameImpressionsTelemetryModule (copy), Jest (copy)
	ItFunction("SHOULD render each item through the renderer with its index, selection order and analytics data", function()
		-- upvalues: renderGrid (upval), ExpectFunction (upval), t (upval), BuildAndValidateItemAnalyticsData (upval)
		local RenderGridResult, RenderGridResult2 = renderGrid({ selectionOrderBase = 100 })
		
		for i = 1, 3 do
			ExpectFunction(RenderGridResult.queryByTestId(`item-{i}`)).never.toBeNil()
			local Entry = t[`item-{i}`]
			ExpectFunction(Entry.index).toBe(i)
			ExpectFunction(Entry.selectionOrder).toBe(i + 100)
			ExpectFunction(RenderGridResult2.items[i].analyticsContext.setLocalAnalyticsData).toHaveBeenCalledWith(RenderGridResult2.items[i].analyticsContext, {
				itemComponentType = "View",
				componentType = "View",
				itemPosition = i,
				topicContentsIndex = i,
				topicDataPosition = i
			})
		end
		local t1 = {}
		
		for _, call in BuildAndValidateItemAnalyticsData.mock.calls do
			t1[call[4].itemPosition] = true
		end
		ExpectFunction(t1).toEqual({ [1] = true, [2] = true, [3] = true })
	end)
	ItFunction("SHOULD render blank cells as empty views and hand a span tile its layout metadata", function()
		-- upvalues: createItem (upval), renderGrid (upval), ExpectFunction (upval), t (upval), BuildAndValidateItemAnalyticsData (upval)
		local Item = createItem(1)
		Item._requiresDataBinding = true
		Item.spanOverride = {
			colSpan = 2,
			rowSpan = 2,
			minRowPadding = 0,
			alignmentType = "LeftPin"
		}
		local RenderGridResult = renderGrid({ items = { Item, { isBlank = true }, (createItem(2)) } })
		ExpectFunction(RenderGridResult.queryByTestId("item-1")).never.toBeNil()
		ExpectFunction(RenderGridResult.queryByTestId("item-2")).never.toBeNil()
		ExpectFunction(t["item-1"].alignmentType).toBe("LeftPin")
		ExpectFunction(t["item-1"].cellVerticalPadding).never.toBeNil()
		ExpectFunction(t["item-2"].alignmentType).toBeNil()
		local t2 = {}
		
		for _, call in BuildAndValidateItemAnalyticsData.mock.calls do
			t2[call[4].itemPosition] = true
		end
		ExpectFunction(t2).toEqual({ [1] = true, [3] = true })
	end)
	ItFunction("SHOULD report FailedToLogImpressions WHEN there are no items", function()
		-- upvalues: renderGrid (upval), ExpectFunction (upval), FnResult (upval)
		local Callback: (any) -> () = nil
		local _, RenderGridResult2 = renderGrid({
			items = {},
			setLogImpressions = function(Value)
				-- upvalues: Callback (ref)
				Callback = Value
			end
		})
		Callback({ 1, 2 })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(RenderGridResult2.sduiContext.dependencies.logger.reportError).toHaveBeenCalledWith("FailedToLogImpressions", {
			componentType = "CollectionGrid",
			name = ExpectFunction.any("string"),
			message = ExpectFunction.stringContaining("Failed to log impressions. No configs. indexes: 1,2")
		}, "Home")
	end)
	ItFunction("SHOULD log impressions with the grid's items per row, start row, event name and tag", function()
		-- upvalues: renderGrid (upval), FnResult (upval), ExpectFunction (upval)
		local Callback: (any) -> () = nil
		renderGrid({
			startRow = 3,
			impressionEventName = "customImpressions",
			skipItemImpressionsLog = true,
			impressionsTag = "grid-tag",
			setLogImpressions = function(Value)
				-- upvalues: Callback (ref)
				Callback = Value
			end
		})
		Callback({ 1, 2 })
		local Calls = FnResult.mock.calls
		local Call = Calls[#Calls]
		ExpectFunction(Call[1].appPage).toBe("Home")
		ExpectFunction(Call[2]).toEqual({ 1, 2 })
		ExpectFunction(Call[3][1]).never.toBeNil()
		ExpectFunction(Call[3][2]).never.toBeNil()
		local CallEntry = Call[4]
		ExpectFunction(CallEntry.collectionComponentType).toBe("CollectionGrid")
		ExpectFunction(CallEntry.totalNumberOfItems).toBe(3)
		ExpectFunction(CallEntry.itemsPerRow > 0).toBe(true)
		ExpectFunction(Call[5]).toBe(3)
		ExpectFunction(Call[6]).toBe("customImpressions")
		ExpectFunction(Call[7]).toBe(true)
		ExpectFunction(Call[8]).toBe("grid-tag")
	end)
	ItFunction("SHOULD take the Game path, with its start row, without event name or tag, WITH the See All override", function()
		-- upvalues: renderGrid (upval), GameImpressionsTelemetryModule (upval), Jest (upval), ExpectFunction (upval), FnResult (upval)
		local Callback: (any) -> () = nil
		renderGrid({
			startRow = 3,
			impressionEventName = GameImpressionsTelemetryModule.eventNames.gameImpressions,
			sendGameImpressions = Jest.fn(),
			setLogImpressions = function(Value)
				-- upvalues: Callback (ref)
				Callback = Value
			end
		})
		Callback({ 1 })
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(ExpectFunction.objectContaining({ appPage = "Home" }), { 1 }, ExpectFunction.anything(), ExpectFunction.anything(), 3)
	end)
end)
DescribeFunction("SduiCollectionGrid reveal rows", function()
	-- upvalues: createItems (copy), Jest (copy), renderGrid (copy), ItFunction (copy), ExpectFunction (copy), ActFunction (copy), t (ref), FnResult1 (copy), List (ref), ReportError (copy)
	local function renderRevealGrid(p2)
		-- upvalues: createItems (upval), Jest (upval), renderGrid (upval)
		local config = {
			maxNumRows = 4,
			startRow = 3,
			initialFeedVisibleRows = 3,
			visibleRowsPerReveal = 1,
			items = createItems(40),
			entryLayout = { setOccupiedRows = Jest.fn() },
			revealRowsComponent = {
				__isClientBinding = true,
				componentType = "Button",
				props = { text = "Reveal more", testId = "reveal-more" }
			}
		}
		local P9 = p2 or {}
		for i, value in P9 do
			config[i] = value
		end
		return renderGrid(config)
	end
	
	ItFunction("SHOULD reveal rows on each activation and send showMoreClick until every row shows", function()
		-- upvalues: renderRevealGrid (copy), ExpectFunction (upval), ActFunction (upval), t (upval), FnResult1 (upval), List (upval)
		local RenderRevealGridResult, RenderRevealGridResult2 = renderRevealGrid()
		local SetOccupiedRows = RenderRevealGridResult2.entryLayout.setOccupiedRows
		local Calls = SetOccupiedRows.mock.calls
		ExpectFunction(Calls[#Calls][1]).toBe(1)
		ExpectFunction(RenderRevealGridResult.queryByTestId("reveal-more")).never.toBeNil()
		ActFunction(function()
			-- upvalues: t (upval)
			t["reveal-more"].onActivated()
		end)
		local Calls1 = SetOccupiedRows.mock.calls
		ExpectFunction(Calls1[#Calls1][1]).toBe(2)
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).toHaveBeenCalledWith("Home", {
			topicId = "recommended-for-you",
			sortIndex = 4,
			previousVisibleRows = 1,
			newVisibleRows = 2,
			visibleRowsPerReveal = 1,
			totalNumberOfRows = 4
		})
		ActFunction(function()
			-- upvalues: t (upval)
			t["reveal-more"].onActivated()
		end)
		ActFunction(function()
			-- upvalues: t (upval)
			t["reveal-more"].onActivated()
		end)
		ExpectFunction(SetOccupiedRows).toHaveBeenLastCalledWith(nil)
		ExpectFunction(RenderRevealGridResult.queryByTestId("reveal-more")).toBeNil()
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(3)
		SetOccupiedRows.mockClear()
		
		for _, value in List do
			value()
		end
		List = {}
		ExpectFunction(SetOccupiedRows).toHaveBeenCalledWith(nil)
	end)
	ItFunction("SHOULD report SduiCollectionGridRevealRowsMissingAnalytics WHEN the collection has no id", function()
		-- upvalues: renderRevealGrid (copy), ActFunction (upval), t (upval), ExpectFunction (upval), FnResult1 (upval), ReportError (upval)
		local RenderRevealGridResult = renderRevealGrid({
			analyticsContext = {
				analyticsData = { contentType = "Dialog" },
				ancestorAnalyticsData = {}
			}
		})
		ActFunction(function()
			-- upvalues: t (upval)
			t["reveal-more"].onActivated()
		end)
		ExpectFunction(RenderRevealGridResult.queryByTestId("reveal-more")).never.toBeNil()
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
		ExpectFunction(ReportError).toHaveBeenCalledWith("SduiCollectionGridRevealRowsMissingAnalytics", "Revealed CollectionGrid rows without valid collection analytics", { topicId = nil, sortIndex = nil })
	end)
	ItFunction("SHOULD report SduiCollectionGridRevealRowsInvalidFeedThreshold and show every row WHEN the grid starts past it", function()
		-- upvalues: renderRevealGrid (copy), ExpectFunction (upval), ReportError (upval)
		local RenderRevealGridResult, RenderRevealGridResult2 = renderRevealGrid({ startRow = 5 })
		ExpectFunction(RenderRevealGridResult.queryByTestId("reveal-more")).toBeNil()
		ExpectFunction(RenderRevealGridResult2.entryLayout.setOccupiedRows).toHaveBeenLastCalledWith(nil)
		ExpectFunction(ReportError).toHaveBeenCalledTimes(1)
		ExpectFunction(ReportError).toHaveBeenCalledWith("SduiCollectionGridRevealRowsInvalidFeedThreshold", "Unable to reveal CollectionGrid rows because the grid starts after the feed threshold", { initialFeedVisibleRows = 3, startRow = 5 })
	end)
end)