-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.2ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SignalsModule = require(Parent.Signals)
local CollectionViewsModule = require(Parent.CollectionViews)
local SduiErrorsModule = require(SduiCoreSystem.SduiErrors)
local SduiLoggerModule = require(SduiCoreSystem.SduiLogger)
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local _ = require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)
local SduiPoolStoreLayoutModule = require(SduiCoreSystem.ClientBinding.SduiPoolStoreLayout)
local GetMainCollectionLayoutStoreFunction = CollectionViewsModule.getMainCollectionLayoutStore
local ProcessOneGridFunction = CollectionViewsModule.processOneGrid
local MakePoolGetSpanConfigFunction = SduiPoolStoreLayoutModule.makePoolGetSpanConfig
local LayoutToCellsFunction = SduiPoolStoreLayoutModule.layoutToCells
local CellsEqual = SduiPoolStoreLayoutModule.cellsEqual
local EmptyCells = SduiPoolStoreLayoutModule.EMPTY_CELLS
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagSduiCollectionGridRevealRows = require(Parent.SharedFlags).FFlagSduiCollectionGridRevealRows
local FFlagSduiSkipFeedAnalyticsPosition = require(Parent.SharedFlags).FFlagSduiSkipFeedAnalyticsPosition
local FFlagSduiPerSectionPoolSizing = require(Parent.SharedFlags).FFlagSduiPerSectionPoolSizing
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui
local Frozen = table.freeze({})

local function logSkipped(Item, p1, p2)
	-- upvalues: SduiLoggerModule (copy), SduiErrorsModule (copy), SduiParseHelpersModule (copy)
	local OnSkipped = p1 and p1.onSkipped
	local OneByTwoTileFlowId = Item and Item.oneByTwoTileFlowId
	
	if OnSkipped and Item and typeof(OneByTwoTileFlowId) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: OnSkipped (copy), OneByTwoTileFlowId (copy), Item (copy)
			OnSkipped({
				componentType = "OneByTwoTile",
				isSdui = true,
				oneByTwoTileFlowId = OneByTwoTileFlowId,
				contentType = Item.contentType,
				adId = Item.adId
			})
			
			return nil
		end)
		
		if not Success then
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.CodeError, {
				name = "OneByTwoTileSkipped",
				message = SduiParseHelpersModule.stringifyValue(Result)
			}, p2)
		end
	end
end

local function sectionConfigsEqual(p1, p2): boolean
	-- upvalues: FFlagSduiSkipFeedAnalyticsPosition (copy), FFlagSduiPerSectionPoolSizing (copy)
	return p1 == p2 or p1 ~= nil and p2 ~= nil and (p1.poolId == p2.poolId and p1.numberOfRows == p2.numberOfRows and (if FFlagSduiSkipFeedAnalyticsPosition then p1.doesNotAdvanceStartRow == p2.doesNotAdvanceStartRow and (if FFlagSduiPerSectionPoolSizing then p1.entryCollectionItemSize == p2.entryCollectionItemSize and (if FFlagSduiPerSectionPoolSizing then p1.templateCollectionItemSize == p2.templateCollectionItemSize and (p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) else p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) elseif FFlagSduiPerSectionPoolSizing then p1.templateCollectionItemSize == p2.templateCollectionItemSize and (p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) else p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) elseif FFlagSduiPerSectionPoolSizing then p1.entryCollectionItemSize == p2.entryCollectionItemSize and (if FFlagSduiPerSectionPoolSizing then p1.templateCollectionItemSize == p2.templateCollectionItemSize and (p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) else p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) elseif FFlagSduiPerSectionPoolSizing then p1.templateCollectionItemSize == p2.templateCollectionItemSize and (p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId) else p1.prevSectionInPoolId == p2.prevSectionInPoolId and p1.prevSectionId == p2.prevSectionId))
end

local function getSectionCollectionItemSize(p1, GetResult, GetResult1) --[[ Line: 128 | Recovered 1 call inlined by the compiler ]]
	local CollectionItemSize = GetResult.collectionItemSize
	
	if typeof(CollectionItemSize) == "string" and p1.getItemsPerRow[CollectionItemSize] ~= nil then
		return CollectionItemSize
	end
	local EntryCollectionItemSize = GetResult1.entryCollectionItemSize
	
	if typeof(EntryCollectionItemSize) == "string" and p1.getItemsPerRow[EntryCollectionItemSize] ~= nil then
		return EntryCollectionItemSize
	else
		local TemplateCollectionItemSize = GetResult1.templateCollectionItemSize
		
		return if typeof(TemplateCollectionItemSize) == "string" and p1.getItemsPerRow[TemplateCollectionItemSize] ~= nil then TemplateCollectionItemSize else "Medium"
	end
end

local function createSduiPoolStore(Key)
	-- upvalues: FFlagSduiCollectionGridRevealRows (copy), SignalsModule (copy), sectionConfigsEqual (copy), GetMainCollectionLayoutStoreFunction (copy), FFlagSduiPerSectionPoolSizing (copy), Frozen (copy), EmptyCells (copy), MakePoolGetSpanConfigFunction (copy), ProcessOneGridFunction (copy), FFlagLuaAppEnableNxMRoduxApportioning (copy), LayoutToCellsFunction (copy), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), SduiParseHelpersModule (copy), logSkipped (copy), FFlagSduiSkipFeedAnalyticsPosition (copy), CellsEqual (copy), getSectionCollectionItemSize (copy)
	local T = {}
	local T1 = {}
	local T2 = if FFlagSduiCollectionGridRevealRows then {} else nil
	local T3 = {}
	local T4 = {}
	local T5 = if FFlagSduiCollectionGridRevealRows then {} else nil
	local T6 = {}
	local T7 = {}
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local v1 = nil
	
	local function getOrCreatePoolSignal(PoolId) --[[ Line: 181 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T (copy), SignalsModule (upval)
		local Entry = T[PoolId]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			T[PoolId] = Entry
		end
		return Entry
	end
	
	local function getOrCreateSectionConfigSignal(Key) --[[ Line: 191 | Recovered 6 calls inlined by the compiler ]]
		-- upvalues: T1 (copy), SignalsModule (upval), sectionConfigsEqual (upval)
		local Entry = T1[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil, sectionConfigsEqual)
			Entry = { get = Signal, set = Signal2 }
			T1[Key] = Entry
		end
		return Entry
	end
	
	local Callback = if FFlagSduiCollectionGridRevealRows then function(Key)
		-- upvalues: T2 (copy), SignalsModule (upval)
		local Entry = T2[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			Entry = { get = Signal, set = Signal2 }
			T2[Key] = Entry
		end
		return Entry
	end else nil
	local _ = nil
	
	local function v43(Key1)
		-- upvalues: T3 (copy), SignalsModule (upval), T1 (copy), sectionConfigsEqual (upval), T (copy), Signal (copy), GetMainCollectionLayoutStoreFunction (upval), FFlagSduiPerSectionPoolSizing (upval), Frozen (upval), v43 (ref), EmptyCells (upval), MakePoolGetSpanConfigFunction (upval), ProcessOneGridFunction (upval), FFlagLuaAppEnableNxMRoduxApportioning (upval), LayoutToCellsFunction (upval), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval), v1 (ref), SduiLoggerModule (upval), SduiErrorsModule (upval), SduiParseHelpersModule (upval), Key (copy), logSkipped (upval), getOrCreatePoolSignal (copy), getOrCreateSectionConfigSignal (copy), getSectionCollectionItemSize (upval)
		local Entry = T3[Key1]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p1)
				-- upvalues: Key1 (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), T (upval), Signal (upval), GetMainCollectionLayoutStoreFunction (upval), FFlagSduiPerSectionPoolSizing (upval), Frozen (upval), v43 (upval), EmptyCells (upval), MakePoolGetSpanConfigFunction (upval), ProcessOneGridFunction (upval), FFlagLuaAppEnableNxMRoduxApportioning (upval), LayoutToCellsFunction (upval), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval), v1 (upval), SduiLoggerModule (upval), SduiErrorsModule (upval), SduiParseHelpersModule (upval), Key (upval), logSkipped (upval), getOrCreatePoolSignal (upval), getOrCreateSectionConfigSignal (upval), getSectionCollectionItemSize (upval)
				local GetResult = getOrCreateSectionConfigSignal(Key1).get(p1)
				
				if GetResult == nil or GetResult.poolId == nil then
					return nil
				end
				local PoolId = GetResult.poolId
				local GetResult1 = getOrCreatePoolSignal(PoolId).get(p1)
				
				if GetResult1 == nil or #GetResult1.items == 0 then
					return nil
				end
				local SignalResult = Signal(p1) or GetMainCollectionLayoutStoreFunction(p1)
				local SectionCollectionItemSize = nil
				
				if FFlagSduiPerSectionPoolSizing then
					SectionCollectionItemSize = getSectionCollectionItemSize(SignalResult, GetResult1, GetResult)
				else
					SectionCollectionItemSize = if typeof(GetResult1.collectionItemSize) == "string" and SignalResult.getItemsPerRow[GetResult1.collectionItemSize] ~= nil then GetResult1.collectionItemSize else "Medium"
				end
				local A: number = SignalResult.getItemsPerRow[SectionCollectionItemSize](p1)
				
				if A <= 0 then
					return nil
				end
				local NextStartIndex = 1
				local PendingSpanTiles = Frozen
				
				if GetResult.prevSectionInPoolId ~= nil then
					local v2 = v43(GetResult.prevSectionInPoolId)(p1)
					
					if v2 == nil then
						return nil
					end
					NextStartIndex = v2.nextStartIndex
					PendingSpanTiles = v2.pendingSpanTiles
				end
				local NumberOfRows = GetResult.numberOfRows
				
				if NumberOfRows <= 0 then
					NumberOfRows = math.huge
				end
				if GetResult1.layouts == nil and #PendingSpanTiles == 0 then
					local Largest = math.max(0, #GetResult1.items - NextStartIndex + 1)
					local Smallest = math.min(if NumberOfRows == math.huge then Largest else NumberOfRows * A, Largest)
					
					if Smallest == 0 then
						return {
							actualRowCount = 0,
							cells = EmptyCells,
							nextStartIndex = NextStartIndex,
							pendingSpanTiles = Frozen
						}
					end
					local CeiledSmallest = math.ceil(Smallest / A)
					local Cells = {}
					
					for i1 = 0, Smallest - 1 do
						local NewNextStartIndex = NextStartIndex + i1
						Cells[i1 + 1] = {
							item = GetResult1.items[NewNextStartIndex],
							realIndex = NewNextStartIndex
						}
					end
					for i2 = Smallest + 1, CeiledSmallest * A do
						Cells[i2] = {}
					end
					return {
						cells = Cells,
						actualRowCount = CeiledSmallest,
						nextStartIndex = NextStartIndex + Smallest,
						pendingSpanTiles = Frozen
					}
				else
					local PoolGetSpanConfig = if GetResult1.layouts == nil then nil else MakePoolGetSpanConfigFunction(GetResult1.layouts)
					local ProcessOneGridResult = ProcessOneGridFunction(GetResult1.items, NextStartIndex, PendingSpanTiles, A, NumberOfRows, PoolGetSpanConfig, not FFlagLuaAppEnableNxMRoduxApportioning)
					local LayoutToCellsResult, LayoutToCellsResult2 = LayoutToCellsFunction(ProcessOneGridResult.layout, A, GetResult1.items, GetResult1.layouts)
					
					if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
						local OnPlaced = v1 and v1.onPlaced
						
						for i, Value1 in LayoutToCellsResult do
							local Item = Value1.item
							local OneByTwoTileFlowId2 = Item and Item.oneByTwoTileFlowId
							
							if OnPlaced and Item and typeof(OneByTwoTileFlowId2) == "string" then
								local Success, Result = pcall(function()
									-- upvalues: OnPlaced (copy), OneByTwoTileFlowId2 (copy), Item (copy), i (copy), A (copy)
									OnPlaced({
										componentType = "OneByTwoTile",
										isSdui = true,
										oneByTwoTileFlowId = OneByTwoTileFlowId2,
										contentType = Item.contentType,
										adId = Item.adId,
										gridRow = math.ceil(i / A),
										gridCol = (i - 1) % A + 1
									})
									
									return nil
								end)
								
								if not Success then
									SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.CodeError, {
										name = "OneByTwoTilePlaced",
										message = SduiParseHelpersModule.stringifyValue(Result)
									}, Key)
								end
							end
						end
						local Flag = false
						
						for i3, Value2 in T1 do
							if i3 ~= Key1 then
								local GetResult2 = Value2.get(false)
								
								if GetResult2 and GetResult2.prevSectionInPoolId == Key1 then
									Flag = true
									break
								end
							end
						end
						if not Flag then
							for _, PendingSpanTile in ProcessOneGridResult.pendingSpanTiles do
								logSkipped(GetResult1.items[PendingSpanTile.index], v1, Key)
							end
							local T2 = {}
							
							for _, Value in LayoutToCellsResult do
								local Item = Value.item
								local OneByTwoTileFlowId = Item and Item.oneByTwoTileFlowId
								
								if typeof(OneByTwoTileFlowId) == "string" then
									T2[OneByTwoTileFlowId] = true
								end
							end
							for i4 = ProcessOneGridResult.nextStartIndex, #GetResult1.items do
								local Item = GetResult1.items[i4]
								local OneByTwoTileFlowId1 = Item and Item.oneByTwoTileFlowId
								
								if typeof(OneByTwoTileFlowId1) == "string" and not T2[OneByTwoTileFlowId1] then
									logSkipped(Item, v1, Key)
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
			T3[Key1] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	local function getDisplayedRowCountComputed(Key)
		-- upvalues: T5 (copy), SignalsModule (upval), T4 (copy), T1 (copy), sectionConfigsEqual (upval), v43 (ref), Callback (ref), getOrCreateSectionConfigSignal (copy)
		local Entry = T5[Key]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p2): number
				-- upvalues: Key (copy), T4 (upval), SignalsModule (upval), T1 (upval), sectionConfigsEqual (upval), v43 (upval), Callback (upval), getOrCreateSectionConfigSignal (upval)
				local v3 = T4[Key]
				local Callback1 = nil
				
				if v3 == nil then
					local Computed = SignalsModule.createComputed(function(p3)
						-- upvalues: Key (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v43 (upval), getOrCreateSectionConfigSignal (upval)
						local GetResult = getOrCreateSectionConfigSignal(Key).get(p3)
						
						if GetResult == nil then
							return 0
						elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
							return GetResult.numberOfRows
						else
							local v4 = v43(Key)(p3)
							
							return if v4 == nil then 0 else v4.actualRowCount
						end
					end)
					T4[Key] = Computed
					Callback1 = Computed
				else
					Callback1 = v3
				end
				local CallbackResult: number = Callback1(p2)
				local GetResult: number = Callback(Key).get(p2)
				
				return if GetResult == nil then CallbackResult else math.min(math.max(math.floor(GetResult), 0), CallbackResult)
			end)
			T5[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	local _ = nil
	
	local function GetSectionStartRow(Key)
		-- upvalues: T6 (copy), SignalsModule (upval), T1 (copy), sectionConfigsEqual (upval), GetSectionStartRow (ref), FFlagSduiSkipFeedAnalyticsPosition (upval), FFlagSduiCollectionGridRevealRows (upval), T5 (copy), T4 (copy), v43 (ref), Callback (ref), getOrCreateSectionConfigSignal (copy)
		local Entry = T6[Key]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p2): number
				-- upvalues: Key (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), GetSectionStartRow (upval), FFlagSduiSkipFeedAnalyticsPosition (upval), FFlagSduiCollectionGridRevealRows (upval), T5 (upval), T4 (upval), v43 (upval), Callback (upval), getOrCreateSectionConfigSignal (upval)
				local GetResult = getOrCreateSectionConfigSignal(Key).get(p2)
				
				if GetResult == nil or GetResult.prevSectionId == nil then
					return 1
				end
				local A: number = GetSectionStartRow(GetResult.prevSectionId)(p2)
				local GetResult1 = nil
				
				if FFlagSduiSkipFeedAnalyticsPosition then
					local PrevSectionId = GetResult.prevSectionId
					GetResult1 = getOrCreateSectionConfigSignal(PrevSectionId).get(p2)
				else
					GetResult1 = nil
				end
				local v3 = nil
				if FFlagSduiSkipFeedAnalyticsPosition and GetResult1 ~= nil and GetResult1.doesNotAdvanceStartRow then
					v3 = 0
				elseif FFlagSduiCollectionGridRevealRows then
					local PrevSectionId = GetResult.prevSectionId
					local Entry = T5[PrevSectionId]
					local Callback1 = nil
					
					if Entry == nil then
						local Computed = SignalsModule.createComputed(function(p3): number
							-- upvalues: PrevSectionId (copy), T4 (upval), SignalsModule (upval), T1 (upval), sectionConfigsEqual (upval), v43 (upval), Callback (upval)
							local v4 = T4[PrevSectionId]
							local Callback1 = nil
							
							if v4 == nil then
								local Computed = SignalsModule.createComputed(function(p4)
									-- upvalues: PrevSectionId (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v43 (upval), getOrCreateSectionConfigSignal (upval)
									local GetResult = getOrCreateSectionConfigSignal(PrevSectionId).get(p4)
									
									if GetResult == nil then
										return 0
									elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
										return GetResult.numberOfRows
									else
										local v5 = v43(PrevSectionId)(p4)
										
										return if v5 == nil then 0 else v5.actualRowCount
									end
								end)
								T4[PrevSectionId] = Computed
								Callback1 = Computed
							else
								Callback1 = v4
							end
							local CallbackResult: number = Callback1(p3)
							local GetResult: number = Callback(PrevSectionId).get(p3)
							
							return if GetResult == nil then CallbackResult else math.min(math.max(math.floor(GetResult), 0), CallbackResult)
						end)
						T5[PrevSectionId] = Computed
						Callback1 = Computed
					else
						Callback1 = Entry
					end
					v3 = Callback1(p2)
				else
					local PrevSectionId1 = GetResult.prevSectionId
					local Entry1 = T4[PrevSectionId1]
					local Callback2 = nil
					
					if Entry1 == nil then
						local Computed = SignalsModule.createComputed(function(p3)
							-- upvalues: PrevSectionId1 (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v43 (upval)
							local GetResult = getOrCreateSectionConfigSignal(PrevSectionId1).get(p3)
							
							if GetResult == nil then
								return 0
							elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
								return GetResult.numberOfRows
							else
								local v4 = v43(PrevSectionId1)(p3)
								
								return if v4 == nil then 0 else v4.actualRowCount
							end
						end)
						T4[PrevSectionId1] = Computed
						Callback2 = Computed
					else
						Callback2 = Entry1
					end
					v3 = Callback2(p2)
				end
				return A + v3
			end)
			T6[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	return {
		getSectionInfo = function(Key)
			-- upvalues: SignalsModule (upval), T1 (copy), sectionConfigsEqual (upval), T7 (copy), v43 (ref), EmptyCells (upval), CellsEqual (upval), GetSectionStartRow (ref), T4 (copy), getOrCreateSectionConfigSignal (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Key (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), T7 (upval), v43 (upval), EmptyCells (upval), CellsEqual (upval), GetSectionStartRow (upval), T4 (upval), getOrCreateSectionConfigSignal (upval)
				if getOrCreateSectionConfigSignal(Key).get(p2) == nil then
					return nil
				end
				local T = {}
				local Entry = T7[Key]
				local Callback = nil
				
				if Entry == nil then
					local Computed = SignalsModule.createComputed(function(p3)
						-- upvalues: v43 (upval), Key (copy), EmptyCells (upval)
						local v3 = v43(Key)(p3)
						
						return if v3 == nil then EmptyCells else v3.cells
					end, CellsEqual)
					T7[Key] = Computed
					Callback = Computed
				else
					Callback = Entry
				end
				T.cells = Callback(p2)
				T.startRow = GetSectionStartRow(Key)(p2)
				local Entry1 = T4[Key]
				local Callback1 = nil
				
				if Entry1 == nil then
					local Computed = SignalsModule.createComputed(function(p3)
						-- upvalues: Key (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v43 (upval)
						local GetResult = getOrCreateSectionConfigSignal(Key).get(p3)
						
						if GetResult == nil then
							return 0
						elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
							return GetResult.numberOfRows
						else
							local v3 = v43(Key)(p3)
							
							return if v3 == nil then 0 else v3.actualRowCount
						end
					end)
					T4[Key] = Computed
					Callback1 = Computed
				else
					Callback1 = Entry1
				end
				T.actualRowCount = Callback1(p2)
				
				return T
			end)
		end,
		getSectionStartRow = GetSectionStartRow,
		getSectionRowCount = function(Key)
			-- upvalues: T4 (copy), SignalsModule (upval), T1 (copy), sectionConfigsEqual (upval), v43 (ref)
			local Entry = T4[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: Key (copy), T1 (upval), SignalsModule (upval), sectionConfigsEqual (upval), v43 (upval)
					local GetResult = getOrCreateSectionConfigSignal(Key).get(p2)
					
					if GetResult == nil then
						return 0
					elseif GetResult.poolId == nil or GetResult.numberOfRows > 0 then
						return GetResult.numberOfRows
					else
						local v3 = v43(Key)(p2)
						
						return if v3 == nil then 0 else v3.actualRowCount
					end
				end)
				T4[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		getSectionCells = function(Key)
			-- upvalues: T7 (copy), SignalsModule (upval), v43 (ref), EmptyCells (upval), CellsEqual (upval)
			local Entry = T7[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: v43 (upval), Key (copy), EmptyCells (upval)
					local v3 = v43(Key)(p2)
					
					return if v3 == nil then EmptyCells else v3.cells
				end, CellsEqual)
				T7[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		setSectionDisplayedRowCount = if FFlagSduiCollectionGridRevealRows then function(p2, p3)
			-- upvalues: Callback (ref)
			Callback(p2).set(p3)
		end else nil,
		setPools = function(List)
			-- upvalues: T (copy), SignalsModule (upval), getOrCreatePoolSignal (copy)
			for i, Value in List do
				getOrCreatePoolSignal(i).set(Value)
			end
		end,
		setSections = function(List)
			-- upvalues: T1 (copy), SignalsModule (upval), sectionConfigsEqual (upval), FFlagSduiSkipFeedAnalyticsPosition (upval), getOrCreateSectionConfigSignal (copy)
			local SectionIds = {}
			local PrevSectionId = nil
			
			for _, Value in List do
				local SectionId = Value.sectionId
				local PoolId = Value.poolId
				local PrevSectionInPoolId = nil
				
				if PoolId ~= nil then
					PrevSectionInPoolId = SectionIds[PoolId]
					SectionIds[PoolId] = SectionId
				end
				local SetFunction: (any) -> () = getOrCreateSectionConfigSignal(SectionId).set
				local Data = {
					poolId = PoolId,
					numberOfRows = Value.numberOfRows,
					doesNotAdvanceStartRow = if FFlagSduiSkipFeedAnalyticsPosition then Value.doesNotAdvanceStartRow else nil,
					entryCollectionItemSize = Value.entryCollectionItemSize,
					templateCollectionItemSize = Value.templateCollectionItemSize,
					prevSectionInPoolId = PrevSectionInPoolId
				}
				Data.prevSectionId = PrevSectionId
				SetFunction(Data)
				PrevSectionId = SectionId
			end
		end,
		setLayoutStore = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end,
		setOneByTwoTileFunnelListener = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then function(p2)
			-- upvalues: v1 (ref)
			v1 = p2
		end else nil
	}
end

local Meta = setmetatable({}, { __mode = "v" })

return {
	getSduiPoolStore = function(Key)
		-- upvalues: Meta (copy), FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (copy), createSduiPoolStore (copy)
		local Entry = Meta[Key]
		
		if Entry == nil then
			local SduiPoolStore = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then createSduiPoolStore(Key) else createSduiPoolStore()
			Meta[Key] = SduiPoolStore
			
			return SduiPoolStore
		else
			return Entry
		end
	end
}