-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.8ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local ItemKeyRegistryModule = require(script.Parent.ItemKeyRegistry)
local MutationControllerModule = require(script.Parent.MutationController)

return function(p1, p2)
	-- upvalues: ItemKeyRegistryModule (copy), MutationControllerModule (copy), DataSourceChangeTypeModule (copy)
	local Copy = table.clone(p1 or {})
	local DataSourceSequence = ItemKeyRegistryModule.create(p2, "DataSource.sequence")
	local RebuildResult = DataSourceSequence.rebuild(Copy)
	local Tbl = {}
	local Count = 0
	
	local function record(ReplaceInfo) --[[ Line: 42 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: Count (ref), Tbl (copy)
		if Count > 0 then
			table.insert(Tbl, ReplaceInfo)
		end
	end
	
	local function undo(p3)
		-- upvalues: Copy (ref), RebuildResult (ref), DataSourceSequence (copy)
		local Kind = p3.kind
		
		if Kind == "insert" then
			table.remove(Copy, p3.index)
			table.remove(RebuildResult, p3.index)
			DataSourceSequence.release(p3.key)
			
			return
		end
		if Kind == "remove" then
			for i, Key in p3.keys do
				table.insert(Copy, p3.index + i - 1, p3.values[i])
				table.insert(RebuildResult, p3.index + i - 1, Key)
				DataSourceSequence.adopt(Key)
			end
		elseif Kind == "set" then
			Copy[p3.index] = p3.value
		else
			if Kind == "move" then
				local Removed = table.remove(Copy, p3.toIndex)
				local Removed1 = table.remove(RebuildResult, p3.toIndex)
				table.insert(Copy, p3.fromIndex, Removed)
				table.insert(RebuildResult, p3.fromIndex, Removed1)
				
				return
			end
			Copy = p3.values
			RebuildResult = p3.keys
			
			if p3.keyRegistry ~= nil then
				DataSourceSequence.restore(p3.keyRegistry)
			end
		end
	end
	
	local MutationControllerModuleResult = MutationControllerModule(function(): number
		-- upvalues: Copy (ref)
		return #Copy
	end, function(): number
		-- upvalues: Count (ref), Tbl (copy)
		Count += 1
		
		return #Tbl
	end, function(A: number)
		-- upvalues: Tbl (copy), undo (copy), Count (ref)
		for i = #Tbl, A + 1, -1 do
			undo(Tbl[i])
			Tbl[i] = nil
		end
		Count -= 1
		
		if Count == 0 then
			table.clear(Tbl)
		end
	end, function()
		-- upvalues: Count (ref), Tbl (copy)
		Count -= 1
		
		if Count == 0 then
			table.clear(Tbl)
		end
	end)
	local Data = nil
	Data = {
		getItemCount = function(): number
			-- upvalues: Copy (ref)
			return #Copy
		end,
		getItem = function(p4)
			-- upvalues: Copy (ref)
			return Copy[p4]
		end,
		getItemKey = function(p4)
			-- upvalues: RebuildResult (ref)
			return RebuildResult[p4]
		end,
		getItems = function(p4, p5)
			-- upvalues: Copy (ref)
			return table.move(Copy, p4, p5, 1, {})
		end,
		subscribe = MutationControllerModuleResult.subscribe,
		transaction = MutationControllerModuleResult.transaction
	}
	
	function Data.append(p4)
		-- upvalues: Data (ref), Copy (ref)
		Data.insert(#Copy + 1, p4)
	end
	
	function Data.prepend(p4)
		-- upvalues: Data (ref)
		Data.insert(1, p4)
	end
	
	function Data.insert(Index: number, p4)
		-- upvalues: Copy (ref), DataSourceSequence (copy), RebuildResult (ref), Count (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		assert(Index >= 1 and Index <= CountCopy + 1, "DataSource.sequence: insert index out of range")
		local ClaimResult = DataSourceSequence.claim(p4, Index)
		table.insert(Copy, Index, p4)
		table.insert(RebuildResult, Index, ClaimResult)
		local InsertInfo = { kind = "insert", index = Index, key = ClaimResult }
		record(InsertInfo)
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Insert,
			index = Index,
			keys = { ClaimResult }
		}, CountCopy)
	end
	
	function Data.remove(Index: number, p4)
		-- upvalues: Copy (ref), RebuildResult (ref), DataSourceSequence (copy), Count (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		local p5 = p4 or 1
		assert(p5 > 0 and Index >= 1 and Index + p5 - 1 <= CountCopy, "DataSource.sequence: remove range out of range")
		local Buffer = table.create(p5)
		local Buffer1 = table.create(p5)
		
		for i = 1, p5 do
			Buffer1[i] = table.remove(Copy, Index)
			local Removed = table.remove(RebuildResult, Index)
			Buffer[i] = Removed
			DataSourceSequence.release(Removed)
		end
		local RemoveInfo = {
			kind = "remove",
			index = Index,
			keys = Buffer,
			values = Buffer1
		}
		record(RemoveInfo)
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Remove,
			index = Index,
			keys = Buffer
		}, CountCopy)
	end
	
	function Data.setItem(Index: number, p6)
		-- upvalues: Copy (ref), RebuildResult (ref), DataSourceSequence (copy), Count (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		assert(Index >= 1 and Index <= CountCopy, "DataSource.sequence: setItem index out of range")
		local RebuildResultEntry = RebuildResult[Index]
		DataSourceSequence.assertPreserved(RebuildResultEntry, p6, Index)
		local SetInfo = { kind = "set", index = Index, value = Copy[Index] }
		record(SetInfo)
		Copy[Index] = p6
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Update,
			keys = { RebuildResultEntry }
		}, CountCopy)
	end
	
	function Data.moveItem(Index: number, ToIndex: number)
		-- upvalues: Copy (ref), RebuildResult (ref), Count (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		assert(Index >= 1 and Index <= CountCopy, "DataSource.sequence: moveItem source index out of range")
		assert(ToIndex >= 1 and ToIndex <= CountCopy, "DataSource.sequence: moveItem destination index out of range")
		
		if Index == ToIndex then return end
		local Removed = table.remove(RebuildResult, Index)
		table.insert(Copy, ToIndex, (table.remove(Copy, Index)))
		table.insert(RebuildResult, ToIndex, Removed)
		local MoveInfo = { kind = "move", fromIndex = Index, toIndex = ToIndex }
		record(MoveInfo)
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Move,
			fromIndex = Index,
			toIndex = ToIndex,
			key = Removed
		}, CountCopy)
	end
	
	function Data.reorder(List)
		-- upvalues: Copy (ref), RebuildResult (ref), Count (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		assert(#List == CountCopy, "DataSource.sequence: reorder must contain every key")
		local T = {}
		
		for i, Value in RebuildResult do
			T[Value] = Copy[i]
		end
		local Buffer = table.create(CountCopy)
		local Buffer1 = table.create(CountCopy)
		local T1 = {}
		
		for i1, Value1 in List do
			assert(T[Value1] ~= nil and T1[Value1] == nil, "DataSource.sequence: reorder must contain every key once")
			T1[Value1] = true
			Buffer[i1] = T[Value1]
			Buffer1[i1] = Value1
		end
		local ReplaceInfo = { kind = "replace", values = Copy, keys = RebuildResult }
		record(ReplaceInfo)
		Copy = Buffer
		RebuildResult = Buffer1
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Reorder,
			keys = table.clone(Buffer1)
		}, CountCopy)
	end
	
	function Data.replaceItems(Index: number, p6, p7)
		-- upvalues: Copy (ref), MutationControllerModuleResult (copy), Data (ref), RebuildResult (ref), DataSourceSequence (copy), Count (ref), Tbl (copy), DataSourceChangeTypeModule (upval), record (copy)
		assert(Index >= 1 and Index <= p6 and p6 <= #Copy, "DataSource.sequence: replaceItems range out of range")
		MutationControllerModuleResult.transaction(function()
			-- upvalues: Data (upval), Index (copy), p6 (copy), p7 (copy), Copy (upval), RebuildResult (upval), DataSourceSequence (upval), Count (upval), Tbl (upval), MutationControllerModuleResult (upval), DataSourceChangeTypeModule (upval), record (upval)
			Data.remove(Index, p6 - Index + 1)
			
			if #p7 == 0 then return end
			local CountCopy = #Copy
			local ReplaceInfo = {
				kind = "replace",
				values = Copy,
				keys = RebuildResult,
				keyRegistry = DataSourceSequence.snapshot()
			}
			record(ReplaceInfo)
			local Buffer = table.create(#p7)
			
			for i, Value in p7 do
				Buffer[i] = DataSourceSequence.claim(Value, Index + i - 1)
			end
			local Buffer1 = table.create(CountCopy + #p7)
			local Buffer2 = table.create(CountCopy + #p7)
			
			if Index > 1 then
				table.move(Copy, 1, Index - 1, 1, Buffer1)
				table.move(RebuildResult, 1, Index - 1, 1, Buffer2)
			end
			for i1, Value1 in p7 do
				local IndexDelta = Index + i1 - 1
				Buffer1[IndexDelta] = Value1
				Buffer2[IndexDelta] = Buffer[i1]
			end
			if Index <= CountCopy then
				table.move(Copy, Index, CountCopy, Index + #p7, Buffer1)
				table.move(RebuildResult, Index, CountCopy, Index + #p7, Buffer2)
			end
			Copy = Buffer1
			RebuildResult = Buffer2
			MutationControllerModuleResult.emit({
				type = DataSourceChangeTypeModule.Insert,
				index = Index,
				keys = Buffer
			}, CountCopy)
		end)
	end
	
	function Data.reset(Tbl1)
		-- upvalues: Copy (ref), Count (ref), DataSourceSequence (copy), RebuildResult (ref), Tbl (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), record (copy)
		local CountCopy = #Copy
		local Copy1 = table.clone(Tbl1)
		local SnapshotResult = if Count > 0 then DataSourceSequence.snapshot() else nil
		local RebuildResult1 = DataSourceSequence.rebuild(Copy1)
		local ReplaceInfo = {
			kind = "replace",
			values = Copy,
			keys = RebuildResult,
			keyRegistry = SnapshotResult
		}
		record(ReplaceInfo)
		Copy = Copy1
		RebuildResult = RebuildResult1
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Reset,
			keys = table.clone(RebuildResult1)
		}, CountCopy)
	end
	
	return Data
end