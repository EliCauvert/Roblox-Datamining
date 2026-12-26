-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.9ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AveragePropagationModule = require(ViewRecycler.Core.Layout.Policies.AveragePropagation)
local CollapsedEstimatedTreeModule = require(ViewRecycler.Core.Layout.SizeTree.CollapsedEstimatedTree)
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local DetachedMeasurementCacheModule = require(ViewRecycler.Core.Layout.Policies.DetachedMeasurementCache)
local _ = require(ViewRecycler.Core.Layout.LayoutRuntime)
local TypesModule = require(ViewRecycler.Core.Types)
local CreateDebugLoggerModule = require(ViewRecycler.Internal.createDebugLogger)
local StaticPartsModule = require(ViewRecycler.Core.Layout.staticParts)
local LayoutMeasured = CreateDebugLoggerModule("Layout.measured")

return function(p1)
	-- upvalues: AveragePropagationModule (copy), DetachedMeasurementCacheModule (copy), FFlagViewRecyclerReact084 (copy), CollapsedEstimatedTreeModule (copy), TypesModule (copy), LayoutMeasured (copy), DataSourceChangeTypeModule (copy), StaticPartsModule (copy)
	local p2 = p1 or {}
	local EstimatedItemLength = p2.estimatedItemLength or 50
	local EstimationPolicy = p2.estimationPolicy or AveragePropagationModule.new({ initialAverage = EstimatedItemLength })
	local NewDetachedMeasurementCache = DetachedMeasurementCacheModule.new(p2.detachedMeasurementCapacity)
	local GetEstimatedItemLength = if FFlagViewRecyclerReact084 then p2.getEstimatedItemLength else nil
	local NewCollapsedEstimatedTree = CollapsedEstimatedTreeModule.new(EstimatedItemLength)
	local Lengths = {}
	local T = {}
	local List2 = {}
	local Total = 0
	local Count = 0
	local v1 = nil
	local StartOffset = 0
	local Length = 0
	local v2 = nil
	local List = nil
	local List1 = nil
	local Callback: ((any, any) -> ())? = nil
	
	if FFlagViewRecyclerReact084 then
		v2 = {}
		List = {}
		List1 = {}
		
		Callback = function(p3, p4)
			-- upvalues: GetEstimatedItemLength (ref), List (ref), List1 (ref)
			if GetEstimatedItemLength ~= nil then
				table.insert(List, p3)
				table.insert(List1, p4)
			end
		end
	end
	local function average() --[[ Line: 85 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Count (ref), Total (ref), EstimatedItemLength (copy)
		return if Count > 0 then Total / Count else EstimatedItemLength
	end
	
	local function addActiveMeasurement(Key, p3)
		-- upvalues: Lengths (copy), Total (ref), Count (ref)
		Lengths[Key] = p3
		Total += p3
		Count += 1
	end
	
	local function restoreActiveMeasurement(Key) --[[ Line: 95 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: NewDetachedMeasurementCache (copy), Lengths (copy), Total (ref), Count (ref)
		local TakeResult = NewDetachedMeasurementCache.take(Key)
		
		if TakeResult ~= nil then
			Lengths[Key] = TakeResult
			Total += TakeResult
			Count += 1
		end
	end
	
	local function detachActiveMeasurement(Key) --[[ Line: 102 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Lengths (copy), Total (ref), Count (ref), NewDetachedMeasurementCache (copy)
		local Length = Lengths[Key]
		
		if Length ~= nil then
			Lengths[Key] = nil
			Total -= Length
			Count -= 1
			NewDetachedMeasurementCache.put(Key, Length)
		end
	end
	
	local function getItemCount()
		-- upvalues: NewCollapsedEstimatedTree (copy)
		return NewCollapsedEstimatedTree.length()
	end
	
	local function getContentLength()
		-- upvalues: NewCollapsedEstimatedTree (copy)
		return NewCollapsedEstimatedTree.totalSum()
	end
	
	local function getItemLayout(p3)
		-- upvalues: v1 (ref), StartOffset (ref), Length (ref), NewCollapsedEstimatedTree (copy)
		return if v1 == p3 then { startOffset = StartOffset, length = Length } else {
			startOffset = NewCollapsedEstimatedTree.prefixSum(p3),
			length = NewCollapsedEstimatedTree.getSize(p3)
		}
	end
	
	local function getItemLayouts(p3, p4, p5)
		-- upvalues: NewCollapsedEstimatedTree (copy)
		NewCollapsedEstimatedTree.fillRange(p3, p4, p5)
	end
	
	local function getIntersectingIndexRange(p3, p4)
		-- upvalues: NewCollapsedEstimatedTree (copy), v1 (ref), TypesModule (upval), StartOffset (ref), Length (ref)
		local LengthResult: number = NewCollapsedEstimatedTree.length()
		
		if LengthResult == 0 or p4 <= p3 then
			v1 = nil
			
			return TypesModule.EMPTY_INDEX_RANGE
		end
		local EntryAtPrefixSumResult, EntryAtPrefixSumResult2, EntryAtPrefixSumResult3 = NewCollapsedEstimatedTree.entryAtPrefixSum(p3)
		local ClampedEntryAtPrefixSumResult = math.clamp(EntryAtPrefixSumResult, 1, LengthResult)
		
		if EntryAtPrefixSumResult == ClampedEntryAtPrefixSumResult then
			v1 = ClampedEntryAtPrefixSumResult
			StartOffset = EntryAtPrefixSumResult2
			Length = EntryAtPrefixSumResult3
		else
			v1 = nil
		end
		local ClampedValue = math.clamp(NewCollapsedEstimatedTree.indexAtPrefixSum(p4), ClampedEntryAtPrefixSumResult, LengthResult)
		
		if p4 <= NewCollapsedEstimatedTree.prefixSum(ClampedValue) then
			ClampedValue -= 1
		end
		return if ClampedValue < ClampedEntryAtPrefixSumResult then TypesModule.EMPTY_INDEX_RANGE else {
			firstIndex = ClampedEntryAtPrefixSumResult,
			lastIndex = ClampedValue
		}
	end
	
	local function updateItemMeasurement(p3)
		-- upvalues: List2 (ref), LayoutMeasured (upval), Lengths (copy), v1 (ref), Total (ref), Count (ref), NewCollapsedEstimatedTree (copy), EstimationPolicy (copy), EstimatedItemLength (copy), average (copy)
		local ItemIndex = p3.itemIndex
		local ItemKey = p3.itemKey
		local Length = p3.length
		
		if List2[ItemIndex] ~= ItemKey then
			LayoutMeasured("measurement DROPPED key=%s index=%d (index now holds %s)", ItemKey, ItemIndex, (tostring(List2[ItemIndex])))
			
			return { accepted = false, geometryChanged = false }
		end
		local Length1 = Lengths[ItemKey]
		
		if Length1 == Length then
			return { accepted = true, geometryChanged = false }
		end
		v1 = nil
		
		if Length1 == nil then
			Lengths[ItemKey] = Length
			Total += Length
			Count += 1
		else
			Total += Length - Length1
			Lengths[ItemKey] = Length
		end
		local IsNotSizeMatch = NewCollapsedEstimatedTree.getSize(ItemIndex) ~= Length
		NewCollapsedEstimatedTree.update(ItemIndex, Length)
		
		if EstimationPolicy.recordMeasurementAndShouldUpdateEstimates(average()) then
			IsNotSizeMatch = NewCollapsedEstimatedTree.setEstimatedItemLength((math.round(average()))) or IsNotSizeMatch
		end
		LayoutMeasured("measurement key=%s index=%d length=%.1f (avg=%.2f, changed=%s)", ItemKey, ItemIndex, Length, average(), (tostring(IsNotSizeMatch)))
		
		return { accepted = true, geometryChanged = IsNotSizeMatch }
	end
	
	local function requiresItemMeasurement(): boolean
		return true
	end
	
	local function rebuildFromKeys(p3)
		-- upvalues: List2 (ref), FFlagViewRecyclerReact084 (upval), NewCollapsedEstimatedTree (copy), Lengths (copy), GetEstimatedItemLength (ref), v2 (ref)
		List2 = p3
		
		if FFlagViewRecyclerReact084 then
			NewCollapsedEstimatedTree.buildFromMeasurements(#p3, function(p4)
				-- upvalues: Lengths (upval), p3 (copy)
				return Lengths[p3[p4]]
			end, if GetEstimatedItemLength == nil then nil else function(p4)
				-- upvalues: v2 (upval), p3 (copy)
				return v2[p3[p4]]
			end)
		else
			NewCollapsedEstimatedTree.buildFromMeasurements(#p3, function(p4)
				-- upvalues: Lengths (upval), p3 (copy)
				return Lengths[p3[p4]]
			end)
		end
	end
	
	local function applyReset(Keys)
		-- upvalues: T (ref), NewDetachedMeasurementCache (copy), Lengths (copy), Total (ref), Count (ref), List2 (ref), FFlagViewRecyclerReact084 (upval), v2 (ref), Callback (ref), rebuildFromKeys (copy), restoreActiveMeasurement (copy), detachActiveMeasurement (copy)
		local CountKeys = #Keys
		local Buffer = table.create(CountKeys)
		local T1 = {}
		
		for i = 1, CountKeys do
			local Key = Keys[i]
			
			if T1[Key] ~= nil then
				error(`Layout.measured: duplicate key "{Key}"`, 2)
			end
			Buffer[i] = Key
			T1[Key] = true
		end
		for i1 in T1 do
			if T[i1] == nil then
				restoreActiveMeasurement(i1)
			end
		end
		for _, Value in List2 do
			if T1[Value] == nil then
				detachActiveMeasurement(Value)
				if FFlagViewRecyclerReact084 then
					v2[Value] = nil
				end
			end
		end
		T = T1
		
		if FFlagViewRecyclerReact084 then
			for i2, Value in Buffer do
				Callback(Value, i2)
			end
		end
		rebuildFromKeys(Buffer)
	end
	
	local function applyInsert(Index: number, List)
		-- upvalues: T (ref), FFlagViewRecyclerReact084 (upval), NewDetachedMeasurementCache (copy), Lengths (copy), Total (ref), Count (ref), Callback (ref), NewCollapsedEstimatedTree (copy), List2 (ref), rebuildFromKeys (copy), restoreActiveMeasurement (copy)
		local CountList = #List
		local T1 = {}
		
		for i = 0, CountList - 1 do
			local Item = List[i + 1]
			
			if T[Item] ~= nil or T1[Item] ~= nil then
				error(`Layout.measured: duplicate key "{Item}"`, 2)
			end
			T1[Item] = true
		end
		if FFlagViewRecyclerReact084 then
			for i, Value in List do
				restoreActiveMeasurement(Value)
				T[Value] = true
				Callback(Value, Index + i - 1)
			end
		else
			for _, Value in List do
				restoreActiveMeasurement(Value)
				T[Value] = true
			end
		end
		if NewCollapsedEstimatedTree.prefersIncremental(CountList) then
			for i, Value in List do
				local IndexDelta = Index + i - 1
				table.insert(List2, IndexDelta, Value)
				NewCollapsedEstimatedTree.insert(IndexDelta, Lengths[Value])
			end
		else
			local CountList2 = #List2
			local Buffer = table.create(CountList2 + CountList)
			table.move(List2, 1, Index - 1, 1, Buffer)
			
			for i1, Value1 in List do
				Buffer[Index + i1 - 1] = Value1
			end
			table.move(List2, Index, CountList2, Index + CountList, Buffer)
			rebuildFromKeys(Buffer)
		end
	end
	
	local function applyRemove(Index: number, Keys)
		-- upvalues: List2 (ref), T (ref), Lengths (copy), Total (ref), Count (ref), NewDetachedMeasurementCache (copy), FFlagViewRecyclerReact084 (upval), v2 (ref), NewCollapsedEstimatedTree (copy), rebuildFromKeys (copy), detachActiveMeasurement (copy)
		local CountKeys = #Keys
		
		for i = Index, Index + CountKeys - 1 do
			local Item = List2[i]
			assert(Item == Keys[i - Index + 1], "Layout.measured: remove keys do not match current order")
			T[Item] = nil
			detachActiveMeasurement(Item)
			if FFlagViewRecyclerReact084 then
				v2[Item] = nil
			end
		end
		if NewCollapsedEstimatedTree.prefersIncremental(CountKeys) then
			for _ = 1, CountKeys do
				table.remove(List2, Index)
				NewCollapsedEstimatedTree.remove(Index)
			end
		else
			local CountList2 = #List2
			local Buffer = table.create(CountList2 - CountKeys)
			table.move(List2, 1, Index - 1, 1, Buffer)
			table.move(List2, Index + CountKeys, CountList2, Index, Buffer)
			rebuildFromKeys(Buffer)
		end
	end
	
	local function applyMove(Index, ToIndex, Key)
		-- upvalues: List2 (ref), NewCollapsedEstimatedTree (copy), FFlagViewRecyclerReact084 (upval), Lengths (copy), v2 (ref)
		assert(List2[Index] == Key, "Layout.measured: move key does not match current order")
		table.remove(List2, Index)
		NewCollapsedEstimatedTree.remove(Index)
		table.insert(List2, ToIndex, Key)
		
		if FFlagViewRecyclerReact084 then
			NewCollapsedEstimatedTree.insert(ToIndex, Lengths[Key], v2[Key])
		else
			NewCollapsedEstimatedTree.insert(ToIndex, Lengths[Key])
		end
	end
	
	local function applyReorder(Tbl)
		-- upvalues: List2 (ref), T (ref), rebuildFromKeys (copy)
		assert(#Tbl == #List2, "Layout.measured: reorder must contain every active key")
		local T1 = {}
		
		for _, Value in Tbl do
			assert(T[Value] == true and T1[Value] == nil, "Layout.measured: reorder must contain every active key once")
			T1[Value] = true
		end
		rebuildFromKeys(table.clone(Tbl))
	end
	
	local function applyDataSourceChange(p3): boolean
		-- upvalues: v1 (ref), DataSourceChangeTypeModule (upval), applyReset (copy), applyInsert (copy), applyRemove (copy), FFlagViewRecyclerReact084 (upval), Callback (ref), applyMove (copy), applyReorder (copy)
		v1 = nil
		local Flag = true
		
		if p3.type == DataSourceChangeTypeModule.Reset then
			applyReset(p3.keys)
			
			return Flag
		end
		if p3.type == DataSourceChangeTypeModule.Insert then
			applyInsert(p3.index, p3.keys)
			
			return Flag
		end
		if p3.type == DataSourceChangeTypeModule.Remove then
			applyRemove(p3.index, p3.keys)
			
			return Flag
		end
		if p3.type == DataSourceChangeTypeModule.Update then
			Flag = false
			
			if FFlagViewRecyclerReact084 then
				for _, Key in p3.keys do
					Callback(Key, 0)
				end
				return Flag
			end
		else
			if p3.type == DataSourceChangeTypeModule.Move then
				applyMove(p3.fromIndex, p3.toIndex, p3.key)
				
				return Flag
			end
			if p3.type == DataSourceChangeTypeModule.Reorder then
				applyReorder(p3.keys)
			end
		end
		return Flag
	end
	
	local readEstimate = nil
	local ResolveItemEstimates: ((any) -> any)? = nil
	
	if FFlagViewRecyclerReact084 then
		readEstimate = function(p4, p5): number
			-- upvalues: GetEstimatedItemLength (ref)
			local EstimatedItemLength: number = GetEstimatedItemLength(p4, p5)
			
			if EstimatedItemLength ~= nil then
				assert(type(EstimatedItemLength) == "number" and EstimatedItemLength >= 0 and EstimatedItemLength < math.huge, "Layout.measured: getEstimatedItemLength must return nil or a finite, non-negative number")
			end
			return EstimatedItemLength
		end
		
		ResolveItemEstimates = function(Callback)
			-- upvalues: List (ref), v1 (ref), T (ref), List2 (ref), List1 (ref), NewCollapsedEstimatedTree (copy), readEstimate (ref), v2 (ref), Lengths (copy), rebuildFromKeys (copy)
			local CountList = #List
			
			if CountList == 0 then
				return false
			end
			v1 = nil
			local v3 = nil
			
			for i = 1, CountList do
				local Item = List[i]
				
				if T[Item] ~= nil and List2[List1[i]] ~= Item then
					v3 = v3 or {}
					v3[Item] = 0
				end
			end
			if v3 ~= nil then
				for i1, Value in List2 do
					if v3[Value] ~= nil then
						v3[Value] = i1
					end
				end
			end
			local Inverted = not NewCollapsedEstimatedTree.prefersIncremental(CountList)
			local SetItemEstimateResult = false
			
			for i = 1, CountList do
				local Item = List[i]
				
				if T[Item] ~= nil then
					local Item1 = if v3 == nil or v3[Item] == nil then List1[i] else v3[Item]
					local Estimate = readEstimate(Callback(Item1), Item1)
					
					if Inverted then
						SetItemEstimateResult = SetItemEstimateResult or v2[Item] ~= Estimate and Lengths[Item] == nil
					else
						SetItemEstimateResult = NewCollapsedEstimatedTree.setItemEstimate(Item1, Estimate) or SetItemEstimateResult
					end
					v2[Item] = Estimate
				end
			end
			table.clear(List)
			table.clear(List1)
			
			if Inverted then
				rebuildFromKeys(List2)
			end
			return SetItemEstimateResult
		end
	end
	return {
		getItemCount = getItemCount,
		getContentLength = getContentLength,
		getIntersectingIndexRange = getIntersectingIndexRange,
		expandIndexRange = function(p4, p5, p6)
			-- upvalues: StaticPartsModule (upval), NewCollapsedEstimatedTree (copy)
			return StaticPartsModule.expandItemRange(p4, p5, p6 or p5, NewCollapsedEstimatedTree.length())
		end,
		getItemLayout = getItemLayout,
		getItemLayouts = getItemLayouts,
		updateItemMeasurement = updateItemMeasurement,
		requiresItemMeasurement = requiresItemMeasurement,
		isItemMeasured = function(p4): boolean
			-- upvalues: List2 (ref), Lengths (copy)
			local Item = List2[p4]
			
			return Item ~= nil and Lengths[Item] ~= nil
		end,
		applyDataSourceChange = applyDataSourceChange,
		resolveItemEstimates = if FFlagViewRecyclerReact084 then if GetEstimatedItemLength == nil then nil else ResolveItemEstimates else nil,
		setViewportCrossAxisLength = StaticPartsModule.geometryUnchanged,
		stackedSpacing = function(): number
			return 0
		end,
		destroy = function() end
	}
end