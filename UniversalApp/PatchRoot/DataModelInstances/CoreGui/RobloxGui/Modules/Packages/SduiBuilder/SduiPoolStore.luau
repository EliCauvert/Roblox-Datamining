local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SignalsModule = require(Parent.Signals)
local HostScopeModule = require(Parent.Host.HostScope)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local ProcessOneGridFunction = require(Parent.CollectionLayout.calculateSpanAwareGrids).processOneGrid
local PoolItemHooksModule = require(SduiBuilder.PoolItemHooks)
local SduiPoolStoreLayoutModule = require(SduiBuilder.SduiPoolStoreLayout)
local MakePoolGetSpanConfigFunction = SduiPoolStoreLayoutModule.makePoolGetSpanConfig
local LayoutToCellsFunction = SduiPoolStoreLayoutModule.layoutToCells
local CellsEqual = SduiPoolStoreLayoutModule.cellsEqual
local EMPTYCELLS = SduiPoolStoreLayoutModule.EMPTY_CELLS
local SduiBuilderPoolStores = HostScopeModule.declare("SduiBuilder.poolStores", function()
	return (setmetatable({}, { __mode = "v" }))
end)
local Frozen = table.freeze({})

local function noSpanConfig()
	return nil
end

local function sectionConfigsEqual(p1, p2): boolean
	return p1 == p2 or p1 ~= nil and p2 ~= nil and (p1.poolId == p2.poolId and (p1.numberOfRows == p2.numberOfRows and (p1.isNotAdvancingStartRow == p2.isNotAdvancingStartRow and (p1.entryCollectionItemSize == p2.entryCollectionItemSize and (p1.templateCollectionItemSize == p2.templateCollectionItemSize and p1.previousSectionInPoolId == p2.previousSectionInPoolId)))) and p1.previousSectionId == p2.previousSectionId)
end

local function _(p1, p2, p3)
	local CollectionItemSize = p2.collectionItemSize
	
	if typeof(CollectionItemSize) == "string" and p1.getItemsPerRow[CollectionItemSize] ~= nil then
		return CollectionItemSize
	end
	local EntryCollectionItemSize = p3.entryCollectionItemSize
	
	if typeof(EntryCollectionItemSize) == "string" and p1.getItemsPerRow[EntryCollectionItemSize] ~= nil then
		return EntryCollectionItemSize
	else
		local TemplateCollectionItemSize = p3.templateCollectionItemSize
		
		return if typeof(TemplateCollectionItemSize) == "string" and p1.getItemsPerRow[TemplateCollectionItemSize] ~= nil then TemplateCollectionItemSize else "Medium"
	end
end

local function createSduiPoolStore(p1)
	-- upvalues: SignalsModule (copy), sectionConfigsEqual (copy), GetMainCollectionLayoutStoreModule (copy), Frozen (copy), EMPTYCELLS (copy), MakePoolGetSpanConfigFunction (copy), noSpanConfig (copy), ProcessOneGridFunction (copy), LayoutToCellsFunction (copy), PoolItemHooksModule (copy), CellsEqual (copy)
	local t = {}
	local t1 = {}
	local t2 = {}
	local t3 = {}
	local t4 = {}
	local t5 = {}
	local t6 = {}
	local t7 = {}
	local t8 = {}
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local function _(Key)
		-- upvalues: t (copy), SignalsModule (upval)
		local Entry = t[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			t[Key] = Entry
		end
		return Entry
	end
	
	local _ = function(Key)
		-- upvalues: t1 (copy), SignalsModule (upval), sectionConfigsEqual (upval)
		local Entry = t1[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
			Entry = { get = Signal, set = Signal2 }
			t1[Key] = Entry
		end
		return Entry
	end
	
	local _ = function(Key)
		-- upvalues: t2 (copy), SignalsModule (upval)
		local Entry = t2[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			t2[Key] = Entry
		end
		return Entry
	end
	
	local _ = nil
	
	local function v33(Key)
		-- upvalues: t3 (copy), SignalsModule (upval), t1 (copy), sectionConfigsEqual (upval), t (copy), Signal (copy), GetMainCollectionLayoutStoreModule (upval), Frozen (upval), v33 (ref), EMPTYCELLS (upval), MakePoolGetSpanConfigFunction (upval), noSpanConfig (upval), ProcessOneGridFunction (upval), LayoutToCellsFunction (upval), PoolItemHooksModule (upval), p1 (copy)
		local Entry = t3[Key]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), t (upval), Signal (upval), GetMainCollectionLayoutStoreModule (upval), Frozen (upval), v33 (upval), EMPTYCELLS (upval), MakePoolGetSpanConfigFunction (upval), noSpanConfig (upval), ProcessOneGridFunction (upval), LayoutToCellsFunction (upval), PoolItemHooksModule (upval), p1 (upval)
				local Entry = t1[Key]
				
				if Entry == nil then
					local Signal1, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
					Entry = { get = Signal1, set = Signal2 }
					t1[Key] = Entry
				end
				local GetResult = Entry.get(p2)
				
				if GetResult == nil or GetResult.poolId == nil then
					return nil
				end
				local PoolId = GetResult.poolId
				local Entry1 = t[PoolId]
				
				if Entry1 == nil then
					local Signal3, Signal2_1 = SignalsModule.createSignal(nil)
					Entry1 = { get = Signal3, set = Signal2_1 }
					t[PoolId] = Entry1
				end
				local GetResult1 = Entry1.get(p2)
				
				if GetResult1 == nil or #GetResult1.items == 0 then
					return nil
				end
				local SignalResult = Signal(p2) or GetMainCollectionLayoutStoreModule()
				local CollectionItemSize = GetResult1.collectionItemSize
				local Medium = nil
				
				if typeof(CollectionItemSize) == "string" and SignalResult.getItemsPerRow[CollectionItemSize] ~= nil then
					Medium = CollectionItemSize
				else
					local EntryCollectionItemSize = GetResult.entryCollectionItemSize
					
					if typeof(EntryCollectionItemSize) == "string" and SignalResult.getItemsPerRow[EntryCollectionItemSize] ~= nil then
						Medium = EntryCollectionItemSize
					else
						local TemplateCollectionItemSize = GetResult.templateCollectionItemSize
						Medium = if typeof(TemplateCollectionItemSize) == "string" and SignalResult.getItemsPerRow[TemplateCollectionItemSize] ~= nil then TemplateCollectionItemSize else "Medium"
					end
				end
				local v1: number = SignalResult.getItemsPerRow[Medium](p2)
				
				if v1 <= 0 then
					return nil
				end
				local NextStartIndex = 1
				local PendingSpanTiles = Frozen
				
				if GetResult.previousSectionInPoolId ~= nil then
					local v2 = v33(GetResult.previousSectionInPoolId)(p2)
					
					if v2 == nil then
						return nil
					end
					NextStartIndex = v2.nextStartIndex
					PendingSpanTiles = v2.pendingSpanTiles
				end
				local NumberOfRows = GetResult.numberOfRows
				
				if NumberOfRows <= 0 then
					NumberOfRows = 1e999
				end
				if GetResult1.layouts == nil and #PendingSpanTiles == 0 then
					local Largest = math.max(0, #GetResult1.items - NextStartIndex + 1)
					local Smallest = math.min(if NumberOfRows == 1e999 then Largest else NumberOfRows * v1, Largest)
					
					if Smallest == 0 then
						return {
							actualRowCount = 0,
							cells = EMPTYCELLS,
							nextStartIndex = NextStartIndex,
							pendingSpanTiles = Frozen
						}
					end
					local Ceiled = math.ceil(Smallest / v1)
					local Cells = {}
					
					for i1 = 0, Smallest - 1 do
						local NewNextStartIndex = NextStartIndex + i1
						Cells[i1 + 1] = {
							item = GetResult1.items[NewNextStartIndex],
							realIndex = NewNextStartIndex
						}
					end
					for i2 = Smallest + 1, Ceiled * v1 do
						Cells[i2] = {}
					end
					return {
						cells = Cells,
						actualRowCount = Ceiled,
						nextStartIndex = NextStartIndex + Smallest,
						pendingSpanTiles = Frozen
					}
				else
					local ProcessOneGridResult = ProcessOneGridFunction(GetResult1.items, NextStartIndex, PendingSpanTiles, v1, NumberOfRows, if GetResult1.layouts == nil then noSpanConfig else MakePoolGetSpanConfigFunction(GetResult1.layouts))
					local LayoutToCellsResult, LayoutToCellsResult2 = LayoutToCellsFunction(ProcessOneGridResult.layout, v1, GetResult1.items, GetResult1.layouts)
					PoolItemHooksModule.notifyPlaced(GetResult1.tracked, LayoutToCellsResult, v1, p1)
					local Flag = false
					
					for i, value in t1 do
						if i ~= Key then
							local GetResult2 = value.get(false)
							
							if GetResult2 and GetResult2.previousSectionInPoolId == Key then
								Flag = true
								break
							end
						end
					end
					if not Flag then
						local Tracked = GetResult1.tracked
						
						if Tracked ~= nil then
							for _, pendingSpanTile in ProcessOneGridResult.pendingSpanTiles do
								PoolItemHooksModule.notifySkipped(Tracked, pendingSpanTile.index, GetResult1.items[pendingSpanTile.index], p1)
							end
							local t9 = {}
							
							for _, value1 in LayoutToCellsResult do
								if value1.realIndex ~= nil then
									t9[value1.realIndex] = true
								end
							end
							for i3 = ProcessOneGridResult.nextStartIndex, #GetResult1.items do
								if not t9[i3] then
									PoolItemHooksModule.notifySkipped(Tracked, i3, GetResult1.items[i3], p1)
								end
							end
						end
					end
					return {
						cells = LayoutToCellsResult,
						actualRowCount = LayoutToCellsResult2,
						nextStartIndex = ProcessOneGridResult.nextStartIndex,
						pendingSpanTiles = ProcessOneGridResult.pendingSpanTiles
					}
				end
			end)
			t3[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	local _ = function(Key)
		-- upvalues: t5 (copy), SignalsModule (upval), t4 (copy), t1 (copy), sectionConfigsEqual (upval), v33 (ref), t9 (copy)
		local Entry = t5[Key]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p3): number
				-- upvalues: Key (copy), t4 (upval), SignalsModule (upval), t1 (upval), sectionConfigsEqual (upval), v33 (upval), t9 (upval)
				local v3 = t4[Key]
				local Callback = nil
				
				if v3 == nil then
					local Computed = SignalsModule.createComputed(function(p4)
						-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v33 (upval)
						local v4 = t1[Key]
						
						if v4 == nil then
							local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
							v4 = { get = Signal, set = Signal2 }
							t1[Key] = v4
						end
						local GetResult = v4.get(p4)
						
						if GetResult == nil then
							return 0
						elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
							return GetResult.numberOfRows
						else
							local v5 = v33(Key)(p4)
							
							return if v5 == nil then 0 else v5.actualRowCount
						end
					end)
					t4[Key] = Computed
					Callback = Computed
				else
					Callback = v3
				end
				local CallbackResult: number = Callback(p3)
				local v4 = t9[Key]
				
				if v4 == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					v4 = { get = Signal, set = Signal2 }
					t9[Key] = v4
				end
				local GetResult: number = v4.get(p3)
				
				return if GetResult == nil then CallbackResult else math.min(math.max(math.floor(GetResult), 0), CallbackResult)
			end)
			t5[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	local _ = nil
	
	local function GetSectionStartRow(Key)
		-- upvalues: t7 (copy), SignalsModule (upval), t1 (copy), sectionConfigsEqual (upval), GetSectionStartRow (ref), t5 (copy), t4 (copy), v33 (ref), t9 (copy)
		local Entry = t7[Key]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p3): number
				-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), GetSectionStartRow (upval), t5 (upval), t4 (upval), v33 (upval), t9 (upval)
				local Entry = t1[Key]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
					Entry = { get = Signal, set = Signal2 }
					t1[Key] = Entry
				end
				local GetResult = Entry.get(p3)
				
				if GetResult == nil or GetResult.previousSectionId == nil then
					return 1
				end
				local v3: number = GetSectionStartRow(GetResult.previousSectionId)(p3)
				local PreviousSectionId = GetResult.previousSectionId
				local Entry1 = t1[PreviousSectionId]
				
				if Entry1 == nil then
					local Signal1, Signal2_1 = SignalsModule.createSignal(nil, sectionConfigsEqual)
					Entry1 = { get = Signal1, set = Signal2_1 }
					t1[PreviousSectionId] = Entry1
				end
				local GetResult1 = Entry1.get(p3)
				local v4 = nil
				
				if GetResult1 == nil or not GetResult1.isNotAdvancingStartRow then
					local PreviousSectionId1 = GetResult.previousSectionId
					local Entry2 = t5[PreviousSectionId1]
					local Callback = nil
					
					if Entry2 == nil then
						local Computed = SignalsModule.createComputed(function(p4): number
							-- upvalues: PreviousSectionId1 (copy), t4 (upval), SignalsModule (upval), t1 (upval), sectionConfigsEqual (upval), v33 (upval), t9 (upval)
							local v5 = t4[PreviousSectionId1]
							local Callback = nil
							
							if v5 == nil then
								local Computed = SignalsModule.createComputed(function(p5)
									-- upvalues: PreviousSectionId1 (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v33 (upval)
									local v6 = t1[PreviousSectionId1]
									
									if v6 == nil then
										local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
										v6 = { get = Signal, set = Signal2 }
										t1[PreviousSectionId1] = v6
									end
									local GetResult = v6.get(p5)
									
									if GetResult == nil then
										return 0
									elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
										return GetResult.numberOfRows
									else
										local v7 = v33(PreviousSectionId1)(p5)
										
										return if v7 == nil then 0 else v7.actualRowCount
									end
								end)
								t4[PreviousSectionId1] = Computed
								Callback = Computed
							else
								Callback = v5
							end
							local CallbackResult: number = Callback(p4)
							local v6 = t9[PreviousSectionId1]
							
							if v6 == nil then
								local Signal, Signal2 = SignalsModule.createSignal(nil)
								v6 = { get = Signal, set = Signal2 }
								t9[PreviousSectionId1] = v6
							end
							local GetResult: number = v6.get(p4)
							
							return if GetResult == nil then CallbackResult else math.min(math.max(math.floor(GetResult), 0), CallbackResult)
						end)
						t5[PreviousSectionId1] = Computed
						Callback = Computed
					else
						Callback = Entry2
					end
					v4 = Callback(p3)
				else
					v4 = 0
				end
				return v3 + v4
			end)
			t7[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	return {
		getSectionInfo = function(Key)
			-- upvalues: SignalsModule (upval), t1 (copy), sectionConfigsEqual (upval), t8 (copy), v33 (ref), EMPTYCELLS (upval), CellsEqual (upval), GetSectionStartRow (ref), t4 (copy)
			return SignalsModule.createComputed(function(p3)
				-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), t8 (upval), v33 (upval), EMPTYCELLS (upval), CellsEqual (upval), GetSectionStartRow (upval), t4 (upval)
				local Entry = t1[Key]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
					Entry = { get = Signal, set = Signal2 }
					t1[Key] = Entry
				end
				if Entry.get(p3) == nil then
					return nil
				end
				local t = {}
				local Entry1 = t8[Key]
				local Callback = nil
				
				if Entry1 == nil then
					local Computed = SignalsModule.createComputed(function(p4)
						-- upvalues: v33 (upval), Key (copy), EMPTYCELLS (upval)
						local v3 = v33(Key)(p4)
						
						return if v3 == nil then EMPTYCELLS else v3.cells
					end, CellsEqual)
					t8[Key] = Computed
					Callback = Computed
				else
					Callback = Entry1
				end
				t.cells = Callback(p3)
				t.startRow = GetSectionStartRow(Key)(p3)
				local Entry2 = t4[Key]
				local Callback1 = nil
				
				if Entry2 == nil then
					local Computed = SignalsModule.createComputed(function(p4)
						-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v33 (upval)
						local v3 = t1[Key]
						
						if v3 == nil then
							local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
							v3 = { get = Signal, set = Signal2 }
							t1[Key] = v3
						end
						local GetResult = v3.get(p4)
						
						if GetResult == nil then
							return 0
						elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
							return GetResult.numberOfRows
						else
							local v4 = v33(Key)(p4)
							
							return if v4 == nil then 0 else v4.actualRowCount
						end
					end)
					t4[Key] = Computed
					Callback1 = Computed
				else
					Callback1 = Entry2
				end
				t.actualRowCount = Callback1(p3)
				
				return t
			end)
		end,
		getSectionStartRow = GetSectionStartRow,
		getSectionRowCount = function(Key)
			-- upvalues: t4 (copy), SignalsModule (upval), t1 (copy), sectionConfigsEqual (upval), v33 (ref)
			local Entry = t4[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p3)
					-- upvalues: Key (copy), t1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v33 (upval)
					local v3 = t1[Key]
					
					if v3 == nil then
						local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
						v3 = { get = Signal, set = Signal2 }
						t1[Key] = v3
					end
					local GetResult = v3.get(p3)
					
					if GetResult == nil then
						return 0
					elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
						return GetResult.numberOfRows
					else
						local v4 = v33(Key)(p3)
						
						return if v4 == nil then 0 else v4.actualRowCount
					end
				end)
				t4[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		getSectionCells = function(Key)
			-- upvalues: t8 (copy), SignalsModule (upval), v33 (ref), EMPTYCELLS (upval), CellsEqual (upval)
			local Entry = t8[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p3)
					-- upvalues: v33 (upval), Key (copy), EMPTYCELLS (upval)
					local v3 = v33(Key)(p3)
					
					return if v3 == nil then EMPTYCELLS else v3.cells
				end, CellsEqual)
				t8[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		getSectionLayoutOutput = function(Key)
			-- upvalues: t6 (copy), t9 (copy), SignalsModule (upval)
			local Entry = t6[Key]
			
			if Entry == nil then
				local FreezeFunction = table.freeze
				local t = {}
				local Entry1 = t9[Key]
				
				if Entry1 == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					Entry1 = { get = Signal, set = Signal2 }
					t9[Key] = Entry1
				end
				t.setOccupiedRows = Entry1.set
				Entry = FreezeFunction(t)
				t6[Key] = Entry
			end
			return Entry
		end,
		setPools = function(List)
			-- upvalues: t (copy), SignalsModule (upval)
			for i, value in List do
				local Entry = t[i]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil)
					Entry = { get = Signal, set = Signal2 }
					t[i] = Entry
				end
				Entry.set(value)
			end
		end,
		setSections = function(List)
			-- upvalues: t1 (copy), SignalsModule (upval), sectionConfigsEqual (upval)
			local SectionIds = {}
			local PreviousSectionId = nil
			
			for _, value in List do
				local SectionId = value.sectionId
				local PoolId = value.poolId
				local PreviousSectionInPoolId = nil
				
				if PoolId ~= nil then
					PreviousSectionInPoolId = SectionIds[PoolId]
					SectionIds[PoolId] = SectionId
				end
				local Entry = t1[SectionId]
				
				if Entry == nil then
					local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
					Entry = { get = Signal, set = Signal2 }
					t1[SectionId] = Entry
				end
				Entry.set({
					poolId = PoolId,
					numberOfRows = value.numberOfRows,
					isNotAdvancingStartRow = value.isNotAdvancingStartRow,
					entryCollectionItemSize = value.entryCollectionItemSize,
					templateCollectionItemSize = value.templateCollectionItemSize,
					previousSectionInPoolId = PreviousSectionInPoolId,
					previousSectionId = PreviousSectionId
				})
				PreviousSectionId = SectionId
			end
		end,
		setLayoutStore = function(p3)
			-- upvalues: Signal2 (copy)
			Signal2(p3)
		end
	}
end

return {
	getSduiPoolStore = function(p3)
		-- upvalues: SduiBuilderPoolStores (copy), createSduiPoolStore (copy)
		local GetResultEntry = SduiBuilderPoolStores.get()[p3]
		
		if GetResultEntry == nil then
			local SduiPoolStore = createSduiPoolStore(p3)
			SduiBuilderPoolStores.get()[p3] = SduiPoolStore
			
			return SduiPoolStore
		else
			return GetResultEntry
		end
	end
}