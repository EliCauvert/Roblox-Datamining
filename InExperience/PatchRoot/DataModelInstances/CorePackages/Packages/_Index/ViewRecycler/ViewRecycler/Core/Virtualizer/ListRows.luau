-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 33.6ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact085 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact085
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local _ = require(ViewRecycler.Core.DataSource)
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local DiagnosticsModule = require(ViewRecycler.Core.Diagnostics)
local _ = require(ViewRecycler.Core.Layout)
local PlacementTypesModule = require(ViewRecycler.Core.Placement.PlacementTypes)
local ShallowTableModule = require(ViewRecycler.Internal.ShallowTable)
local TypesModule = require(ViewRecycler.Core.Types)
local _ = require(ViewRecycler.Core.Recycling.SlotBinder)
local CloneFrozenFunction = ShallowTableModule.cloneFrozen
local ContainsEqualFunction = ShallowTableModule.containsEqual
local OptionalContainsEqualFunction = ShallowTableModule.optionalContainsEqual
local ItemLayoutKeys = TypesModule.ITEM_LAYOUT_KEYS
local ItemPlacementKeys = PlacementTypesModule.ITEM_PLACEMENT_KEYS
local Frozen = table.freeze({ firstIndex = 1, lastIndex = 0 })
local Frozen1 = table.freeze({})
local Frozen2 = table.freeze({})
local Frozen3 = table.freeze({
	hasViewportRelativePlacements = false,
	retainedItems = Frozen2,
	additionalItems = Frozen2,
	placements = Frozen1
})

local function sameRange(MountedRange, Frozen): boolean --[[ Line: 137 | Recovered 1 call inlined by the compiler ]]
	return MountedRange.firstIndex == Frozen.firstIndex and MountedRange.lastIndex == Frozen.lastIndex
end

local function measuresSameContent(p1, p2): boolean
	if p1 == p2 then
		return true
	else
		local ItemLayout = p1.itemLayout
		local ItemLayout1 = p2.itemLayout
		
		return p1.assignment == p2.assignment and (p1.pinnedPosition == p2.pinnedPosition and (ItemLayout.crossAxisIndex == ItemLayout1.crossAxisIndex and ItemLayout.crossAxisCount == ItemLayout1.crossAxisCount)) and ItemLayout.crossAxisSpacing == ItemLayout1.crossAxisSpacing
	end
end

local function resolveLayout(Tbl, ItemLayout, p1)
	-- upvalues: ContainsEqualFunction (copy), ItemLayoutKeys (copy), CloneFrozenFunction (copy)
	return if ItemLayout == nil or not ContainsEqualFunction(ItemLayout, Tbl, ItemLayoutKeys) then if table.isfrozen(Tbl) then Tbl elseif p1 then table.freeze(Tbl) else CloneFrozenFunction(Tbl) else ItemLayout
end

local function resolvePlacement(p1, ScrollOffset, State)
	-- upvalues: Frozen1 (copy), ContainsEqualFunction (copy), ItemPlacementKeys (copy), OptionalContainsEqualFunction (copy)
	local Tbl = Frozen1
	local Tbl1 = nil
	
	if p1 == nil or not p1.viewportRelative then
		if p1 ~= nil then
			Tbl = {
				mainAxisOffset = p1.mainAxisOffset,
				mainAxisLength = p1.mainAxisLength,
				mainAxisEndLimit = p1.mainAxisEndLimit,
				zIndex = p1.zIndex
			}
		end
	else
		local MainAxisEndLimit = p1.mainAxisEndLimit
		Tbl = {
			mainAxisOffset = ScrollOffset + (p1.mainAxisOffset or 0),
			mainAxisLength = p1.mainAxisLength,
			mainAxisEndLimit = if MainAxisEndLimit == nil then nil else ScrollOffset + MainAxisEndLimit,
			zIndex = p1.zIndex
		}
		Tbl1 = {
			viewportRelative = true,
			mainAxisOffset = p1.mainAxisOffset,
			mainAxisLength = p1.mainAxisLength,
			mainAxisEndLimit = MainAxisEndLimit,
			zIndex = p1.zIndex
		}
	end
	if State == nil or not ContainsEqualFunction(State.canvasPlacement, Tbl, ItemPlacementKeys) then
		if Tbl ~= Frozen1 then
			table.freeze(Tbl)
		end
	else
		Tbl = State.canvasPlacement
	end
	if State ~= nil and OptionalContainsEqualFunction(State.viewportPlacement, Tbl1, ItemPlacementKeys) then
		Tbl1 = State.viewportPlacement
		
		return Tbl, Tbl1
	end
	if Tbl1 ~= nil then
		table.freeze(Tbl1)
	end
	return Tbl, Tbl1
end

local Callback: ((any, any) -> any)? = nil
local sortByIndex = nil
local Callback1: ((any, any, any, any) -> ())? = nil

if FFlagViewRecyclerReact084 then
	Callback = function(p1, Row)
		local Index = Row.index
		
		return if Index == nil or Row.side then 0 elseif Index < p1.firstIndex then p1.firstIndex - Index else math.max(0, Index - p1.lastIndex)
	end
	
	sortByIndex = function(p1)
		for i = 2, #p1 do
			local v1 = p1[i]
			local i1: number = i
			while i1 > 1 and v1.index < p1[i1 - 1].index do
				p1[i1] = p1[i1 - 1]
				i1 -= 1
			end
			p1[i1] = v1
		end
	end
	
	Callback1 = function(List2, VisibleRange, List, List1)
		-- upvalues: sortByIndex (ref)
		local FirstIndex = VisibleRange.firstIndex
		local LastIndex = VisibleRange.lastIndex
		local Index = 0
		
		for _, Value in List2 do
			local Index1 = Value.index
			
			if Index1 == nil or Value.side or FirstIndex <= Index1 and Index1 <= LastIndex then
				Index += 1
				List2[Index] = Value
			elseif Index1 < FirstIndex then
				table.insert(List, Value)
			else
				table.insert(List1, Value)
			end
		end
		sortByIndex(List)
		sortByIndex(List1)
		local CountList = #List
		local Index2 = 1
		
		for i = Index + 1, #List2 do
			local Item = nil
			if CountList >= 1 and (List1[Index2] == nil or FirstIndex - List[CountList].index <= List1[Index2].index - LastIndex) then
				Item = List[CountList]
				CountList -= 1
			else
				Item = List1[Index2]
				Index2 += 1
			end
			List2[i] = Item
		end
		table.clear(List)
		table.clear(List1)
	end
end
return function(p2)
	-- upvalues: FFlagViewRecyclerReact084 (copy), Frozen (copy), Frozen3 (copy), Frozen2 (copy), FFlagViewRecyclerReact085 (copy), DataSourceChangeTypeModule (copy), TypesModule (copy), resolveLayout (copy), Frozen1 (copy), resolvePlacement (copy), Callback (ref), Callback1 (ref), DiagnosticsModule (copy), sameRange (copy)
	local SlotBinder = p2.slotBinder
	local IsReadyOnAssignment = if FFlagViewRecyclerReact084 then p2.isReadyOnAssignment else nil
	local Flag = false
	local T = {}
	local T1 = {}
	local IsLargestMatch = true
	local T2 = {}
	local Rows = {}
	local Flag1 = false
	local Frozen4 = Frozen
	local v2 = if FFlagViewRecyclerReact084 then nil else nil
	local ContentStartOffset = 0
	local Layout = nil
	local Frozen5 = Frozen3
	local Count = 0
	local Frozen6 = Frozen2
	local Flag2 = false
	local Flag3 = false
	local Flag4 = false
	local Tbl = {}
	local Arriving = false
	local v3 = nil
	local Frozen7 = Frozen
	
	local function knownRange() --[[ Line: 325 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref), Frozen4 (ref), v3 (ref), Frozen (upval), Frozen7 (ref)
		return if Flag1 then Frozen4 elseif v3 == nil then Frozen else Frozen7
	end
	
	local function noteDataChange(p3)
		-- upvalues: FFlagViewRecyclerReact085 (upval), Arriving (ref), Flag1 (ref), T (ref), DataSourceChangeTypeModule (upval), Flag2 (ref), Flag3 (ref), Tbl (copy), Frozen4 (ref), v3 (ref), Frozen (upval), Frozen7 (ref), TypesModule (upval), knownRange (copy)
		if FFlagViewRecyclerReact085 then
			Arriving = Flag1 and #T > 0
		end
		for _, Change in p3.changes do
			local Type = Change.type
			
			if Type == DataSourceChangeTypeModule.Reset then
				Flag2 = true
				Flag3 = true
			else
				if Type == DataSourceChangeTypeModule.Reorder then
					Flag2 = true
					continue
				end
				if Type == DataSourceChangeTypeModule.Update then
					for _, Key in Change.keys do
						Tbl[Key] = true
					end
				elseif Type == DataSourceChangeTypeModule.Insert then
					for _, Key1 in Change.keys do
						Tbl[Key1] = true
					end
					local KnownRangeResult = knownRange()
					
					if not Flag2 and not TypesModule.isIndexRangeEmpty(KnownRangeResult) and Change.index <= KnownRangeResult.lastIndex then
						Flag2 = true
					end
				elseif Type == DataSourceChangeTypeModule.Remove then
					local KnownRangeResult = knownRange()
					
					if not Flag2 and not TypesModule.isIndexRangeEmpty(KnownRangeResult) and Change.index <= KnownRangeResult.lastIndex then
						Flag2 = true
					end
				elseif Type == DataSourceChangeTypeModule.Move then
					local KnownRangeResult = knownRange()
					
					if not Flag2 and not TypesModule.isIndexRangeEmpty(KnownRangeResult) and math.min(Change.fromIndex, Change.toIndex) <= KnownRangeResult.lastIndex and KnownRangeResult.firstIndex <= math.max(Change.fromIndex, Change.toIndex) then
						Flag2 = true
					end
				end
			end
		end
	end
	
	local function publish(p4, ItemLayout, CanvasPlacement, ViewportPlacement, ContentStartOffset, Arriving): boolean
		local State = p4.state
		local Assignment = p4.assignment
		
		if State == nil or State.assignment ~= Assignment or State.index ~= p4.index or State.pinnedPosition ~= p4.pinnedPosition or State.itemLayout ~= ItemLayout or State.canvasPlacement ~= CanvasPlacement or State.viewportPlacement ~= ViewportPlacement or State.contentStartOffset ~= ContentStartOffset or State.arriving ~= Arriving or p4.record.itemView ~= p4.view then
			local Frozen = table.freeze({
				assignment = Assignment,
				index = p4.index,
				pinnedPosition = p4.pinnedPosition,
				itemLayout = ItemLayout,
				canvasPlacement = CanvasPlacement,
				viewportPlacement = ViewportPlacement,
				contentStartOffset = ContentStartOffset,
				arriving = Arriving
			})
			p4.state = Frozen
			p4.record = table.freeze({ itemView = p4.view, state = Frozen })
			
			return true
		else
			return false
		end
	end
	
	local Epoch = 0
	local DataSource = nil
	local Layout1 = nil
	local ScrollOffset = 0
	local ContentStartOffset1 = 0
	local Enabled = false
	local FirstIndex = 0
	local Smallest = 0
	local List = {}
	local Keys = {}
	local Count1 = 0
	local v4 = nil
	local v5 = nil
	
	if FFlagViewRecyclerReact084 then
		v4 = {}
		v5 = {}
	end
	local T3 = Frozen2
	local T4 = Frozen2
	local v6 = nil
	local Placements = {}
	
	local function enter(Key, Index, Value, ViewType)
		-- upvalues: Epoch (ref), Arriving (ref), Count1 (ref), List (copy)
		local Data = {
			side = false,
			entered = true,
			changed = true,
			key = Key,
			value = Value,
			viewType = ViewType,
			index = Index,
			epoch = Epoch,
			arriving = Arriving
		}
		Count1 += 1
		table.insert(List, Data)
		
		return Data
	end
	
	local function replace(p4, Value, ViewType)
		-- upvalues: Keys (copy), Epoch (ref), Arriving (ref), Count1 (ref), List (copy)
		table.insert(Keys, p4.key)
		local Data = {
			side = false,
			entered = true,
			changed = true,
			key = p4.key,
			value = Value,
			viewType = ViewType,
			index = p4.index,
			epoch = Epoch,
			arriving = Arriving
		}
		Count1 += 1
		table.insert(List, Data)
		Data.side = p4.side
		
		return Data
	end
	
	local function claim(p4, ItemKey) --[[ Line: 468 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: Epoch (ref)
		assert(p4.epoch ~= Epoch, `Virtualizer: duplicate key "{ItemKey}"`)
		p4.epoch = Epoch
		p4.entered = false
		p4.changed = false
	end
	
	local function enterIndex(Index)
		-- upvalues: DataSource (ref), T2 (ref), Epoch (ref), p2 (copy), Arriving (ref), Count1 (ref), List (copy), claim (copy)
		local ItemKey = DataSource.getItemKey(Index)
		local Entry = T2[ItemKey]
		
		if Entry == nil then
			local Item = DataSource.getItem(Index)
			local Data = {
				side = false,
				entered = true,
				changed = true,
				key = ItemKey,
				value = Item,
				viewType = p2.getItemViewType(Item, Index),
				index = Index,
				epoch = Epoch,
				arriving = Arriving
			}
			Count1 += 1
			table.insert(List, Data)
			
			return Data
		else
			claim(Entry, ItemKey)
			Entry.index = Index
			Entry.side = false
			
			return Entry
		end
	end
	
	local function reread(p4, Changed)
		-- upvalues: DataSource (ref), p2 (copy), Keys (copy), Epoch (ref), Arriving (ref), Count1 (ref), List (copy)
		local Index = p4.index
		
		if Index == nil or p4.entered then
			return nil
		end
		local Item = DataSource.getItem(Index)
		local ItemViewType = p2.getItemViewType(Item, Index)
		
		if ItemViewType == p4.viewType then
			table.insert(List, {
				key = p4.key,
				value = Item,
				viewType = ItemViewType,
				changed = Changed
			})
			
			return nil
		else
			table.insert(Keys, p4.key)
			local Data = {
				side = false,
				entered = true,
				changed = true,
				key = p4.key,
				value = Item,
				viewType = ItemViewType,
				index = p4.index,
				epoch = Epoch,
				arriving = Arriving
			}
			Count1 += 1
			table.insert(List, Data)
			Data.side = p4.side
			
			return Data
		end
	end
	
	local function restate(p4)
		-- upvalues: Placements (ref), resolveLayout (upval), Enabled (ref), v6 (ref), FirstIndex (ref), Smallest (ref), Layout1 (ref), Frozen1 (upval), resolvePlacement (upval), ScrollOffset (ref), publish (copy), ContentStartOffset1 (ref), T3 (ref), T4 (ref)
		local State = p4.state
		local ItemLayout = if State == nil then nil else State.itemLayout
		local Placement = Placements[p4.key]
		local Index = p4.index
		local ResolveLayoutResult = if Index == nil then resolveLayout({
			startOffset = 0,
			length = if Placement == nil then 0 else Placement.mainAxisLength or 0
		}, ItemLayout, true) elseif ItemLayout == nil or Enabled or State.index ~= Index then if v6 == nil or not (FirstIndex <= Index) or not (Index <= Smallest) then resolveLayout(Layout1.getItemLayout(Index), ItemLayout) else resolveLayout(v6[Index - FirstIndex + 1], ItemLayout, true) else ItemLayout
		local CanvasPlacement = Frozen1
		local ViewportPlacement = nil
		
		if Placement ~= nil or State ~= nil and State.canvasPlacement ~= Frozen1 then
			CanvasPlacement, ViewportPlacement = resolvePlacement(Placement, ScrollOffset, State)
		end
		if p4.arriving then
			local IsItemMeasuredFunction = Layout1.isItemMeasured
			p4.arriving = Index ~= nil and (not p4.side and (IsItemMeasuredFunction ~= nil and not IsItemMeasuredFunction(Index)))
		end
		if publish(p4, ResolveLayoutResult, CanvasPlacement, ViewportPlacement, ContentStartOffset1, p4.arriving) then
			if p4.entered then
				T3 = if table.isfrozen(T3) then {} else T3
				table.insert(T3, p4.record)
				
				return
			end
			T4 = if table.isfrozen(T4) then {} else T4
			table.insert(T4, p4.record)
		end
	end
	
	local KeepReadyViewsAhead = if FFlagViewRecyclerReact084 then function(List, p4, p5: number)
		-- upvalues: IsReadyOnAssignment (ref), Callback (upval), Rows (ref)
		local Callback1 = IsReadyOnAssignment
		local List1 = {}
		local List2 = {}
		
		for _, Row in List do
			local Index = Row.index
			local IsIndexBelow: boolean = p5 > 0 and Index < p4.firstIndex or p5 < 0 and p4.lastIndex < Index
			local IsIndexBelow1: boolean = Index < p4.firstIndex or Index > p4.lastIndex
			
			if Callback1(Row.view) then
				if IsIndexBelow or p5 == 0 and IsIndexBelow1 then
					table.insert(List2, { row = Row, distance = Callback(p4, Row) })
				end
			elseif not IsIndexBelow then
				table.insert(List1, { row = Row, distance = Callback(p4, Row) })
			end
		end
		if #List1 == 0 or #List2 == 0 then return end
		table.sort(List1, function(A, B): boolean
			return A.distance < B.distance
		end)
		table.sort(List2, function(A, B): boolean
			return B.distance < A.distance
		end)
		local T = {}
		local Row = nil
		
		for _, Value in List1 do
			Row = Value.row
			
			for i, Value1 in List2 do
				if not T[i] and Value1.row.viewType == Row.viewType then
					if p5 == 0 and Value1.distance <= Value.distance then break end
					T[i] = true
					local Row1 = Value1.row
					local View = Row.view
					Row.view = Row1.view
					Row1.view = View
					Rows[Row.view] = Row
					Rows[Row1.view] = Row1
					Row.entered = true
					Row1.entered = true
					break
				end
			end
		end
	end else nil
	
	local function release()
		-- upvalues: Flag1 (ref), Frozen2 (upval), IsLargestMatch (ref), T (ref), Flag2 (ref), v3 (ref), Frozen7 (ref), Frozen4 (ref), Arriving (ref), SlotBinder (copy), T1 (ref), T2 (ref), Rows (ref), Frozen (upval), FFlagViewRecyclerReact084 (upval), v2 (ref), Frozen5 (ref), Frozen3 (upval), Layout (ref), Frozen6 (ref)
		if not Flag1 then
			return Frozen2
		end
		if IsLargestMatch and #T > 0 and not Flag2 then
			local Buffer = table.create(#T)
			
			for i, Value in T do
				Buffer[i] = Value.key
			end
			v3 = Buffer
			Frozen7 = Frozen4
		else
			v3 = nil
		end
		Flag2 = false
		Arriving = false
		local ReleaseAllResult = SlotBinder.releaseAll()
		T = {}
		T1 = {}
		IsLargestMatch = true
		T2 = {}
		Rows = {}
		Flag1 = false
		Frozen4 = Frozen
		
		if FFlagViewRecyclerReact084 then
			v2 = nil
		end
		Frozen5 = Frozen3
		Layout = nil
		Frozen6 = Frozen2
		
		return ReleaseAllResult
	end
	
	return {
		noteDataChange = noteDataChange,
		invalidateKeys = function()
			-- upvalues: Flag2 (ref)
			Flag2 = true
		end,
		invalidatePayloads = function()
			-- upvalues: Flag3 (ref)
			Flag3 = true
		end,
		invalidateLayout = function()
			-- upvalues: Flag4 (ref)
			Flag4 = true
		end,
		apply = function(Keys1)
			-- upvalues: Flag (ref), DataSource (ref), Layout1 (ref), Frozen3 (upval), ScrollOffset (ref), ContentStartOffset1 (ref), Enabled (ref), Flag4 (ref), Layout (ref), ContentStartOffset (ref), Frozen4 (ref), Tbl (copy), Flag1 (ref), Flag2 (ref), Flag3 (ref), Frozen5 (ref), Arriving (ref), Count (ref), Epoch (ref), FirstIndex (ref), Smallest (ref), List (copy), Keys (copy), Count1 (ref), IsLargestMatch (ref), T (ref), T1 (ref), enterIndex (copy), v3 (ref), Frozen7 (ref), T2 (ref), p2 (copy), reread (copy), FFlagViewRecyclerReact084 (upval), IsReadyOnAssignment (ref), Callback1 (upval), v4 (ref), v5 (ref), SlotBinder (copy), Rows (ref), v2 (ref), KeepReadyViewsAhead (ref), T3 (ref), Frozen2 (upval), T4 (ref), v6 (ref), Placements (ref), restate (copy), Frozen6 (ref), DiagnosticsModule (upval), claim (copy), sameRange (upval)
			if Flag then
				return nil, nil
			end
			DataSource = Keys1.dataSource
			Layout1 = Keys1.layout
			local Plan = Keys1.plan or Frozen3
			local MountedRange = Keys1.mountedRange
			ScrollOffset = Keys1.scrollOffset
			ContentStartOffset1 = Keys1.contentStartOffset
			Enabled = Flag4 or Layout1 ~= Layout
			local IsNotContentStartOffsetMatch = ContentStartOffset1 ~= ContentStartOffset
			local Frozen = Frozen4
			local Inverted = not sameRange(MountedRange, Frozen)
			local HasNextEntry = next(Tbl) ~= nil
			
			if Flag1 and not Flag2 and not Flag3 and not Enabled and not IsNotContentStartOffsetMatch and not Inverted and not HasNextEntry and Plan == Frozen5 then
				Arriving = false
				
				return nil, nil
			end
			Count += 1
			Epoch = Count
			FirstIndex = MountedRange.firstIndex
			Smallest = math.min(MountedRange.lastIndex, (DataSource.getItemCount()))
			local Largest = math.max(0, Smallest - FirstIndex + 1)
			local Buffer = table.create(Largest)
			local List1 = {}
			table.clear(List)
			local List2 = {}
			table.clear(Keys)
			Count1 = 0
			local NoFlag1 = not Flag1 or (not IsLargestMatch or Flag2)
			local NoFlag1_1 = NoFlag1 or (Enabled or IsNotContentStartOffsetMatch)
			
			if NoFlag1 then
				local v7 = if Flag2 or Flag1 then nil else v3
				for i6 = FirstIndex, Smallest do
					local ItemKey = if v7 == nil or not (Frozen7.firstIndex <= i6) or not (i6 <= Frozen7.lastIndex) then DataSource.getItemKey(i6) else v7[i6 - Frozen7.firstIndex + 1]
					local Entry2 = T2[ItemKey]
					
					if Entry2 == nil then
						local Item = DataSource.getItem(i6)
						local NewI = i6 - FirstIndex + 1
						local Data1 = {
							side = false,
							entered = true,
							changed = true,
							key = ItemKey,
							value = Item,
							viewType = p2.getItemViewType(Item, i6),
							index = i6,
							epoch = Epoch,
							arriving = Arriving
						}
						Count1 += 1
						table.insert(List, Data1)
						Buffer[NewI] = Data1
					else
						claim(Entry2, ItemKey)
						Entry2.index = i6
						Entry2.side = false
						Buffer[i6 - FirstIndex + 1] = Entry2
					end
				end
				for _, Value4 in T2 do
					if Value4.epoch ~= Epoch then
						table.insert(List2, Value4)
					end
				end
			else
				local FirstIndex1: number = Frozen4.firstIndex
				local LastIndex: number = Frozen4.lastIndex
				local Largest1 = math.max(FirstIndex1, FirstIndex)
				local Smallest1 = math.min(LastIndex, Smallest)
				
				for i1 = FirstIndex1, math.min(LastIndex, FirstIndex - 1) do
					table.insert(List2, T[i1 - FirstIndex1 + 1])
				end
				for i2 = math.max(FirstIndex1, Smallest + 1), LastIndex do
					table.insert(List2, T[i2 - FirstIndex1 + 1])
				end
				for _, Value2 in T1 do
					table.insert(List2, Value2)
				end
				if Largest1 <= Smallest1 then
					table.move(T, Largest1 - FirstIndex1 + 1, Smallest1 - FirstIndex1 + 1, Largest1 - FirstIndex + 1, Buffer)
					
					for i3 = Largest1 - FirstIndex + 1, Smallest1 - FirstIndex + 1 do
						local BufferEntry = Buffer[i3]
						BufferEntry.epoch = Epoch
						BufferEntry.entered = false
						BufferEntry.changed = false
					end
				end
				for i4 = FirstIndex, math.min(Smallest, Largest1 - 1) do
					Buffer[i4 - FirstIndex + 1] = enterIndex(i4)
				end
				for i5 = math.max(FirstIndex, Smallest1 + 1), Smallest do
					Buffer[i5 - FirstIndex + 1] = enterIndex(i5)
				end
			end
			for _, RetainedItem in Plan.retainedItems do
				if RetainedItem.index < FirstIndex or Smallest < RetainedItem.index then
					local Entry3 = T2[RetainedItem.key]
					
					if Entry3 == nil then
						local Item = DataSource.getItem(RetainedItem.index)
						local Data = {
							side = false,
							entered = true,
							changed = true,
							key = RetainedItem.key,
							value = Item,
							viewType = p2.getItemViewType(Item, RetainedItem.index),
							index = RetainedItem.index,
							epoch = Epoch,
							arriving = Arriving
						}
						Count1 += 1
						table.insert(List, Data)
						Data.side = true
						table.insert(List1, Data)
					else
						claim(Entry3, RetainedItem.key)
						Entry3.index = RetainedItem.index
						Entry3.side = true
						table.insert(List1, Entry3)
					end
				end
			end
			for _, AdditionalItem in Plan.additionalItems do
				local Position = AdditionalItem.identity.position
				local PinnedItem = p2.getPinnedItem(Position)
				
				if PinnedItem ~= nil and PinnedItem.key == AdditionalItem.key then
					local Entry4 = T2[AdditionalItem.key]
					local Data = nil
					
					if Entry4 == nil then
						Data = {
							index = nil,
							side = false,
							entered = true,
							changed = true,
							key = AdditionalItem.key,
							value = PinnedItem.value,
							viewType = PinnedItem.itemViewType,
							epoch = Epoch,
							arriving = Arriving
						}
						Count1 += 1
						table.insert(List, Data)
					else
						claim(Entry4, AdditionalItem.key)
						Data = Entry4
						
						if Data.viewType == PinnedItem.itemViewType then
							if Data.value ~= PinnedItem.value then
								table.insert(List, {
									key = AdditionalItem.key,
									value = PinnedItem.value,
									viewType = PinnedItem.itemViewType
								})
							end
						else
							local Value7 = PinnedItem.value
							local ItemViewType = PinnedItem.itemViewType
							table.insert(Keys, Entry4.key)
							Data = {
								side = false,
								entered = true,
								changed = true,
								key = Entry4.key,
								value = Value7,
								viewType = ItemViewType,
								index = Entry4.index,
								epoch = Epoch,
								arriving = Arriving
							}
							Count1 += 1
							table.insert(List, Data)
							Data.side = Entry4.side
						end
					end
					Data.index = nil
					Data.side = true
					Data.pinnedPosition = Position
					Data.pinnedRevision = AdditionalItem.identity.revision
					table.insert(List1, Data)
				end
			end
			if Flag3 then
				for i11, Value9 in Buffer do
					Buffer[i11] = reread(Value9, false) or Value9
				end
				for i12, Value10 in List1 do
					List1[i12] = reread(Value10, false) or Value10
				end
			elseif HasNextEntry then
				for i in Tbl do
					local Entry5 = T2[i]
					
					if Entry5 ~= nil and Entry5.epoch == Epoch then
						local RereadResult = reread(Entry5, true)
						
						if RereadResult ~= nil then
							if Entry5.side then
								List1[table.find(List1, Entry5)] = RereadResult
							else
								Buffer[Entry5.index - FirstIndex + 1] = RereadResult
							end
						end
					end
				end
			end
			for _, Value1 in List2 do
				if Value1.epoch ~= Epoch then
					table.insert(Keys, Value1.key)
				end
			end
			local VisibleRange = nil
			
			if FFlagViewRecyclerReact084 then
				VisibleRange = Keys1.visibleRange
				
				if VisibleRange ~= nil and IsReadyOnAssignment ~= nil and Count1 > 1 then
					Callback1(List, VisibleRange, v4, v5)
				end
			end
			local ApplyResult = SlotBinder.apply(Keys, List)
			
			for _, Key in Keys do
				local Entry1 = T2[Key]
				T2[Key] = nil
				Rows[Entry1.view] = nil
			end
			for _, Value11 in ApplyResult.entered do
				T2[Value11.key] = Value11
				Rows[Value11.view] = Value11
			end
			for _, Value12 in ApplyResult.updated do
				Value12.changed = true
			end
			if FFlagViewRecyclerReact084 and (VisibleRange ~= nil and IsReadyOnAssignment ~= nil) then
				KeepReadyViewsAhead(Buffer, VisibleRange, if v2 == nil then 0 else math.sign(ScrollOffset - v2))
			end
			local Reassigned = #Keys - #ApplyResult.departed
			T3 = Frozen2
			T4 = Frozen2
			v6 = nil
			
			if Largest > 1 and Layout1.getItemLayouts ~= nil and (NoFlag1_1 and (Enabled or not Flag1) or Largest < Count1 * 2) then
				local Buffer1 = table.create(Largest)
				Layout1.getItemLayouts(FirstIndex, Smallest, Buffer1)
				v6 = Buffer1
			end
			Placements = Plan.placements
			local Placements1 = Frozen5.placements
			
			if NoFlag1_1 then
				for _, Value13 in Buffer do
					restate(Value13)
				end
			else
				for _, Value in Buffer do
					if Value.entered or Value.changed then
						restate(Value)
					end
				end
				for Placement in Placements do
					local Entry = T2[Placement]
					
					if Entry ~= nil and not Entry.side and not Entry.entered and not Entry.changed then
						restate(Entry)
					end
				end
				for i8 in Placements1 do
					local Entry6 = T2[i8]
					
					if Entry6 ~= nil and Placements[i8] == nil and not Entry6.side and (not Entry6.entered and not Entry6.changed) then
						restate(Entry6)
					end
				end
			end
			for _, Value8 in List1 do
				restate(Value8)
			end
			local Flag5: boolean = #Buffer ~= #T or (#List1 ~= #T1 or Inverted)
			
			if not Flag5 and NoFlag1 then
				for i, Value in Buffer do
					if T[i] ~= Value then
						Flag5 = true
						break
					end
				end
			end
			if not Flag5 then
				for i10, Value6 in List1 do
					if T1[i10] ~= Value6 then
						Flag5 = true
						break
					end
				end
			end
			T = Buffer
			T1 = List1
			IsLargestMatch = Largest == math.max(0, MountedRange.lastIndex - MountedRange.firstIndex + 1)
			Flag1 = true
			Frozen4 = MountedRange
			
			if FFlagViewRecyclerReact084 then
				v2 = ScrollOffset
			end
			ContentStartOffset = ContentStartOffset1
			Layout = Layout1
			Frozen5 = Plan
			Flag2 = false
			Flag3 = false
			Flag4 = false
			
			if HasNextEntry then
				table.clear(Tbl)
			end
			v3 = nil
			Arriving = false
			local Departed = ApplyResult.departed
			
			if not Flag5 and #T3 == 0 and #T4 == 0 and #Departed == 0 then
				return nil, nil
			end
			local Buffer2 = table.create(#T + #T1)
			
			for i7, Value3 in T do
				Buffer2[i7] = Value3.record
			end
			local CountT = #T
			
			for i9, Value5 in T1 do
				Buffer2[CountT + i9] = Value5.record
			end
			Frozen6 = table.freeze(Buffer2)
			local Touched = #T3 + #T4 + #Departed
			local Data = { entered = T3, updated = T4, departed = Departed }
			
			if Touched == 0 then
				return Data, nil
			else
				return Data, {
					kind = DiagnosticsModule.EventKind.ItemViewsSynchronized,
					retained = #Buffer2 - #T3 - #T4,
					reassigned = Reassigned,
					acquired = #T3 - Reassigned,
					released = #Departed,
					touched = Touched
				}
			end
		end,
		release = release,
		destroy = function()
			-- upvalues: Flag (ref), release (copy), v3 (ref), SlotBinder (copy)
			if not Flag then
				release()
				v3 = nil
				SlotBinder.destroy()
				Flag = true
			end
		end,
		isApplied = function()
			-- upvalues: Flag1 (ref)
			return Flag1
		end,
		getMountedViews = function()
			-- upvalues: Frozen6 (ref)
			return Frozen6
		end,
		validate = function(List)
			-- upvalues: Rows (ref), Flag4 (ref), T2 (ref)
			local List1 = {}
			local Count = 0
			
			for _, Value in List do
				local Row = Rows[Value.itemView]
				local State = Value.state
				
				if Row ~= nil then
					local State1 = Row.state
					local IsCrossAxisSpacingMatch = nil
					
					if State1 == State then
						IsCrossAxisSpacingMatch = true
					else
						local ItemLayout = State1.itemLayout
						local ItemLayout1 = State.itemLayout
						IsCrossAxisSpacingMatch = State1.assignment == State.assignment and (State1.pinnedPosition == State.pinnedPosition and (ItemLayout.crossAxisIndex == ItemLayout1.crossAxisIndex and (ItemLayout.crossAxisCount == ItemLayout1.crossAxisCount and ItemLayout.crossAxisSpacing == ItemLayout1.crossAxisSpacing)))
					end
					if IsCrossAxisSpacingMatch then
						Flag4 = Flag4 or Row.arriving
						table.insert(List1, {
							index = Row.index,
							key = Row.key,
							pinnedPosition = Row.pinnedPosition,
							pinnedRevision = Row.pinnedRevision,
							length = Value.length
						})
						continue
					end
				end
				if State.index == nil or State.pinnedPosition ~= nil or T2[State.assignment.key] ~= nil then
					Count += 1
				else
					table.insert(List1, {
						index = State.index,
						key = State.assignment.key,
						length = Value.length
					})
				end
			end
			return List1, Count
		end
	}
end