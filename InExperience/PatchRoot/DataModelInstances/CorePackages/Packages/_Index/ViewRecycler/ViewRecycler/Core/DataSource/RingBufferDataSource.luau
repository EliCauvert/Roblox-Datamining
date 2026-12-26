-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Types)
local ItemKeyRegistryModule = require(script.Parent.ItemKeyRegistry)
local MutationControllerModule = require(script.Parent.MutationController)
local ReadDenseRangeModule = require(script.Parent.readDenseRange)

return function(Index: number, p1, p2)
	-- upvalues: ItemKeyRegistryModule (copy), MutationControllerModule (copy), ReadDenseRangeModule (copy), DataSourceChangeTypeModule (copy)
	local Values: boolean = Index > 0 and Index % 1 == 0
	assert(Values, "DataSource.ringBuffer: capacity must be a positive integer")
	local p3 = p1 or {}
	assert(#p3 <= Index, "DataSource.ringBuffer: initial values exceed capacity")
	Values = {}
	local Keys = {}
	local DataSourceRingBuffer = ItemKeyRegistryModule.create(p2, "DataSource.ringBuffer")
	local RebuildResult = DataSourceRingBuffer.rebuild(p3)
	local Head = 1
	local CountP1_1 = #p3
	
	for i, Value in p3 do
		Values[i] = Value
		Keys[i] = RebuildResult[i]
	end
	local MutationControllerModuleResult = MutationControllerModule(function()
		-- upvalues: CountP1_1 (ref)
		return CountP1_1
	end, function()
		-- upvalues: Values (ref), Keys (ref), Head (ref), CountP1_1 (ref), DataSourceRingBuffer (copy)
		return {
			values = table.clone(Values),
			keys = table.clone(Keys),
			head = Head,
			count = CountP1_1,
			keyRegistry = DataSourceRingBuffer.snapshot()
		}
	end, function(p4)
		-- upvalues: Values (ref), Keys (ref), Head (ref), CountP1_1 (ref), DataSourceRingBuffer (copy)
		Values = p4.values
		Keys = p4.keys
		Head = p4.head
		CountP1_1 = p4.count
		DataSourceRingBuffer.restore(p4.keyRegistry)
	end)
	
	local function physical(p4): number --[[ Line: 60 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Head (ref), Index (copy)
		return (Head + p4 - 2) % Index + 1
	end
	
	local v1 = nil
	v1 = {
		getItemCount = function()
			-- upvalues: CountP1_1 (ref)
			return CountP1_1
		end,
		getItem = function(p4)
			-- upvalues: Values (ref), Head (ref), Index (copy), physical (copy)
			return Values[physical(p4)]
		end,
		getItemKey = function(p4)
			-- upvalues: Keys (ref), Head (ref), Index (copy), physical (copy)
			return Keys[physical(p4)]
		end,
		getItems = function(p4, p5)
			-- upvalues: ReadDenseRangeModule (upval), CountP1_1 (ref), v1 (ref)
			return ReadDenseRangeModule(CountP1_1, v1.getItem, p4, p5)
		end,
		subscribe = MutationControllerModuleResult.subscribe,
		transaction = MutationControllerModuleResult.transaction,
		push = function(p4)
			-- upvalues: CountP1_1 (ref), Index (copy), Head (ref), Keys (ref), DataSourceRingBuffer (copy), Values (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval), physical (copy)
			local Count: number = CountP1_1
			
			if CountP1_1 == Index then
				local Head1: number = Head
				local Key = Keys[Head1]
				local ReplaceResult = DataSourceRingBuffer.replace(Key, p4, Index)
				Values[Head1] = p4
				Keys[Head1] = ReplaceResult
				Head = Head % Index + 1
				MutationControllerModuleResult.emitMany({
					{
						index = 1,
						type = DataSourceChangeTypeModule.Remove,
						keys = { Key }
					},
					{
						type = DataSourceChangeTypeModule.Insert,
						index = Index,
						keys = { ReplaceResult }
					}
				}, Count)
			else
				local ClaimResult = DataSourceRingBuffer.claim(p4, CountP1_1 + 1)
				local PhysicalResult: number = physical(CountP1_1 + 1)
				Values[PhysicalResult] = p4
				Keys[PhysicalResult] = ClaimResult
				CountP1_1 += 1
				MutationControllerModuleResult.emit({
					type = DataSourceChangeTypeModule.Insert,
					index = CountP1_1,
					keys = { ClaimResult }
				}, Count)
			end
		end,
		clear = function()
			-- upvalues: CountP1_1 (ref), Values (ref), Keys (ref), DataSourceRingBuffer (copy), Head (ref), MutationControllerModuleResult (copy), DataSourceChangeTypeModule (upval)
			local Count: number = CountP1_1
			
			if Count ~= 0 then
				Values = {}
				Keys = {}
				DataSourceRingBuffer.clear()
				Head = 1
				CountP1_1 = 0
				MutationControllerModuleResult.emit({ type = DataSourceChangeTypeModule.Reset, keys = {} }, Count)
			end
		end
	}
	
	return v1
end