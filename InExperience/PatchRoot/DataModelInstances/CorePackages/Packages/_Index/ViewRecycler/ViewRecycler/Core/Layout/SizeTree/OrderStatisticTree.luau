-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local _ = require(script.Parent.ISizeTree)
local WeightedOrderStatisticTreeModule = require(script.Parent.WeightedOrderStatisticTree)

local function prefixSumUpTo(Balanced, A: number, EstimatedItemLength)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), prefixSumUpTo (copy), FFlagViewRecyclerReact084 (copy)
	if Balanced == nil or A <= 0 then
		return 0
	end
	local NewNodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left) + 1
	
	if A < NewNodeItemCountResult then
		return prefixSumUpTo(Balanced.left, A, EstimatedItemLength)
	else
		return if NewNodeItemCountResult < A then WeightedOrderStatisticTreeModule.nodeEffectiveSum(Balanced.left, EstimatedItemLength) + ((if FFlagViewRecyclerReact084 then Balanced.measuredSize or Balanced.estimatedSize else Balanced.measuredSize) or EstimatedItemLength) + prefixSumUpTo(Balanced.right, A - NewNodeItemCountResult, EstimatedItemLength) else WeightedOrderStatisticTreeModule.nodeEffectiveSum(Balanced.left, EstimatedItemLength) + ((if FFlagViewRecyclerReact084 then Balanced.measuredSize or Balanced.estimatedSize else Balanced.measuredSize) or EstimatedItemLength)
	end
end

local function rankAtPrefixSum(Balanced, p1, EstimatedItemLength)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), rankAtPrefixSum (copy), FFlagViewRecyclerReact084 (copy)
	if Balanced == nil then
		return 0
	end
	local NodeEffectiveSumResult = WeightedOrderStatisticTreeModule.nodeEffectiveSum(Balanced.left, EstimatedItemLength)
	
	if p1 < NodeEffectiveSumResult then
		return rankAtPrefixSum(Balanced.left, p1, EstimatedItemLength)
	end
	local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
	local MeasuredSize = (if FFlagViewRecyclerReact084 then Balanced.measuredSize or Balanced.estimatedSize else Balanced.measuredSize) or EstimatedItemLength
	
	if p1 < NodeEffectiveSumResult + MeasuredSize then
		return NodeItemCountResult + 1
	else
		local RankAtPrefixSumResult = rankAtPrefixSum(Balanced.right, p1 - NodeEffectiveSumResult - MeasuredSize, EstimatedItemLength)
		
		return if RankAtPrefixSumResult == 0 then 0 else NodeItemCountResult + 1 + RankAtPrefixSumResult
	end
end

local function entryAtPrefixSum(Balanced, p1, EstimatedItemLength)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), entryAtPrefixSum (copy), FFlagViewRecyclerReact084 (copy)
	if Balanced == nil then
		return 0, 0, 0
	end
	local NodeEffectiveSumResult = WeightedOrderStatisticTreeModule.nodeEffectiveSum(Balanced.left, EstimatedItemLength)
	
	if p1 < NodeEffectiveSumResult then
		return entryAtPrefixSum(Balanced.left, p1, EstimatedItemLength)
	end
	local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
	local MeasuredSize = (if FFlagViewRecyclerReact084 then Balanced.measuredSize or Balanced.estimatedSize else Balanced.measuredSize) or EstimatedItemLength
	
	if p1 < NodeEffectiveSumResult + MeasuredSize then
		return NodeItemCountResult + 1, NodeEffectiveSumResult, MeasuredSize
	end
	local EntryAtPrefixSumResult, EntryAtPrefixSumResult2, EntryAtPrefixSumResult3 = entryAtPrefixSum(Balanced.right, p1 - NodeEffectiveSumResult - MeasuredSize, EstimatedItemLength)
	
	if EntryAtPrefixSumResult == 0 then
		return 0, 0, 0
	else
		return NodeItemCountResult + 1 + EntryAtPrefixSumResult, NodeEffectiveSumResult + MeasuredSize + EntryAtPrefixSumResult2, EntryAtPrefixSumResult3
	end
end

return {
	new = function(p1)
		-- upvalues: WeightedOrderStatisticTreeModule (copy), prefixSumUpTo (copy), rankAtPrefixSum (copy), FFlagViewRecyclerReact084 (copy), entryAtPrefixSum (copy)
		local InsertUnitAtResult = nil
		local p2 = p1 or 0
		
		local function length()
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref)
			return WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult)
		end
		
		local function prefixSum(A: number)
			-- upvalues: prefixSumUpTo (upval), InsertUnitAtResult (ref), p2 (ref)
			return if A <= 1 then 0 else prefixSumUpTo(InsertUnitAtResult, A - 1, p2)
		end
		
		local function indexAtPrefixSum(A: number)
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), p2 (ref), rankAtPrefixSum (upval)
			local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult)
			
			if NodeItemCountResult == 0 or A <= 0 then
				return 1
			elseif WeightedOrderStatisticTreeModule.nodeEffectiveSum(InsertUnitAtResult, p2) <= A then
				return NodeItemCountResult + 1
			else
				return rankAtPrefixSum(InsertUnitAtResult, A, p2)
			end
		end
		
		local function getEntryAtPrefixSum(A: number)
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref), entryAtPrefixSum (upval)
			local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult)
			
			if NodeItemCountResult == 0 then
				return 1, 0, 0
			elseif not (A <= 0) then
				local NodeEffectiveSumResult = WeightedOrderStatisticTreeModule.nodeEffectiveSum(InsertUnitAtResult, p2)
				
				if NodeEffectiveSumResult <= A then
					return NodeItemCountResult + 1, NodeEffectiveSumResult, 0
				else
					return entryAtPrefixSum(InsertUnitAtResult, A, p2)
				end
			elseif FFlagViewRecyclerReact084 then
				return 1, 0, WeightedOrderStatisticTreeModule.unitSizeAt(InsertUnitAtResult, 1, p2)
			else
				return 1, 0, WeightedOrderStatisticTreeModule.measuredAt(InsertUnitAtResult, 1) or p2
			end
		end
		
		local function getSize(A: number)
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref)
			if A < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult) < A then
				return 0
			elseif FFlagViewRecyclerReact084 then
				return WeightedOrderStatisticTreeModule.unitSizeAt(InsertUnitAtResult, A, p2)
			else
				return WeightedOrderStatisticTreeModule.measuredAt(InsertUnitAtResult, A) or p2
			end
		end
		
		local function fillRange(p3, p4, p5)
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), p2 (ref)
			WeightedOrderStatisticTreeModule.fillRangeFromNode(InsertUnitAtResult, 0, 0, p3, p4, p2, p5)
			
			for i = #p5, p4 - p3 + 2, -1 do
				p5[i] = nil
			end
		end
		
		local function update(p6, p7)
			-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref)
			WeightedOrderStatisticTreeModule.updateUnitAt(InsertUnitAtResult, p6, p7)
		end
		
		local Insert = if FFlagViewRecyclerReact084 then function(p6, p7, p8)
			-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			InsertUnitAtResult = WeightedOrderStatisticTreeModule.insertUnitAt(InsertUnitAtResult, p6, p7, p8)
		end else function(p6, p7)
			-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			InsertUnitAtResult = WeightedOrderStatisticTreeModule.insertUnitAt(InsertUnitAtResult, p6, p7)
		end
		
		local function remove(p6)
			-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			InsertUnitAtResult = WeightedOrderStatisticTreeModule.removeUnitAt(InsertUnitAtResult, p6)
		end
		
		local function buildFromArray(List)
			-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			local Buffer = table.create(#List)
			
			for i, MeasuredSize in List do
				Buffer[i] = { itemCount = 1, measuredSize = MeasuredSize }
			end
			InsertUnitAtResult = WeightedOrderStatisticTreeModule.buildBalanced(Buffer, 1, #Buffer)
		end
		
		local SetItemEstimate: ((number, any) -> boolean)? = nil
		local buildFromMeasurements = nil
		
		if FFlagViewRecyclerReact084 then
			SetItemEstimate = function(p6: number, p7): boolean
				-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref)
				if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult) < p6 or WeightedOrderStatisticTreeModule.estimatedAt(InsertUnitAtResult, p6) == p7 then
					return false
				else
					local MeasuredAtResult = WeightedOrderStatisticTreeModule.measuredAt(InsertUnitAtResult, p6)
					local UnitSizeAtResult = if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult) < p6 then 0 elseif FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.unitSizeAt(InsertUnitAtResult, p6, p2) else WeightedOrderStatisticTreeModule.measuredAt(InsertUnitAtResult, p6) or p2
					InsertUnitAtResult = WeightedOrderStatisticTreeModule.removeUnitAt(InsertUnitAtResult, p6)
					InsertUnitAtResult = WeightedOrderStatisticTreeModule.insertUnitAt(InsertUnitAtResult, p6, MeasuredAtResult, p7)
					
					return (if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult) < p6 then 0 elseif FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.unitSizeAt(InsertUnitAtResult, p6, p2) else WeightedOrderStatisticTreeModule.measuredAt(InsertUnitAtResult, p6) or p2) ~= UnitSizeAtResult
				end
			end
			
			buildFromMeasurements = function(p6, Callback, Callback1)
				-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
				local Buffer = table.create(p6)
				
				for i = 1, p6 do
					Buffer[i] = {
						itemCount = 1,
						measuredSize = Callback(i),
						estimatedSize = if Callback1 == nil then nil else Callback1(i)
					}
				end
				InsertUnitAtResult = WeightedOrderStatisticTreeModule.buildBalanced(Buffer, 1, p6)
			end
		else
			buildFromMeasurements = function(p7, Callback)
				-- upvalues: InsertUnitAtResult (ref), WeightedOrderStatisticTreeModule (upval)
				local Buffer = table.create(p7)
				
				for i = 1, p7 do
					Buffer[i] = { itemCount = 1, measuredSize = Callback(i) }
				end
				InsertUnitAtResult = WeightedOrderStatisticTreeModule.buildBalanced(Buffer, 1, p7)
			end
		end
		return {
			prefixSum = prefixSum,
			indexAtPrefixSum = indexAtPrefixSum,
			entryAtPrefixSum = getEntryAtPrefixSum,
			getSize = getSize,
			fillRange = fillRange,
			update = update,
			insert = Insert,
			remove = remove,
			setItemEstimate = if FFlagViewRecyclerReact084 then SetItemEstimate else nil,
			buildFromArray = buildFromArray,
			buildFromMeasurements = buildFromMeasurements,
			toArray = function()
				-- upvalues: length (copy), WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), p2 (ref)
				local Buffer = table.create(length())
				WeightedOrderStatisticTreeModule.appendToArray(InsertUnitAtResult, Buffer, p2)
				
				return Buffer
			end,
			setEstimatedItemLength = function(Value): boolean
				-- upvalues: p2 (ref), FFlagViewRecyclerReact084 (upval), WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref)
				local IsNodeItemCountResultAbove: boolean = p2 ~= Value and (if FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.nodeFixedCount else WeightedOrderStatisticTreeModule.nodeMeasuredCount)(InsertUnitAtResult) < WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult)
				p2 = Value
				
				return IsNodeItemCountResultAbove
			end,
			getEstimatedItemLength = function()
				-- upvalues: p2 (ref)
				return p2
			end,
			getMeasuredItemCount = function()
				-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref)
				return WeightedOrderStatisticTreeModule.nodeMeasuredCount(InsertUnitAtResult)
			end,
			prefersIncremental = function(p7): boolean
				-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref)
				local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(InsertUnitAtResult)
				
				return NodeItemCountResult ~= 0 and p7 < NodeItemCountResult / math.log(NodeItemCountResult, 2)
			end,
			length = length,
			totalSum = function()
				-- upvalues: WeightedOrderStatisticTreeModule (upval), InsertUnitAtResult (ref), p2 (ref)
				return WeightedOrderStatisticTreeModule.nodeEffectiveSum(InsertUnitAtResult, p2)
			end
		}
	end
}