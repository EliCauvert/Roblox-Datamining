local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GameDwellTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GameDwellTelemetry)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local List = {}
Jest.mock(Parent.PageRuntime.attachComponentImpressions, function()
	-- upvalues: List (copy)
	return function(p1, _, p2)
		-- upvalues: List (upval)
		local config = {
			isStopped = false,
			getVisibilityObserver = p2.visibilityObserver
		}
		table.insert(List, config)
		p1.whileAttached(function(p3)
			-- upvalues: config (copy)
			p3.onDispose(function()
				-- upvalues: config (upval)
				config.isStopped = true
			end)
		end)
		
		return {
			stamp = function()
				return nil
			end,
			request = function() end
		}
	end
end)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local SduiPoolStoreModule = require(Parent.SduiBuilder.SduiPoolStore)
local Count = 0

local function _()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Count (ref)
	GetSduiNodeDefinitionsModule().register("DwellProbe", function()
		-- upvalues: InputsMappingFunction (upval), Count (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "DwellProbe",
					viewModel = function()
						return {}
					end
				},
				inputs = function()
					-- upvalues: Count (upval)
					Count += 1
					
					return {}
				end
			})
		}
	end)
end

local function startTracking(p1)
	-- upvalues: List (copy)
	local GridResult = p1.grid(false)
	local OnMountBandResult = nil
	
	for _, value in GridResult.listRows(false) do
		if value.kind == "band" then
			OnMountBandResult = GridResult.onMountBand(value.key, true)
			break
		end
	end
	local Entry = List[#List]
	local OnMountBandResult1 = OnMountBandResult
	
	if Entry then
		return OnMountBandResult1, (Entry.getVisibilityObserver(false))
	else
		return OnMountBandResult1, nil
	end
end

local _ = function(p2, p3)
	return (assert(assert(p2.recorded.telemetry[p3].data, "telemetry call has data").customFields, "telemetry data has customFields"))
end

local _ = function(p2)
	local EventNames = {}
	
	for _, value in p2.recorded.telemetry do
		table.insert(EventNames, value.config.eventName)
	end
	return EventNames
end

local function mountGrid(FFlagLuaAppSduiGameDwell, DwellLoggingEnabled, p3, p4, p5, Callback1: (any) -> ())
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), GetInputStoreModule (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Count (ref), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), CollectionItemSizeModule (copy), SignalsModule (copy), SduiCollectionGridModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppSduiGameDwell = FFlagLuaAppSduiGameDwell
	local CallbackResult = Callback({ viewport = Vector2.new(800, 600) }, { flags = DefaultHostFlagsModuleResult })
	GetInputStoreModule()
	GetSduiNodeDefinitionsModule().register("DwellProbe", function()
		-- upvalues: InputsMappingFunction (upval), Count (upval)
		return {
			mapping = InputsMappingFunction({
				component = {
					name = "DwellProbe",
					viewModel = function()
						return {}
					end
				},
				inputs = function()
					-- upvalues: Count (upval)
					Count += 1
					
					return {}
				end
			})
		}
	end)
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	local Items = {}
	
	for i = 1, p4 or 3 do
		table.insert(Items, {
			componentType = "DwellProbe",
			props = {},
			analyticsData = { tileType = "Game", universeId = i },
			analyticsContext = { setLocalAnalyticsData = function() end }
		})
	end
	local config = {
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
		itemHeightFromWidth = UDim.new(1, 0),
		dwellLoggingEnabled = DwellLoggingEnabled
	}
	local P10 = p3 or {}
	for i1, value in P10 do
		config[i1] = value
	end
	local Signal, Signal2 = SignalsModule.createSignal(config)
	local Copy = table.clone(SduiCollectionGridModule.definition)
	
	if p5 then
		function Copy.viewModel()
			return {}
		end
	end
	local v1 = nil
	
	local function build()
		-- upvalues: v1 (ref), ViewModelParentModule (copy), Copy (copy), Signal (copy)
		v1 = ViewModelParentModule.createChild(Copy, Signal)(false)
		
		return v1
	end
	
	if Callback1 then
		Callback1(build)
	else
		v1 = ViewModelParentModule.createChild(Copy, Signal)(false)
	end
	return CallbackResult, ViewModelParentModule2, v1, Signal, Signal2
end

DescribeFunction("CollectionGrid game dwell", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), startTracking (copy), ExpectFunction (copy), GameDwellTelemetryModule (copy)
	ItFunction("SHOULD hand the detector an observer only with the flag and the collection's opt-in", function()
		-- upvalues: mountGrid (upval), startTracking (upval), ExpectFunction (upval)
		for _, value in {
			{ false, true },
			{ true, false },
			{ true, nil },
			{ false, nil }
		} do
			local _, MountGridResult2, MountGridResult3 = mountGrid(value[1], value[2])
			local _, StartTrackingResult2 = startTracking(MountGridResult3)
			ExpectFunction(StartTrackingResult2).toBeNil()
			MountGridResult2()
		end
		local _, MountGridResult2_1, MountGridResult3_1 = mountGrid(true, true)
		local _, StartTrackingResult2_1 = startTracking(MountGridResult3_1)
		ExpectFunction(StartTrackingResult2_1).never.toBeNil()
		MountGridResult2_1()
	end)
	ItFunction("SHOULD log one start and end pair per visit, with a new view id on return, and end the open views on detach", function()
		-- upvalues: mountGrid (upval), startTracking (upval), ExpectFunction (upval), GameDwellTelemetryModule (upval)
		local MountGridResult, MountGridResult2, MountGridResult3 = mountGrid(true, true)
		local _, StartTrackingResult2 = startTracking(MountGridResult3)
		StartTrackingResult2.attach(function() end, 1)
		StartTrackingResult2.sample({ 1, 2 }, true)
		local EventNames = {}
		
		for _, value in MountGridResult.recorded.telemetry do
			table.insert(EventNames, value.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({ GameDwellTelemetryModule.eventNames.gameDwellStart })
		local ViewUuids: string = assert(assert(MountGridResult.recorded.telemetry[1].data, "telemetry call has data").customFields, "telemetry data has customFields").viewUuids
		StartTrackingResult2.sample({ 2 }, true)
		local EventNames1 = {}
		
		for _, value1 in MountGridResult.recorded.telemetry do
			table.insert(EventNames1, value1.config.eventName)
		end
		ExpectFunction(EventNames1).toEqual({
			GameDwellTelemetryModule.eventNames.gameDwellStart,
			GameDwellTelemetryModule.eventNames.gameDwellEnd
		})
		ExpectFunction(assert(assert(MountGridResult.recorded.telemetry[2].data, "telemetry call has data").customFields, "telemetry data has customFields").endReasons).toBe("notVisible")
		StartTrackingResult2.sample({ 1, 2 }, true)
		local ViewUuids1 = assert(assert(MountGridResult.recorded.telemetry[3].data, "telemetry call has data").customFields, "telemetry data has customFields").viewUuids
		local EventNames2 = {}
		
		for _, value3 in MountGridResult.recorded.telemetry do
			table.insert(EventNames2, value3.config.eventName)
		end
		ExpectFunction(EventNames2[3]).toBe(GameDwellTelemetryModule.eventNames.gameDwellStart)
		local Part = string.split(ViewUuids, ",")[1]
		ExpectFunction((string.find(ViewUuids, ViewUuids1, 1, true))).toBeNil()
		ExpectFunction(assert(assert(MountGridResult.recorded.telemetry[2].data, "telemetry call has data").customFields, "telemetry data has customFields").viewUuids).toBe(Part)
		MountGridResult2()
		local EventNames3 = {}
		
		for _, value2 in MountGridResult.recorded.telemetry do
			table.insert(EventNames3, value2.config.eventName)
		end
		ExpectFunction(EventNames3[#EventNames3]).toBe(GameDwellTelemetryModule.eventNames.gameDwellEnd)
		ExpectFunction(assert(assert(MountGridResult.recorded.telemetry[#EventNames3].data, "telemetry call has data").customFields, "telemetry data has customFields").endReasons).toBe("teardown,teardown")
		ExpectFunction((string.find(assert(assert(MountGridResult.recorded.telemetry[#EventNames3].data, "telemetry call has data").customFields, "telemetry data has customFields").viewUuids, ViewUuids1, 1, true))).never.toBeNil()
	end)
end)
DescribeFunction("CollectionGrid item records", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD read the child grid's items per row once per reader, not per row, WHEN the records are rebuilt with the impressions tag getter present", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, nil, 6)
		local GridResult = MountGridResult3.grid(false)
		local Count = 0
		local ItemsPerRowFunction = GridResult.itemsPerRow
		
		function GridResult.itemsPerRow(p6)
			-- upvalues: Count (ref), ItemsPerRowFunction (copy)
			Count += 1
			
			return ItemsPerRowFunction(p6)
		end
		
		local Copy = table.clone((MountGridResult4(false)))
		Copy.items = table.clone(Copy.items)
		table.remove(Copy.items)
		MountGridResult5(Copy)
		ExpectFunction(#GridResult.listRows(false)).toBeGreaterThan(0)
		ExpectFunction(Count).toBe(2)
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid item nodes", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), startTracking (copy), Count (ref), ExpectFunction (copy)
	ItFunction("SHOULD NOT build the item nodes' inputs again WHEN only a field they do not read changes", function()
		-- upvalues: mountGrid (upval), startTracking (upval), Count (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, nil, 3)
		local StartTrackingResult: () -> () = startTracking(MountGridResult3)
		local Count1 = Count
		ExpectFunction(Count1).toBeGreaterThan(0)
		local Copy = table.clone((MountGridResult4(false)))
		Copy.index = 2
		MountGridResult5(Copy)
		ExpectFunction(Count).toBe(Count1)
		StartTrackingResult()
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid item records, cold build", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy), GetRuntimeHostFunction (copy)
	ItFunction("SHOULD read itemsPerRow 0 times building the records from cold, and NOT rebuild them WHEN itemsPerRow changes", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval), GetRuntimeHostFunction (upval)
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, nil, 6)
		local GridResult = MountGridResult3.grid(false)
		local Count = 0
		local ItemsPerRowFunction = GridResult.itemsPerRow
		
		function GridResult.itemsPerRow(p6)
			-- upvalues: Count (ref), ItemsPerRowFunction (copy)
			Count += 1
			
			return ItemsPerRowFunction(p6)
		end
		
		local ItemRecordsResult = GridResult.itemRecords(false)
		ExpectFunction(ItemRecordsResult.count).toBe(6)
		ExpectFunction(Count).toBe(0)
		local ItemsPerRowResult = ItemsPerRowFunction(false)
		GetRuntimeHostFunction().getDisplayStore().setViewportSize(Vector2.new(300, 600))
		ExpectFunction(ItemsPerRowFunction(false)).never.toBe(ItemsPerRowResult)
		ExpectFunction(GridResult.itemRecords(false)).toBe(ItemRecordsResult)
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid reveal config", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD reach the child grid WHEN only the start row changes", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, {
			initialFeedVisibleRows = 3,
			startRow = 1,
			visibleRowsPerReveal = 1,
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			},
			entryLayout = { setOccupiedRows = function() end }
		}, 40)
		
		local function _(): number
			-- upvalues: MountGridResult3 (copy)
			local Count = 0
			
			for _, value in MountGridResult3.grid(false).listRows(false) do
				if value.kind == "band" then
					Count += 1
				end
			end
			return Count
		end
		
		local Count = 0
		
		for _, value in MountGridResult3.grid(false).listRows(false) do
			if value.kind == "band" then
				Count += 1
			end
		end
		local Copy = table.clone((MountGridResult4(false)))
		Copy.startRow = 3
		MountGridResult5(Copy)
		local Count1 = 0
		
		for _, value1 in MountGridResult3.grid(false).listRows(false) do
			if value1.kind == "band" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBeLessThan(Count)
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid dwell across a row recycle", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy), List (copy), GameDwellTelemetryModule (copy)
	ItFunction("SHOULD keep the open dwell view WHEN one band's View unmounts while another stays bound", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval), List (upval), GameDwellTelemetryModule (upval)
		local MountGridResult, MountGridResult2, MountGridResult3 = mountGrid(true, true, {
			initialFeedVisibleRows = 1,
			startRow = 1,
			visibleRowsPerReveal = 1,
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			},
			entryLayout = { setOccupiedRows = function() end }
		}, 40)
		local GridResult = MountGridResult3.grid(false)
		GridResult.onRevealMore(false)
		local List1 = {}
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				table.insert(List1, (GridResult.onMountBand(value.key, true)))
			end
		end
		ExpectFunction(#List1).toBeGreaterThan(1)
		local Entry = List[#List]
		local VisibilityObserver = Entry.getVisibilityObserver(false)
		VisibilityObserver.attach(function() end, 1)
		VisibilityObserver.sample({ 1 }, true)
		local EventNames = {}
		
		for _, value1 in MountGridResult.recorded.telemetry do
			table.insert(EventNames, value1.config.eventName)
		end
		ExpectFunction(EventNames).toEqual({ GameDwellTelemetryModule.eventNames.gameDwellStart })
		List1[1]()
		ExpectFunction(Entry.isStopped).toBe(false)
		local EventNames1 = {}
		
		for _, value2 in MountGridResult.recorded.telemetry do
			table.insert(EventNames1, value2.config.eventName)
		end
		ExpectFunction(EventNames1).toEqual({ GameDwellTelemetryModule.eventNames.gameDwellStart })
		
		for i = 2, #List1 do
			List1[i]()
		end
		ExpectFunction(Entry.isStopped).toBe(false)
		MountGridResult2()
		ExpectFunction(Entry.isStopped).toBe(true)
	end)
end)
DescribeFunction("CollectionGrid List-mode impressions", function()
	-- upvalues: ItFunction (copy), List (copy), mountGrid (copy), ExpectFunction (copy), startTracking (copy)
	ItFunction("SHOULD track impressions from the grid's creation until the grid detaches", function()
		-- upvalues: List (upval), mountGrid (upval), ExpectFunction (upval), startTracking (upval)
		local CountList = #List
		local _, MountGridResult2, MountGridResult3 = mountGrid(true, true)
		local Entry = List[#List]
		ExpectFunction(#List).toBe(CountList + 1)
		local StartTrackingResult: () -> () = startTracking(MountGridResult3)
		ExpectFunction(Entry.isStopped).toBe(false)
		StartTrackingResult()
		ExpectFunction(Entry.isStopped).toBe(false)
		ExpectFunction(#List).toBe(CountList + 1)
		MountGridResult2()
		ExpectFunction(Entry.isStopped).toBe(true)
	end)
end)

local function sduiNode(ComponentType)
	-- upvalues: CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy)
	return ChildNodeFunction(CreateViewModelParentModule(), (SignalsModule.createSignal({
		config = {
			componentType = ComponentType,
			props = {},
			analyticsContext = { setLocalAnalyticsData = function() end }
		},
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		},
		debugName = ComponentType
	})))(false)
end

DescribeFunction("CollectionGrid List rows", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), sduiNode (copy), ExpectFunction (copy), SignalsExperimentalModule (copy), GetRuntimeHostFunction (copy)
	ItFunction("SHOULD estimate the header row at the height its header node's ViewModel estimates", function()
		-- upvalues: mountGrid (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), sduiNode (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false)
		GetSduiNodeDefinitionsModule().register("EstimatingHeader", function()
			-- upvalues: InputsMappingFunction (upval)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "EstimatingHeader",
						viewModel = function()
							return {
								estimatedListHeight = function(): number
									return 37
								end
							}
						end
					},
					estimatedListHeight = function(p6)
						return p6.estimatedListHeight()
					end,
					inputs = function()
						return {}
					end
				})
			}
		end)
		local Copy = table.clone(MountGridResult4(false))
		Copy.headerComponent = sduiNode("EstimatingHeader")
		MountGridResult5(Copy)
		local v2 = nil
		
		for _, value in MountGridResult3.grid(false).listRows(false) do
			if value.kind == "header" then
				v2 = value
			end
		end
		MountGridResult2()
		ExpectFunction(v2).never.toBeNil()
		ExpectFunction(v2.estimatedHeight).toBe(37)
	end)
	ItFunction("SHOULD give the header and show-more rows larger estimates at a larger text size", function()
		-- upvalues: mountGrid (upval), sduiNode (upval), SignalsExperimentalModule (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval)
		local function estimates(Callback)
			local EstimatedHeights = {}
			
			for _, value in Callback() do
				if value.kind ~= "band" then
					EstimatedHeights[value.kind] = value.estimatedHeight
				end
			end
			return EstimatedHeights
		end
		
		for _ = 1, 50 do
			local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, {
				initialFeedVisibleRows = 1,
				startRow = 1,
				visibleRowsPerReveal = 1,
				revealRowsComponent = {
					componentType = "DwellProbe",
					props = {},
					analyticsContext = {}
				},
				entryLayout = { setOccupiedRows = function() end }
			}, 40)
			local Copy = table.clone(MountGridResult4(false))
			Copy.headerComponent = sduiNode("DwellProbe")
			MountGridResult5(Copy)
			
			local function v127()
				-- upvalues: MountGridResult3 (copy)
				return MountGridResult3.grid(false).listRows(false)
			end
			
			local EstimatesResult = estimates(v127)
			SignalsExperimentalModule.batch(function()
				-- upvalues: GetRuntimeHostFunction (upval)
				GetRuntimeHostFunction().getDisplayStore().setTextSizeOffset(8)
			end)
			local EstimatesResult1 = estimates(v127)
			MountGridResult2()
			ExpectFunction(EstimatesResult.header).never.toBeNil()
			ExpectFunction(EstimatesResult.showMore).never.toBeNil()
			ExpectFunction(EstimatesResult1.header).toBeGreaterThan(EstimatesResult.header)
			ExpectFunction(EstimatesResult1.showMore).toBeGreaterThan(EstimatesResult.showMore)
		end
	end)
end)
DescribeFunction("CollectionGrid tile stacking", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD stack each tile above the ones after it", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, nil, 3)
		local ItemRecordsResult = MountGridResult3.grid(false).itemRecords(false)
		local ZIndex = ItemRecordsResult.at(1).zIndex
		local ZIndex1 = ItemRecordsResult.at(2).zIndex
		local ZIndex2 = ItemRecordsResult.at(3).zIndex
		MountGridResult2()
		ExpectFunction(ZIndex).toBeGreaterThan(ZIndex1)
		ExpectFunction(ZIndex1).toBeGreaterThan(ZIndex2)
	end)
end)
DescribeFunction("CollectionGrid reveal rows", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD NOT reveal rows WHEN the entry has no layout output (lua-apps mounts reveal only where its feed takes the rows)", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, {
			initialFeedVisibleRows = 1,
			startRow = 1,
			visibleRowsPerReveal = 1,
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			}
		}, 40)
		local HasMoreRows = MountGridResult3.grid(false).hasMoreRows(false)
		local RevealMoreButtonResult = MountGridResult3.revealMoreButton(false)
		MountGridResult2()
		ExpectFunction(HasMoreRows).toBe(false)
		ExpectFunction(RevealMoreButtonResult).toBeNil()
	end)
end)
DescribeFunction("CollectionGrid reveal report", function()
	-- upvalues: mountGrid (copy), ItFunction (copy), ExpectFunction (copy)
	local RevealRowsComponent = {
		componentType = "DwellProbe",
		props = {},
		analyticsContext = {}
	}
	
	local function mountReporting(p6)
		-- upvalues: RevealRowsComponent (copy), mountGrid (upval)
		local List = {}
		local config = {
			entryLayout = {
				setOccupiedRows = function(p7)
					-- upvalues: List (copy)
					table.insert(List, if p7 == nil then "nil" else p7)
				end
			}
		}
		
		if p6 then
			config.revealRowsComponent = RevealRowsComponent
			config.initialFeedVisibleRows = 1
			config.startRow = 1
			config.visibleRowsPerReveal = 1
		end
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, config, 40)
		
		return List, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5
	end
	
	ItFunction("SHOULD report the shown rows once a band is bound and nil once on detach WHEN reveal is configured", function()
		-- upvalues: mountReporting (copy), ExpectFunction (upval)
		local MountReportingResult, MountReportingResult2, MountReportingResult3 = mountReporting(true)
		ExpectFunction(#MountReportingResult).toBe(0)
		local GridResult = MountReportingResult3.grid(false)
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				GridResult.onMountBand(value.key, true)
				break
			end
		end
		ExpectFunction(MountReportingResult[#MountReportingResult]).toBe(GridResult.shownRowCount(false))
		MountReportingResult2()
		ExpectFunction(MountReportingResult[#MountReportingResult]).toBe("nil")
		local Total = 0
		
		for _, value1 in MountReportingResult do
			Total += if value1 == "nil" then 1 else 0
		end
		ExpectFunction(Total).toBe(1)
	end)
	ItFunction("SHOULD NOT report nil WHEN an unrelated input changes while reveal stays configured", function()
		-- upvalues: mountReporting (copy), ExpectFunction (upval)
		local MountReportingResult, MountReportingResult2, MountReportingResult3, MountReportingResult4, MountReportingResult5 = mountReporting(true)
		local GridResult = MountReportingResult3.grid(false)
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				GridResult.onMountBand(value.key, true)
				break
			end
		end
		local Copy = table.clone((MountReportingResult4(false)))
		Copy.testId = "other"
		MountReportingResult5(Copy)
		
		for _, value1 in MountReportingResult do
			ExpectFunction(value1).never.toBe("nil")
		end
		MountReportingResult2()
	end)
	ItFunction("SHOULD report nothing WHEN reveal is not configured", function()
		-- upvalues: mountReporting (copy), ExpectFunction (upval)
		local MountReportingResult, MountReportingResult2, MountReportingResult3 = mountReporting(false)
		local GridResult = MountReportingResult3.grid(false)
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				GridResult.onMountBand(value.key, true)
			end
		end
		MountReportingResult2()
		ExpectFunction(#MountReportingResult).toBe(0)
	end)
end)
DescribeFunction("CollectionGrid reveal focus", function()
	-- upvalues: mountGrid (copy), GetFocusManagerFunction (copy), DeliverSignalsModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function mountFocus()
		-- upvalues: mountGrid (upval), GetFocusManagerFunction (upval), DeliverSignalsModule (upval)
		local _, MountGridResult2, MountGridResult3, MountGridResult4, MountGridResult5 = mountGrid(false, nil, {
			initialFeedVisibleRows = 1,
			startRow = 1,
			visibleRowsPerReveal = 1,
			entryLayout = { setOccupiedRows = function() end },
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			}
		}, 40)
		local Service = GetFocusManagerFunction().service
		local List = {}
		local Count = 0
		local RegisterFocusBehavior = Service.registerFocusBehavior
		local DeregisterFocusBehavior = Service.deregisterFocusBehavior
		
		function Service:registerFocusBehavior(Frame, Behavior)
			-- upvalues: List (copy)
			table.insert(List, { frame = Frame, behavior = Behavior })
		end
		
		function Service.deregisterFocusBehavior()
			-- upvalues: Count (ref)
			Count += 1
		end
		
		local Frame = Instance.new("Frame")
		local GridResult = MountGridResult3.grid(false)
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				GridResult.onMountBand(value.key, true)
				break
			end
		end
		GridResult.containerRef(false)(Frame)
		DeliverSignalsModule()
		
		return List, function()
			-- upvalues: Count (ref)
			return Count
		end, Frame, function()
			-- upvalues: MountGridResult2 (copy), Service (copy), RegisterFocusBehavior (copy), DeregisterFocusBehavior (copy)
			MountGridResult2()
			Service.registerFocusBehavior = RegisterFocusBehavior
			Service.deregisterFocusBehavior = DeregisterFocusBehavior
		end, function()
			-- upvalues: MountGridResult4 (copy), MountGridResult5 (copy), DeliverSignalsModule (upval)
			local Copy = table.clone(MountGridResult4(false))
			Copy.layoutOrder = 5
			MountGridResult5(Copy)
			DeliverSignalsModule()
		end
	end
	
	ItFunction("SHOULD register one behavior on the container and release it on detach WHEN reveal is configured", function()
		-- upvalues: mountFocus (copy), ExpectFunction (upval)
		local MountFocusResult, MountFocusResult2, MountFocusResult3, MountFocusResult4 = mountFocus()
		ExpectFunction(#MountFocusResult).toBe(1)
		ExpectFunction(MountFocusResult[1].frame).toBe(MountFocusResult3)
		ExpectFunction(MountFocusResult2()).toBe(0)
		MountFocusResult4()
		ExpectFunction(MountFocusResult2()).toBe(1)
	end)
	ItFunction("SHOULD send a selection returning to the grid to the tile that last held it, kept after the selection left", function()
		-- upvalues: mountFocus (copy), ExpectFunction (upval)
		local MountFocusResult, _, MountFocusResult3, MountFocusResult4 = mountFocus()
		local Frame = Instance.new("Frame")
		Frame.Parent = MountFocusResult3
		local Behavior = MountFocusResult[1].behavior
		ExpectFunction(Behavior.getTargets()).toEqual({})
		Behavior.onDescendantFocusChanged(Frame)
		Behavior.onDescendantFocusChanged(nil)
		ExpectFunction(Behavior.getTargets()).toEqual({ Frame })
		MountFocusResult4()
	end)
	ItFunction("SHOULD keep the behavior and its remembered tile WHEN an input the reveal does not read changes", function()
		-- upvalues: mountFocus (copy), ExpectFunction (upval)
		local MountFocusResult, MountFocusResult2, MountFocusResult3, MountFocusResult4, MountFocusResult5 = mountFocus()
		local Frame = Instance.new("Frame")
		Frame.Parent = MountFocusResult3
		MountFocusResult[1].behavior.onDescendantFocusChanged(Frame)
		MountFocusResult5()
		ExpectFunction(#MountFocusResult).toBe(1)
		ExpectFunction(MountFocusResult2()).toBe(0)
		ExpectFunction(MountFocusResult[1].behavior.getTargets()).toEqual({ Frame })
		MountFocusResult4()
	end)
	ItFunction("SHOULD NOT send a selection to a remembered tile that left the grid", function()
		-- upvalues: mountFocus (copy), ExpectFunction (upval)
		local MountFocusResult, _, MountFocusResult3, MountFocusResult4 = mountFocus()
		local Frame = Instance.new("Frame")
		Frame.Parent = MountFocusResult3
		local Behavior = MountFocusResult[1].behavior
		Behavior.onDescendantFocusChanged(Frame)
		Frame.Parent = nil
		ExpectFunction(Behavior.getTargets()).toEqual({})
		MountFocusResult4()
	end)
end)
DescribeFunction("CollectionGrid reveal focus target", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD focus the nearest tile that has a node WHEN the last cell before the reveal is blank", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local Items = {}
		
		for i = 1, 40 do
			table.insert(Items, if i == 1 then {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			} else { isBlank = true, props = {}, analyticsContext = {} })
		end
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, {
			initialFeedVisibleRows = 1,
			startRow = 1,
			visibleRowsPerReveal = 1,
			items = Items,
			entryLayout = { setOccupiedRows = function() end },
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			}
		}, 40)
		local GridResult = MountGridResult3.grid(false)
		
		for _, value in GridResult.listRows(false) do
			if value.kind == "band" then
				GridResult.onMountBand(value.key, true)
				break
			end
		end
		GridResult.onRevealMore(true)
		ExpectFunction(GridResult.focusTarget(false)).toBe("1")
		MountGridResult2()
	end)
end)
DescribeFunction("CollectionGrid reveal cost", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD build no reveal nodes WHEN no reveal is configured", function()
		-- upvalues: CountNodesModule (upval), mountGrid (upval), ExpectFunction (upval)
		local RevealRowsComponent = {
			componentType = "DwellProbe",
			props = {},
			analyticsContext = {}
		}
		local Callback: () -> () = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: mountGrid (upval), Callback (ref)
			local _, MountGridResult2 = mountGrid(false, nil, nil, 6)
			Callback = MountGridResult2
		end)
		
		if Callback then
			Callback()
		end
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: mountGrid (upval), RevealRowsComponent (copy), Callback (ref)
			local _, MountGridResult2 = mountGrid(false, nil, {
				initialFeedVisibleRows = 3,
				visibleRowsPerReveal = 1,
				revealRowsComponent = RevealRowsComponent,
				entryLayout = { setOccupiedRows = function() end }
			}, 6)
			Callback = MountGridResult2
		end)
		
		if Callback then
			Callback()
		end
		ExpectFunction(CountNodesModuleResult1.signals).toBeGreaterThan(CountNodesModuleResult.signals)
		ExpectFunction(CountNodesModuleResult1.computeds).toBeGreaterThan(CountNodesModuleResult.computeds)
		ExpectFunction(CountNodesModuleResult1.effects).toBeGreaterThan(CountNodesModuleResult.effects)
	end)
end)
DescribeFunction("CollectionGrid node budget", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD build the grid's own nodes for an empty grid, with a reveal only when configured (finding E9)", function()
		-- upvalues: CountOwnNodesModule (upval), mountGrid (upval), ExpectFunction (upval)
		local function _(p6)
			-- upvalues: CountOwnNodesModule (upval), mountGrid (upval)
			local Callback: () -> () = nil
			local CountOwnNodesModuleResult = CountOwnNodesModule(function(p7)
				-- upvalues: mountGrid (upval), p6 (copy), Callback (ref)
				local v3 = nil
				local _, MountGridResult2 = mountGrid(false, nil, p6, 0, p7, function(Callback)
					-- upvalues: v3 (ref), p7 (copy)
					v3 = function()
						-- upvalues: Callback (copy), p7 (upval)
						local CallbackResult = Callback()
						
						if not p7 then
							CallbackResult.grid(false)
						end
					end
				end)
				Callback = MountGridResult2
				
				return v3
			end)
			
			if Callback then
				Callback()
			end
			return CountOwnNodesModuleResult
		end
		
		local Callback: () -> () = nil
		local v3 = nil
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p6)
			-- upvalues: mountGrid (upval), v3 (copy), Callback (ref)
			local v4 = nil
			local _, MountGridResult2 = mountGrid(false, nil, v3, 0, p6, function(Callback)
				-- upvalues: v4 (ref), p6 (copy)
				v4 = function()
					-- upvalues: Callback (copy), p6 (upval)
					local CallbackResult = Callback()
					
					if not p6 then
						CallbackResult.grid(false)
					end
				end
			end)
			Callback = MountGridResult2
			
			return v4
		end)
		
		if Callback then
			Callback()
		end
		local config = {
			initialFeedVisibleRows = 3,
			visibleRowsPerReveal = 1,
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			},
			entryLayout = { setOccupiedRows = function() end }
		}
		local Callback1: () -> () = nil
		local CountOwnNodesModuleResult1 = CountOwnNodesModule(function(p6)
			-- upvalues: mountGrid (upval), config (copy), Callback1 (ref)
			local v4 = nil
			local _, MountGridResult2 = mountGrid(false, nil, config, 0, p6, function(Callback)
				-- upvalues: v4 (ref), p6 (copy)
				v4 = function()
					-- upvalues: Callback (copy), p6 (upval)
					local CallbackResult = Callback()
					
					if not p6 then
						CallbackResult.grid(false)
					end
				end
			end)
			Callback1 = MountGridResult2
			
			return v4
		end)
		
		if Callback1 then
			Callback1()
		end
		ExpectFunction({
			CountOwnNodesModuleResult.signals,
			CountOwnNodesModuleResult.computeds,
			CountOwnNodesModuleResult.effects
		}).toEqual({ 11, 33, 8 })
		ExpectFunction({
			CountOwnNodesModuleResult1.signals,
			CountOwnNodesModuleResult1.computeds,
			CountOwnNodesModuleResult1.effects
		}).toEqual({ 19, 37, 15 })
		ExpectFunction(CountOwnNodesModuleResult1.signals).toBeGreaterThan(CountOwnNodesModuleResult.signals)
		ExpectFunction(CountOwnNodesModuleResult1.computeds).toBeGreaterThan(CountOwnNodesModuleResult.computeds)
		ExpectFunction(CountOwnNodesModuleResult1.effects).toBeGreaterThan(CountOwnNodesModuleResult.effects)
	end)
end)
DescribeFunction("CollectionGrid in a pool section", function()
	-- upvalues: ItFunction (copy), SduiPoolStoreModule (copy), SignalsModule (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD place the next section's startRow from the rows the grid reports it shows", function()
		-- upvalues: SduiPoolStoreModule (upval), SignalsModule (upval), mountGrid (upval), ExpectFunction (upval)
		local GridPoolPlacementTestSduiPoolStore = SduiPoolStoreModule.getSduiPoolStore("gridPoolPlacementTest")
		GridPoolPlacementTestSduiPoolStore.setSections({
			{ sectionId = "grid", poolId = "pool", numberOfRows = -1 },
			{ sectionId = "next", numberOfRows = 1 }
		})
		local config = {
			startRowGetter = GridPoolPlacementTestSduiPoolStore.getSectionStartRow("grid"),
			entryLayout = GridPoolPlacementTestSduiPoolStore.getSectionLayoutOutput("grid")
		}
		local config1 = {
			startRowGetter = GridPoolPlacementTestSduiPoolStore.getSectionStartRow("next")
		}
		local GetItemsPerRow = {}
		
		for _, value in {
			"XSmall",
			"Small",
			"Medium",
			"Large",
			"XLarge"
		} do
			GetItemsPerRow[value] = SignalsModule.createSignal(2)
		end
		GridPoolPlacementTestSduiPoolStore.setLayoutStore({ getItemsPerRow = GetItemsPerRow })
		local Items = {}
		
		for i = 1, 40 do
			table.insert(Items, { id = `g{i}` })
		end
		GridPoolPlacementTestSduiPoolStore.setPools({ pool = { collectionItemSize = "Small", items = Items } })
		local StartRowGetterResult: number = config.startRowGetter(false)
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, {
			initialFeedVisibleRows = 2,
			visibleRowsPerReveal = 1,
			revealRowsComponent = {
				componentType = "DwellProbe",
				props = {},
				analyticsContext = {}
			},
			entryLayout = config.entryLayout,
			startRow = StartRowGetterResult
		}, 40)
		local GridResult = MountGridResult3.grid(false)
		
		for _, value1 in GridResult.listRows(false) do
			if value1.kind == "band" then
				GridResult.onMountBand(value1.key, true)
				break
			end
		end
		local ShownRowCountResult: number = GridResult.shownRowCount(false)
		ExpectFunction(ShownRowCountResult).toBeGreaterThan(0)
		ExpectFunction(config1.startRowGetter(false)).toBe(StartRowGetterResult + ShownRowCountResult)
		MountGridResult2()
		ExpectFunction(config1.startRowGetter(false)).toBe(StartRowGetterResult + 20)
	end)
end)
DescribeFunction("CollectionGrid layout inputs", function()
	-- upvalues: ItFunction (copy), mountGrid (copy), ExpectFunction (copy)
	ItFunction("SHOULD hand the grid its layout order", function()
		-- upvalues: mountGrid (upval), ExpectFunction (upval)
		local _, MountGridResult2, MountGridResult3 = mountGrid(false, nil, { layoutOrder = 4 })
		ExpectFunction(MountGridResult3.grid(false).LayoutOrder(false)).toBe(4)
		MountGridResult2()
	end)
end)