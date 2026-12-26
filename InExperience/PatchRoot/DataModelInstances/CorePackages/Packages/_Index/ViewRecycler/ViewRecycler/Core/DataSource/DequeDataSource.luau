-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local ItemKeyRegistryModule = require(script.Parent.ItemKeyRegistry)
local MutationControllerModule = require(script.Parent.MutationController)
local ReadDenseRangeModule = require(script.Parent.readDenseRange)

return function(p1, p2)
	-- upvalues: ItemKeyRegistryModule (copy), MutationControllerModule (copy), ReadDenseRangeModule (copy), DataSourceChangeTypeModule (copy)
	local p3 = p1 or {}
	local Values = {}
	local Keys = {}
	local DataSourceDeque = ItemKeyRegistryModule.create(p2, "DataSource.deque")
	local RebuildResult = DataSourceDeque.rebuild(p3)
	local Largest = math.max(8, #p3)
	local Head = 1
	local CountP0_1 = #p3
	
	for i, Value in p3 do
		Values[i] = Value
		Keys[i] = RebuildResult[i]
	end
	local MutationControllerModuleResult = MutationControllerModule(function()
		-- upvalues: CountP0_1 (ref)
		return CountP0_1
	end, function()
		-- upvalues: Values (ref), Keys (ref), Largest (ref), Head (ref), CountP0_1 (ref), DataSourceDeque (copy)
		return {
			values = table.clone(Values),
			keys = table.clone(Keys),
			capacity = Largest,
			head = Head,
			count = CountP0_1,
			keyRegistry = DataSourceDeque.snapshot()
		}
	end, function(p4)
		-- upvalues: Values (ref), Keys (ref), Largest (ref), Head (ref), CountP0_1 (ref), DataSourceDeque (copy)
		Values = p4.values
		Keys = p4.keys
		Largest = p4.capacity
		Head = p4.head
		CountP0_1 = p4.count
		DataSourceDeque.restore(p4.keyRegistry)
	end)
	
	local function physical(Count): number --[[ Line: 66 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: Head (ref), Largest (ref)
		return (Head + Count - 2) % Largest + 1
	end
	
	local function ensureCapacity(A)
		-- upvalues: Largest (ref), CountP0_1 (ref), Values (ref), Head (ref), Keys (ref), physical (copy)
		if A <= Largest then return end
		local ScaledLargest = Largest * 2
		while ScaledLargest < A do
			ScaledLargest *= 2
		end
		local T = {}
		local T1 = {}
		
		for i = 1, CountP0_1 do
			T[i] = Values[physical(i)]
			T1[i] = Keys[physical(i)]
		end
		Values = T
		Keys = T1
		Largest = ScaledLargest
		Head = 1
	end
	
	local function claimMany(p4, p5)
		-- upvalues: DataSourceDeque (copy)
		local Buffer = table.create(#p4)
		local Packed = table.pack(pcall(function()
			-- upvalues: p4 (copy), Buffer (copy), DataSourceDeque (upval), p5 (copy)
			for i, Value in p4 do
				Buffer[i] = DataSourceDeque.claim(Value, p5 + i - 1)
			end
		end))
		
		if not Packed[1] then
			for _, Value in Buffer do
				DataSourceDeque.release(Value)
			end
			error(Packed[2], 0)
		end
		return Buffer
	end
	
	local v1 = nil
	v1 = {
		getItemCount = function()
			-- upvalues: CountP0_1 (ref)
			return CountP0_1
		end,
		getItem = function(p6)
			-- upvalues: Values (ref), Head (ref), Largest (ref), physical (copy)
			return Values[physical(p6)]
		end,
		getItemKey = function(p6)
			-- upvalues: Keys (ref), Head (ref), Largest (ref), physical (copy)
			return Keys[physical(p6)]
		end,
		getItems = function(p6, p7)
			-- upvalues: ReadDenseRangeModule (upval), CountP0_1 (ref), v1 (ref)
			return ReadDenseRangeModule(CountP0_1, v1.getItem, p6, p7)
		end,
		subscribe = MutationControllerModuleResult.subscribe,
		transaction = MutationControllerModuleResult.transaction
	}
	
	function v1.pushFront(p6)
		-- upvalues: v1 (ref)
		v1.pushFrontMany({ p6 })
	end
	
	function v1.pushBack(p6)
		-- upvalues: v1 (ref)
		v1.pushBackMany({ p6 })
	end
	
	function v1.pushFrontMany(List)
		-- upvalues: CountP0_1 (ref), claimMany (copy), ensureCapacity (copy), Head (ref), Largest (ref), Values (ref), Keys (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval)
		local CountList = #List
		
		if CountList == 0 then return end
		local Count: number = CountP0_1
		local ClaimManyResult = claimMany(List, 1)
		ensureCapacity(CountP0_1 + CountList)
		Head = (Head - CountList - 1) % Largest + 1
		
		for i, Value in List do
			local NewHead = (Head + i - 2) % Largest + 1
			Values[NewHead] = Value
			Keys[NewHead] = ClaimManyResult[i]
		end
		CountP0_1 += CountList
		MutationControllerModuleResult.emit({
			index = 1,
			type = DataSourceChangeTypeModule.Insert,
			keys = ClaimManyResult
		}, Count)
	end
	
	function v1.pushBackMany(List)
		-- upvalues: CountP0_1 (ref), claimMany (copy), ensureCapacity (copy), Head (ref), Largest (ref), Values (ref), Keys (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), physical (copy)
		local CountList = #List
		
		if CountList == 0 then return end
		local Count: number = CountP0_1
		local ClaimManyResult = claimMany(List, CountP0_1 + 1)
		ensureCapacity(CountP0_1 + CountList)
		
		for i, Value in List do
			local PhysicalResult: number = physical(CountP0_1 + i)
			Values[PhysicalResult] = Value
			Keys[PhysicalResult] = ClaimManyResult[i]
		end
		CountP0_1 += CountList
		MutationControllerModuleResult.emit({
			type = DataSourceChangeTypeModule.Insert,
			index = Count + 1,
			keys = ClaimManyResult
		}, Count)
	end
	
	function v1.popFront()
		-- upvalues: CountP0_1 (ref), Values (ref), Head (ref), Keys (ref), DataSourceDeque (copy), Largest (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval)
		if CountP0_1 == 0 then
			return nil
		else
			local Count: number = CountP0_1
			local Value = Values[Head]
			Values[Head] = nil
			local Key = Keys[Head]
			Keys[Head] = nil
			DataSourceDeque.release(Key)
			Head = Head % Largest + 1
			CountP0_1 -= 1
			MutationControllerModuleResult.emit({
				index = 1,
				type = DataSourceChangeTypeModule.Remove,
				keys = { Key }
			}, Count)
			
			return Value
		end
	end
	
	function v1.popBack()
		-- upvalues: CountP0_1 (ref), Head (ref), Largest (ref), Values (ref), Keys (ref), DataSourceDeque (copy), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), physical (copy)
		if CountP0_1 == 0 then
			return nil
		else
			local Index: number = CountP0_1
			local PhysicalResult: number = physical(CountP0_1)
			local Value = Values[PhysicalResult]
			Values[PhysicalResult] = nil
			local Key = Keys[PhysicalResult]
			Keys[PhysicalResult] = nil
			DataSourceDeque.release(Key)
			CountP0_1 -= 1
			MutationControllerModuleResult.emit({
				type = DataSourceChangeTypeModule.Remove,
				index = Index,
				keys = { Key }
			}, Index)
			
			return Value
		end
	end
	
	function v1.setItem(p6: number, p7)
		-- upvalues: CountP0_1 (ref), Head (ref), Largest (ref), Keys (ref), DataSourceDeque (copy), Values (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), physical (copy)
		local Count = CountP0_1
		assert(p6 >= 1 and p6 <= Count, "DataSource.deque: setItem index out of range")
		local PhysicalResult: number = physical(p6)
		local Key = Keys[PhysicalResult]
		DataSourceDeque.assertPreserved(Key, p7, p6)
		Values[PhysicalResult] = p7
		MutationControllerModuleResult.emit({ type = DataSourceChangeTypeModule.Update, keys = { Key } }, Count)
	end
	
	return v1
end