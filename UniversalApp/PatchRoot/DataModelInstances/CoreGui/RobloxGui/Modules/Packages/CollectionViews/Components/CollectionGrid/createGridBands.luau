local Parent = script:FindFirstAncestor("CollectionViews").Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local CreateCellSizesModule = require(script.Parent.createCellSizes)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return function(p1)
	-- upvalues: CreateCellSizesModule (copy), SignalsModule (copy), GetFocusManagerFunction (copy), TypedTutilsModule (copy)
	local GeometryFunction = p1.geometry
	local ItemsPerRowFunction = p1.itemsPerRow
	local CellSizesModule = CreateCellSizesModule(GeometryFunction, ItemsPerRowFunction)
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), SignalsModule (upval), GeometryFunction (copy)
		local Entry = t[Key]
		
		if Entry then
			return Entry
		else
			local Computed = SignalsModule.createComputed(function(p2): UDim2
				-- upvalues: GeometryFunction (upval), Key (copy)
				local v1 = GeometryFunction(p2)
				
				return UDim2.new(1, 0, 0, Key * v1.itemHeight + (Key - 1) * v1.rowGap)
			end)
			t[Key] = Computed
			
			return Computed
		end
	end
	
	local function onFocusCellMounted(p2)
		-- upvalues: GetFocusManagerFunction (upval), p1 (copy)
		if p2 ~= nil then
			GetFocusManagerFunction().requestFocus(p2, function(_)
				-- upvalues: p1 (upval)
				p1.onFocusTargetTaken()
			end)
			
			return
		end
	end
	
	local t1 = {}
	
	local function stateOf(Key)
		-- upvalues: t1 (copy), p1 (copy), SignalsModule (upval), TypedTutilsModule (upval)
		local Entry = t1[Key]
		
		if Entry then
			return Entry
		else
			local List = {}
			
			local function _(p2, p3)
				-- upvalues: List (copy), p1 (upval), Key (copy)
				if p2 == nil then
					local Removed: () -> () = table.remove(List)
					
					if Removed then
						Removed()
						
						return
					end
				else
					table.insert(List, p1.onMountBand(Key, p3))
				end
			end
			
			local list = { 0, -1 }
			local v1 = nil
			local config = {
				onFrameChanged = function(p2)
					-- upvalues: List (copy), p1 (upval), Key (copy)
					if p2 == nil then
						local Removed: () -> () = table.remove(List)
						
						if Removed then
							Removed()
							
							return
						end
					else
						table.insert(List, p1.onMountBand(Key, false))
					end
				end,
				onListRowFrameChanged = function(p2)
					-- upvalues: List (copy), p1 (upval), Key (copy)
					if p2 == nil then
						local Removed: () -> () = table.remove(List)
						
						if Removed then
							Removed()
							
							return
						end
					else
						table.insert(List, p1.onMountBand(Key, true))
					end
				end,
				cellsFor = function(p2, p3)
					-- upvalues: v1 (ref), list (ref), SignalsModule (upval), p1 (upval), TypedTutilsModule (upval)
					if v1 == nil or list[1] ~= p2 or list[2] ~= p3 then
						local Computed = nil
						
						local function v23(p4)
							-- upvalues: Computed (ref), SignalsModule (upval), p3 (copy), p1 (upval), p2 (copy), TypedTutilsModule (upval)
							if Computed == nil then
								Computed = SignalsModule.createComputed(function(p5)
									-- upvalues: p3 (upval), p1 (upval), p2 (upval)
									local CellOfResults = {}
									
									for i = 1, p3 do
										local CellOfResult = p1.cellOf(p2 + i - 1, p5)
										
										if CellOfResult == nil then break end
										CellOfResults[i] = CellOfResult
									end
									return CellOfResults
								end, TypedTutilsModule.shallowEqual)
							end
							return Computed(p4)
						end
						
						list = { p2, p3 }
						v1 = v23
						
						return v23
					else
						return v1
					end
				end
			}
			t1[Key] = config
			
			return config
		end
	end
	
	local t2 = {}
	
	local function recordOf(p2, p3)
		-- upvalues: ItemsPerRowFunction (copy), p1 (copy), stateOf (copy), t2 (copy), CellSizesModule (copy), t (copy), SignalsModule (upval), GeometryFunction (copy), onFocusCellMounted (copy)
		local ItemsPerRowResult = ItemsPerRowFunction(p3)
		local FirstIndex: number = p2.firstIndex
		local LastIndex: number = p2.lastIndex
		local NewFirstIndex = (FirstIndex - 1) * ItemsPerRowResult + 1
		local ScaledItemsPerRowResult = ItemsPerRowResult * (LastIndex - FirstIndex + 1)
		local FocusSlot: number? = nil
		local FocusTargetIndexResult: number = p1.focusTargetIndex(p3)
		
		if FocusTargetIndexResult ~= nil and NewFirstIndex <= FocusTargetIndexResult and FocusTargetIndexResult < NewFirstIndex + ScaledItemsPerRowResult then
			FocusSlot = FocusTargetIndexResult - NewFirstIndex + 1
		end
		local StateOfResult = stateOf(p2.key)
		local CellsForResult = StateOfResult.cellsFor(NewFirstIndex, ScaledItemsPerRowResult)
		local StampFunction = p1.stamp
		local StampResult = if StampFunction then StampFunction(p3) else nil
		local Entry = t2[p2.key]
		
		if Entry and Entry.firstIndex == FirstIndex and Entry.lastIndex == LastIndex and Entry.columns == ItemsPerRowResult and Entry.focusSlot == FocusSlot and Entry.cells == CellsForResult and Entry.stamp == StampResult then
			return Entry
		end
		local config = {
			key = p2.key,
			firstIndex = FirstIndex,
			lastIndex = LastIndex,
			columns = ItemsPerRowResult,
			cells = CellsForResult,
			focusSlot = FocusSlot,
			cellPadding = CellSizesModule.cellPadding,
			cellSize = CellSizesModule.cellSize
		}
		local NewLastIndex = LastIndex - FirstIndex + 1
		local Entry1 = t[NewLastIndex]
		local BandSize = nil
		
		if Entry1 then
			BandSize = Entry1
		else
			local Computed = SignalsModule.createComputed(function(p4): UDim2
				-- upvalues: GeometryFunction (upval), NewLastIndex (copy)
				local v2 = GeometryFunction(p4)
				
				return UDim2.new(1, 0, 0, NewLastIndex * v2.itemHeight + (NewLastIndex - 1) * v2.rowGap)
			end)
			t[NewLastIndex] = Computed
			BandSize = Computed
		end
		config.bandSize = BandSize
		config.onFrameChanged = StateOfResult.onFrameChanged
		config.onListRowFrameChanged = StateOfResult.onListRowFrameChanged
		config.onFocusCellMounted = onFocusCellMounted
		config.stamp = StampResult
		
		return config
	end
	
	return {
		recordOf = function(p2, p3)
			-- upvalues: recordOf (copy), t2 (copy)
			local RecordOfResult = recordOf(p2, p3)
			t2[p2.key] = RecordOfResult
			
			return RecordOfResult
		end,
		keep = function(p2)
			-- upvalues: t2 (copy), t1 (copy)
			for i in t2 do
				if not p2[i] then
					t2[i] = nil
					t1[i] = nil
				end
			end
		end
	}
end