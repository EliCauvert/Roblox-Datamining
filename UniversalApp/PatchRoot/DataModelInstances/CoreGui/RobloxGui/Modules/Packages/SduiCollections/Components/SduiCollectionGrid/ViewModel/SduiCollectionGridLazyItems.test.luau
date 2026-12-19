local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local SignalsModule = require(Parent.Signals)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SduiCollectionAnalyticsBuilderModule = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)["sdui-collections:modules/discovery/server-driven-ui/src/Content/Collections/SduiCollectionGrid.lua"]
local LISTFIELDS = require(Parent.SduiBuilder.PropBuilder.SduiDeferredItemStub).LIST_FIELDS
local Amounts = {}
local Amounts1 = {}
local Nodes = 0
local Count = 0

local function makeStub(UniverseId, ComponentType)
	-- upvalues: Count (ref), LISTFIELDS (copy), Amounts (copy)
	local config = { isPlaceholder = false }
	setmetatable(config, {
		__index = function(p1, p2)
			-- upvalues: Count (upval), LISTFIELDS (upval), Amounts (upval), UniverseId (copy), ComponentType (copy)
			if p2 == "isBlank" then
				if string.find(debug.traceback(), "function zIndexOf", 1, true) then
					Count += 1
				end
				return false
			elseif LISTFIELDS[p2] then
				return nil
			else
				setmetatable(p1, nil)
				Amounts[UniverseId] = (Amounts[UniverseId] or 0) + 1
				p1.componentType = ComponentType
				p1.props = {}
				p1.analyticsData = { tileType = "Game", universeId = UniverseId }
				p1.analyticsContext = { setLocalAnalyticsData = function() end }
				
				return p1[p2]
			end
		end
	})
	
	return config
end

local function _(Amounts): number
	local Total = 0
	
	for _, amount in Amounts do
		Total += amount
	end
	return Total
end

local _ = function(List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return List1
end

local _ = function()
	-- upvalues: Amounts (copy), Amounts1 (copy), Nodes (ref)
	local t = {}
	local Stubs = 0
	
	for _, amount in Amounts do
		Stubs += amount
	end
	t.stubs = Stubs
	local Analytics = 0
	
	for _, value in Amounts1 do
		Analytics += value
	end
	t.analytics = Analytics
	t.nodes = Nodes
	
	return t
end

local Tbl = {}

local function mountGrid(p1, p2)
	-- upvalues: Amounts (copy), Amounts1 (copy), Tbl (copy), Nodes (ref), Count (ref), Callback (copy), GetInputStoreModule (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), InstallTestEnvironmentModule (copy), SduiCollectionAnalyticsBuilderModule (copy), CreateViewModelParentModule (copy), makeStub (copy), SignalsModule (copy), CollectionItemSizeModule (copy), SduiCollectionGridModule (copy)
	table.clear(Amounts)
	table.clear(Amounts1)
	table.clear(Tbl)
	Nodes = 0
	Count = 0
	local P6 = p1 or 40
	local P7 = p2 or "CostProbe"
	Callback({ viewport = Vector2.new(800, 600) })
	GetInputStoreModule()
	GetSduiNodeDefinitionsModule().register("CostProbe", function()
		-- upvalues: InputsMappingFunction (upval), Nodes (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "CostProbe",
					viewModel = function()
						-- upvalues: Nodes (upval)
						Nodes += 1
						
						return {}
					end
				},
				inputs = function()
					return {}
				end
			})
		}
	end)
	GetSduiNodeDefinitionsModule().register("PlainProbe", function()
		return {}
	end)
	InstallTestEnvironmentModule()
	local BuildAndValidateItemAnalyticsDataFunction = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData
	
	function SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(...)
		-- upvalues: Amounts1 (upval), Tbl (upval), BuildAndValidateItemAnalyticsDataFunction (copy)
		local Selected = select(4, ...)
		local Selected1 = select(7, ...)
		local ItemPosition = Selected.itemPosition
		Amounts1[ItemPosition] = (Amounts1[ItemPosition] or 0) + 1
		Tbl[ItemPosition] = {
			context = select(1, ...),
			local_ = table.clone(Selected),
			universeId = Selected1.analyticsData.universeId
		}
		
		return BuildAndValidateItemAnalyticsDataFunction(...)
	end
	
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	local Items = {}
	
	for i = 1, P6 do
		table.insert(Items, (makeStub(i, P7)))
	end
	local Signal, Signal2 = SignalsModule.createSignal({
		index = 1,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		analyticsContext = {
			analyticsData = { collectionId = 7, collectionPosition = 1 }
		},
		componentConfig = {
			componentType = "CollectionGrid",
			props = {},
			analyticsContext = {}
		},
		items = Items,
		collectionItemSize = CollectionItemSizeModule.Small,
		itemHeightFromWidth = UDim.new(1, 0)
	})
	
	return ViewModelParentModule.createChild(SduiCollectionGridModule.definition, Signal)(false), function()
		-- upvalues: SduiCollectionAnalyticsBuilderModule (copy), BuildAndValidateItemAnalyticsDataFunction (copy), ViewModelParentModule2 (copy)
		SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData = BuildAndValidateItemAnalyticsDataFunction
		ViewModelParentModule2()
	end, function(SduiContext)
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone((Signal(false)))
		Copy.sduiContext = SduiContext
		Signal2(Copy)
	end
end

local function bandRows(p3)
	local List = {}
	
	for _, value in p3.rows(false) do
		if value.kind == "band" then
			table.insert(List, value)
		end
	end
	return List
end

local _ = function(p4, p5)
	p5.view.band.cells(false)
	
	return p4.onMountBand(p5.key, true)
end

DescribeFunction("CollectionGrid lazy items", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), bandRows (copy), ExpectFunction (copy), Amounts (copy), Amounts1 (copy), Nodes (ref)
	ItFunction("SHOULD build no item at creation and each item once WHEN it enters the window", function()
		-- upvalues: mountGrid (upval), bandRows (upval), ExpectFunction (upval), Amounts (upval), Amounts1 (upval), Nodes (upval)
		local MountGridResult, MountGridResult2 = mountGrid()
		local GridResult = MountGridResult.grid(false)
		GridResult.listRows(false)
		local BandRowsResult = bandRows(MountGridResult)
		ExpectFunction(#BandRowsResult > 1).toBe(true)
		local t = {}
		local Stubs = 0
		
		for _, amount in Amounts do
			Stubs += amount
		end
		t.stubs = Stubs
		local Analytics = 0
		
		for _, value in Amounts1 do
			Analytics += value
		end
		t.analytics = Analytics
		t.nodes = Nodes
		ExpectFunction(t).toEqual({ stubs = 0, analytics = 0, nodes = 0 })
		local BandRowsResultEntry = BandRowsResult[1]
		BandRowsResultEntry.view.band.cells(false)
		local OnMountBandResult: () -> () = GridResult.onMountBand(BandRowsResultEntry.key, true)
		local List = {}
		
		for amount1 in Amounts do
			table.insert(List, amount1)
		end
		table.sort(List)
		ExpectFunction(#List > 0 and #List < 40).toBe(true)
		local List1 = {}
		
		for i in Amounts1 do
			table.insert(List1, i)
		end
		table.sort(List1)
		ExpectFunction(List1).toEqual(List)
		local t1 = {}
		local Stubs1 = 0
		
		for _, amount2 in Amounts do
			Stubs1 += amount2
		end
		t1.stubs = Stubs1
		local Analytics1 = 0
		
		for _, value1 in Amounts1 do
			Analytics1 += value1
		end
		t1.analytics = Analytics1
		t1.nodes = Nodes
		ExpectFunction(t1).toEqual({ stubs = #List, analytics = #List, nodes = #List })
		OnMountBandResult()
		local BandRowsResultEntry1 = BandRowsResult[1]
		BandRowsResultEntry1.view.band.cells(false)
		local _ = GridResult.onMountBand(BandRowsResultEntry1.key, true)
		local t2 = {}
		local Stubs2 = 0
		
		for _, amount3 in Amounts do
			Stubs2 += amount3
		end
		t2.stubs = Stubs2
		local Analytics2 = 0
		
		for _, value2 in Amounts1 do
			Analytics2 += value2
		end
		t2.analytics = Analytics2
		t2.nodes = Nodes
		ExpectFunction(t2).toEqual({ stubs = #List, analytics = #List, nodes = #List })
		local BandRowsResultEntry2 = BandRowsResult[2]
		BandRowsResultEntry2.view.band.cells(false)
		local _ = GridResult.onMountBand(BandRowsResultEntry2.key, true)
		local List2 = {}
		
		for amount4 in Amounts do
			table.insert(List2, amount4)
		end
		table.sort(List2)
		ExpectFunction(#List < #List2).toBe(true)
		
		for _, Item in List2 do
			ExpectFunction({
				item = Item,
				stubs = Amounts[Item],
				analytics = Amounts1[Item]
			}).toEqual({ stubs = 1, analytics = 1, item = Item })
		end
		ExpectFunction(Nodes).toBe(#List2)
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid item impressions data", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), bandRows (copy), ExpectFunction (copy), Amounts1 (copy), Tbl (copy), Amounts (copy)
	ItFunction("SHOULD hold exact data for the items with a node only, and build it again WHEN the context changes", function()
		-- upvalues: mountGrid (upval), bandRows (upval), ExpectFunction (upval), Amounts1 (upval), Tbl (upval), Amounts (upval)
		local MountGridResult, MountGridResult2, MountGridResult3 = mountGrid()
		local GridResult = MountGridResult.grid(false)
		GridResult.listRows(false)
		local BandRowsResult = bandRows(MountGridResult)
		local List = {}
		
		for i in Amounts1 do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(#List).toBe(0)
		local BandRowsResultEntry = BandRowsResult[1]
		BandRowsResultEntry.view.band.cells(false)
		local _ = GridResult.onMountBand(BandRowsResultEntry.key, true)
		local List1 = {}
		
		for i1 in Amounts1 do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(#List1 > 0 and #List1 < 40).toBe(true)
		local Context = Tbl[List1[1]].context
		
		for _, ItemPosition in List1 do
			local Entry = Tbl[ItemPosition]
			ExpectFunction(Entry.local_).toEqual({
				itemComponentType = "CostProbe",
				componentType = "CostProbe",
				itemPosition = ItemPosition
			})
			ExpectFunction(Entry.universeId).toBe(ItemPosition)
			ExpectFunction(Entry.context).toBe(Context)
		end
		MountGridResult3({
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		})
		local List11 = {}
		
		for i2 in Amounts1 do
			table.insert(List11, i2)
		end
		table.sort(List11)
		ExpectFunction(List11).toEqual(List1)
		
		for _, Item in List1 do
			ExpectFunction({ item = Item, builds = Amounts1[Item] }).toEqual({ builds = 2, item = Item })
			ExpectFunction(Tbl[Item].context).never.toBe(Context)
		end
		local Total = 0
		
		for _, amount in Amounts do
			Total += amount
		end
		ExpectFunction(Total).toBe(#List1)
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid item node budget", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), bandRows (copy), Amounts (copy), CountNodesModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua (copy), Count (ref)
	ItFunction("SHOULD make, per item entering the window, no more computeds than lua-apps' entry", function()
		-- upvalues: mountGrid (upval), bandRows (upval), Amounts (upval), CountNodesModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua (upval)
		local PlainProbe, PlainProbe2 = mountGrid(40, "PlainProbe")
		local GridResult = PlainProbe.grid(false)
		GridResult.listRows(false)
		local BandRowsResult = bandRows(PlainProbe)
		local BandRowsResultEntry = BandRowsResult[1]
		BandRowsResultEntry.view.band.cells(false)
		local _ = GridResult.onMountBand(BandRowsResultEntry.key, true)
		local List = {}
		
		for amount in Amounts do
			table.insert(List, amount)
		end
		table.sort(List)
		local CountList = #List
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: GridResult (copy), BandRowsResult (copy)
			local BandRowsResultEntry = BandRowsResult[2]
			BandRowsResultEntry.view.band.cells(false)
			local _ = GridResult.onMountBand(BandRowsResultEntry.key, true)
		end)
		local List1 = {}
		
		for amount1 in Amounts do
			table.insert(List1, amount1)
		end
		table.sort(List1)
		local v1 = #List1 - CountList
		ExpectFunction(v1 > 0).toBe(true)
		local ComputedsDelta = CountNodesModuleResult.computeds - 1
		ExpectFunction(ComputedsDelta % v1).toBe(0)
		AssertWithinCostModule(SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua.scroll, { computeds = ComputedsDelta // v1 })
		PlainProbe2()
	end)
	ItFunction("SHOULD make no computed and no record with its closure for an item outside the window at the first layout", function()
		-- upvalues: CountNodesModule (upval), mountGrid (upval), Count (upval), ExpectFunction (upval), AssertWithinCostModule (upval), SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua (upval)
		local function _(p4)
			-- upvalues: CountNodesModule (upval), mountGrid (upval), Count (upval)
			local v2 = nil
			
			local function v110() end
			
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: v2 (ref), v110 (ref), mountGrid (upval), p4 (copy)
				v2, v110 = mountGrid(p4, "PlainProbe")
				v2.grid(false).listRows(false)
			end)
			local Count1 = Count
			v110()
			
			return CountNodesModuleResult, Count1
		end
		
		local v2 = nil
		
		local function v95() end
		
		local v3 = 0
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v2 (ref), v95 (ref), mountGrid (upval), v3 (copy)
			v2, v95 = mountGrid(v3, "PlainProbe")
			v2.grid(false).listRows(false)
		end)
		v95()
		local CountNodesModuleResult1 = CountNodesModuleResult
		local v4 = nil
		
		local function v100() end
		
		local v5 = 40
		local CountNodesModuleResult2 = CountNodesModule(function()
			-- upvalues: v4 (ref), v100 (ref), mountGrid (upval), v5 (copy)
			v4, v100 = mountGrid(v5, "PlainProbe")
			v4.grid(false).listRows(false)
		end)
		local Count1 = Count
		v100()
		local CountNodesModuleResult21 = CountNodesModuleResult2
		local Tables = Count1
		local PlainProbe, PlainProbe2 = mountGrid(40, "PlainProbe")
		local Count2 = Count
		PlainProbe.grid(false).itemRecords(false).at(1)
		ExpectFunction(Count - Count2).toBe(1)
		PlainProbe2()
		AssertWithinCostModule(SduiCollectionsModulesDiscoveryServerDrivenUiSrcContentCollectionsSduiCollectionGridLua.firstLayout, {
			computeds = CountNodesModuleResult21.computeds - CountNodesModuleResult1.computeds,
			tables = Tables
		})
	end)
end)