-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.9ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local _ = require(script.Parent.ISizeTree)
local WeightedOrderStatisticTreeModule = require(script.Parent.WeightedOrderStatisticTree)
local Module = {}
local IsSameRun = if FFlagViewRecyclerReact084 then function(p1, p2): boolean
	return p1.measuredSize == nil and p2.measuredSize == nil and p1.estimatedSize == p2.estimatedSize
end else nil

local function concatenateMergingUnmeasured(p1, Node)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), FFlagViewRecyclerReact084 (copy), IsSameRun (ref)
	if p1 == nil then
		return Node
	elseif Node == nil then
		return p1
	else
		local PopMaximumResult, PopMaximumResult2 = WeightedOrderStatisticTreeModule.popMaximum(p1)
		local PopMinimumResult, PopMinimumResult2 = WeightedOrderStatisticTreeModule.popMinimum(Node)
		
		if if FFlagViewRecyclerReact084 then IsSameRun(PopMaximumResult2, PopMinimumResult2) else PopMaximumResult2.measuredSize == nil and PopMinimumResult2.measuredSize == nil then
			return WeightedOrderStatisticTreeModule.join(PopMaximumResult, if FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.newNode(PopMaximumResult2.itemCount + PopMinimumResult2.itemCount, nil, PopMaximumResult2.estimatedSize) else WeightedOrderStatisticTreeModule.newNode(PopMaximumResult2.itemCount + PopMinimumResult2.itemCount, nil), PopMinimumResult)
		else
			return WeightedOrderStatisticTreeModule.concatenate(WeightedOrderStatisticTreeModule.join(PopMaximumResult, PopMaximumResult2, nil), WeightedOrderStatisticTreeModule.join(nil, PopMinimumResult2, PopMinimumResult))
		end
	end
end

local concatenatePieces = nil
local growUnmeasuredRun = nil

if FFlagViewRecyclerReact084 then
	concatenatePieces = function(Left, A: number, Node, ItemCountDelta: number, Right, EstimatedSize)
		-- upvalues: concatenateMergingUnmeasured (copy), WeightedOrderStatisticTreeModule (copy)
		local Left1 = Left
		
		if A > 0 then
			Left1 = concatenateMergingUnmeasured(Left1, WeightedOrderStatisticTreeModule.newNode(A, nil, EstimatedSize))
		end
		local ConcatenateMergingUnmeasuredResult = concatenateMergingUnmeasured(Left1, Node)
		
		if ItemCountDelta > 0 then
			ConcatenateMergingUnmeasuredResult = concatenateMergingUnmeasured(ConcatenateMergingUnmeasuredResult, WeightedOrderStatisticTreeModule.newNode(ItemCountDelta, nil, EstimatedSize))
		end
		return (concatenateMergingUnmeasured(ConcatenateMergingUnmeasuredResult, Right))
	end
	
	growUnmeasuredRun = function(Balanced, p1, EstimatedSize)
		-- upvalues: WeightedOrderStatisticTreeModule (copy), growUnmeasuredRun (ref)
		if Balanced == nil then
			return nil, false
		end
		local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
		
		if p1 <= NodeItemCountResult then
			local GrowUnmeasuredRunResult2
			Balanced.left, GrowUnmeasuredRunResult2 = growUnmeasuredRun(Balanced.left, p1, EstimatedSize)
			
			if GrowUnmeasuredRunResult2 then
				WeightedOrderStatisticTreeModule.refresh(Balanced)
			end
			return Balanced, GrowUnmeasuredRunResult2
		elseif NodeItemCountResult + Balanced.itemCount < p1 then
			local GrowUnmeasuredRunResult2_1
			Balanced.right, GrowUnmeasuredRunResult2_1 = growUnmeasuredRun(Balanced.right, p1 - NodeItemCountResult - Balanced.itemCount, EstimatedSize)
			
			if GrowUnmeasuredRunResult2_1 then
				WeightedOrderStatisticTreeModule.refresh(Balanced)
			end
			return Balanced, GrowUnmeasuredRunResult2_1
		elseif Balanced.measuredSize == nil and Balanced.estimatedSize == EstimatedSize then
			Balanced.itemCount += 1
			WeightedOrderStatisticTreeModule.refresh(Balanced)
			
			return Balanced, true
		else
			return Balanced, false
		end
	end
else
	concatenatePieces = function(p1, p2: number, p3, p4: number, p5)
		-- upvalues: concatenateMergingUnmeasured (copy), WeightedOrderStatisticTreeModule (copy)
		local v1 = p1
		
		if p2 > 0 then
			v1 = concatenateMergingUnmeasured(v1, WeightedOrderStatisticTreeModule.newNode(p2, nil))
		end
		local ConcatenateMergingUnmeasuredResult = concatenateMergingUnmeasured(v1, p3)
		
		if p4 > 0 then
			ConcatenateMergingUnmeasuredResult = concatenateMergingUnmeasured(ConcatenateMergingUnmeasuredResult, WeightedOrderStatisticTreeModule.newNode(p4, nil))
		end
		return (concatenateMergingUnmeasured(ConcatenateMergingUnmeasuredResult, p5))
	end
	
	growUnmeasuredRun = function(p1, p2)
		-- upvalues: WeightedOrderStatisticTreeModule (copy), growUnmeasuredRun (ref)
		if p1 == nil then
			return nil, false
		end
		local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(p1.left)
		
		if p2 <= NodeItemCountResult then
			local GrowUnmeasuredRunResult2
			p1.left, GrowUnmeasuredRunResult2 = growUnmeasuredRun(p1.left, p2)
			
			if GrowUnmeasuredRunResult2 then
				WeightedOrderStatisticTreeModule.refresh(p1)
			end
			return p1, GrowUnmeasuredRunResult2
		elseif NodeItemCountResult + p1.itemCount < p2 then
			local GrowUnmeasuredRunResult2_1
			p1.right, GrowUnmeasuredRunResult2_1 = growUnmeasuredRun(p1.right, p2 - NodeItemCountResult - p1.itemCount)
			
			if GrowUnmeasuredRunResult2_1 then
				WeightedOrderStatisticTreeModule.refresh(p1)
			end
			return p1, GrowUnmeasuredRunResult2_1
		elseif p1.measuredSize == nil then
			p1.itemCount += 1
			WeightedOrderStatisticTreeModule.refresh(p1)
			
			return p1, true
		else
			return p1, false
		end
	end
end
local function shrinkUnmeasuredRun(Balanced, p1)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), shrinkUnmeasuredRun (copy)
	if Balanced == nil then
		return nil, false
	end
	local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
	
	if p1 <= NodeItemCountResult then
		local ShrinkUnmeasuredRunResult2
		Balanced.left, ShrinkUnmeasuredRunResult2 = shrinkUnmeasuredRun(Balanced.left, p1)
		
		if ShrinkUnmeasuredRunResult2 then
			WeightedOrderStatisticTreeModule.refresh(Balanced)
		end
		return Balanced, ShrinkUnmeasuredRunResult2
	elseif NodeItemCountResult + Balanced.itemCount < p1 then
		local ShrinkUnmeasuredRunResult2_1
		Balanced.right, ShrinkUnmeasuredRunResult2_1 = shrinkUnmeasuredRun(Balanced.right, p1 - NodeItemCountResult - Balanced.itemCount)
		
		if ShrinkUnmeasuredRunResult2_1 then
			WeightedOrderStatisticTreeModule.refresh(Balanced)
		end
		return Balanced, ShrinkUnmeasuredRunResult2_1
	elseif Balanced.measuredSize == nil and Balanced.itemCount > 1 then
		Balanced.itemCount -= 1
		WeightedOrderStatisticTreeModule.refresh(Balanced)
		
		return Balanced, true
	else
		return Balanced, false
	end
end

local function mergeAdjacentUnmeasured(p1)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), FFlagViewRecyclerReact084 (copy), IsSameRun (ref)
	if p1.measuredSize == nil then
		if p1.left ~= nil then
			local PopMaximumResult, PopMaximumResult2 = WeightedOrderStatisticTreeModule.popMaximum(p1.left)
			
			if if FFlagViewRecyclerReact084 then IsSameRun(p1, PopMaximumResult2) else PopMaximumResult2.measuredSize == nil then
				p1.itemCount += PopMaximumResult2.itemCount
				p1.left = PopMaximumResult
			else
				p1.left = WeightedOrderStatisticTreeModule.join(PopMaximumResult, PopMaximumResult2, nil)
			end
		end
		if p1.right ~= nil then
			local PopMinimumResult, PopMinimumResult2 = WeightedOrderStatisticTreeModule.popMinimum(p1.right)
			
			if if FFlagViewRecyclerReact084 then IsSameRun(p1, PopMinimumResult2) else PopMinimumResult2.measuredSize == nil then
				p1.itemCount += PopMinimumResult2.itemCount
				p1.right = PopMinimumResult
			else
				p1.right = WeightedOrderStatisticTreeModule.join(nil, PopMinimumResult2, PopMinimumResult)
			end
		end
	end
	return WeightedOrderStatisticTreeModule.balance(p1)
end

local function measureAt(Balanced, p1, MeasuredSize)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), measureAt (copy), mergeAdjacentUnmeasured (copy), FFlagViewRecyclerReact084 (copy), concatenatePieces (ref)
	if Balanced == nil then
		return nil
	end
	local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
	
	if p1 <= NodeItemCountResult then
		Balanced.left = measureAt(Balanced.left, p1, MeasuredSize)
		
		return mergeAdjacentUnmeasured(Balanced)
	elseif NodeItemCountResult + Balanced.itemCount < p1 then
		Balanced.right = measureAt(Balanced.right, p1 - NodeItemCountResult - Balanced.itemCount, MeasuredSize)
		
		return mergeAdjacentUnmeasured(Balanced)
	elseif Balanced.itemCount == 1 then
		Balanced.measuredSize = MeasuredSize
		
		return mergeAdjacentUnmeasured(Balanced)
	else
		local A = p1 - NodeItemCountResult
		
		if FFlagViewRecyclerReact084 then
			return concatenatePieces(Balanced.left, A - 1, WeightedOrderStatisticTreeModule.newNode(1, MeasuredSize, Balanced.estimatedSize), Balanced.itemCount - A, Balanced.right, Balanced.estimatedSize)
		else
			return concatenatePieces(Balanced.left, A - 1, WeightedOrderStatisticTreeModule.newNode(1, MeasuredSize), Balanced.itemCount - A, Balanced.right)
		end
	end
end

local function unmeasureAt(Balanced, p1)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), unmeasureAt (copy), mergeAdjacentUnmeasured (copy)
	if Balanced == nil then
		return nil
	end
	local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(Balanced.left)
	
	if p1 <= NodeItemCountResult then
		Balanced.left = unmeasureAt(Balanced.left, p1)
	elseif NodeItemCountResult + Balanced.itemCount < p1 then
		Balanced.right = unmeasureAt(Balanced.right, p1 - NodeItemCountResult - Balanced.itemCount)
	else
		assert(Balanced.itemCount == 1, "CollapsedEstimatedTree: unmeasure requires a unit node")
		Balanced.measuredSize = nil
	end
	return mergeAdjacentUnmeasured(Balanced)
end

local InsertMeasuredAt = nil
InsertMeasuredAt = if FFlagViewRecyclerReact084 then function(p1, p2, p3, p4)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), InsertMeasuredAt (ref), mergeAdjacentUnmeasured (copy), concatenatePieces (ref)
	if p1 == nil then
		return WeightedOrderStatisticTreeModule.newNode(1, p3, p4)
	end
	local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(p1.left)
	
	if p2 <= NodeItemCountResult then
		p1.left = InsertMeasuredAt(p1.left, p2, p3, p4)
		
		return mergeAdjacentUnmeasured(p1)
	elseif NodeItemCountResult + p1.itemCount < p2 then
		p1.right = InsertMeasuredAt(p1.right, p2 - NodeItemCountResult - p1.itemCount, p3, p4)
		
		return mergeAdjacentUnmeasured(p1)
	elseif p1.measuredSize == nil then
		local A = p2 - NodeItemCountResult
		
		return concatenatePieces(p1.left, A - 1, WeightedOrderStatisticTreeModule.newNode(1, p3, p4), p1.itemCount - A + 1, p1.right, p1.estimatedSize)
	else
		local Left = p1.left
		local Right = p1.right
		p1.left = nil
		p1.right = nil
		WeightedOrderStatisticTreeModule.refresh(p1)
		
		return concatenatePieces(Left, 0, WeightedOrderStatisticTreeModule.newNode(1, p3, p4), 0, WeightedOrderStatisticTreeModule.concatenate(p1, Right))
	end
end else function(p1, p2, p3)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), InsertMeasuredAt (ref), mergeAdjacentUnmeasured (copy), concatenatePieces (ref)
	if p1 == nil then
		return WeightedOrderStatisticTreeModule.newNode(1, p3)
	end
	local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(p1.left)
	
	if p2 <= NodeItemCountResult then
		p1.left = InsertMeasuredAt(p1.left, p2, p3)
		
		return mergeAdjacentUnmeasured(p1)
	elseif NodeItemCountResult + p1.itemCount < p2 then
		p1.right = InsertMeasuredAt(p1.right, p2 - NodeItemCountResult - p1.itemCount, p3)
		
		return mergeAdjacentUnmeasured(p1)
	elseif p1.measuredSize == nil then
		local A = p2 - NodeItemCountResult
		
		return concatenatePieces(p1.left, A - 1, WeightedOrderStatisticTreeModule.newNode(1, p3), p1.itemCount - A + 1, p1.right)
	else
		local Left = p1.left
		local Right = p1.right
		p1.left = nil
		p1.right = nil
		WeightedOrderStatisticTreeModule.refresh(p1)
		
		return concatenatePieces(Left, 0, WeightedOrderStatisticTreeModule.newNode(1, p3), 0, WeightedOrderStatisticTreeModule.concatenate(p1, Right))
	end
end

function Module.new(p1)
	-- upvalues: WeightedOrderStatisticTreeModule (copy), FFlagViewRecyclerReact084 (copy), measureAt (copy), unmeasureAt (copy), growUnmeasuredRun (ref), concatenateMergingUnmeasured (copy), InsertMeasuredAt (ref), shrinkUnmeasuredRun (copy)
	local UpdateAtResult = nil
	local p2 = p1 or 0
	
	local function length()
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref)
		return WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
	end
	
	local function prefixSum(A: number)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), p2 (ref)
		return if A <= 1 then 0 else WeightedOrderStatisticTreeModule.prefixSumUpTo(UpdateAtResult, A - 1, p2)
	end
	
	local function indexAtPrefixSum(A: number)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), p2 (ref)
		local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
		
		return if NodeItemCountResult == 0 or A <= 0 then 1 elseif WeightedOrderStatisticTreeModule.nodeEffectiveSum(UpdateAtResult, p2) <= A then NodeItemCountResult + 1 else WeightedOrderStatisticTreeModule.entryAtPrefixSum(UpdateAtResult, A, p2)
	end
	
	local function getEntryAtPrefixSum(A: number)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref)
		local NodeItemCountResult: number = WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
		
		if NodeItemCountResult == 0 then
			return 1, 0, 0
		elseif not (A <= 0) then
			local NodeEffectiveSumResult = WeightedOrderStatisticTreeModule.nodeEffectiveSum(UpdateAtResult, p2)
			
			if NodeEffectiveSumResult <= A then
				return NodeItemCountResult + 1, NodeEffectiveSumResult, 0
			else
				return WeightedOrderStatisticTreeModule.entryAtPrefixSum(UpdateAtResult, A, p2)
			end
		elseif FFlagViewRecyclerReact084 then
			return 1, 0, WeightedOrderStatisticTreeModule.unitSizeAt(UpdateAtResult, 1, p2)
		else
			return 1, 0, WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, 1) or p2
		end
	end
	
	local function getSize(A: number)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref)
		if A < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < A then
			return 0
		elseif FFlagViewRecyclerReact084 then
			return WeightedOrderStatisticTreeModule.unitSizeAt(UpdateAtResult, A, p2)
		else
			return WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, A) or p2
		end
	end
	
	local function fillRange(p3, p4, p5)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), p2 (ref)
		WeightedOrderStatisticTreeModule.fillRangeFromNode(UpdateAtResult, 0, 0, p3, p4, p2, p5)
		
		for i = #p5, p4 - p3 + 2, -1 do
			p5[i] = nil
		end
	end
	
	local function update(A: number, MeasuredSize)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), measureAt (upval), unmeasureAt (upval)
		if A < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < A then return end
		local MeasuredAtResult = WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, A)
		
		if MeasuredAtResult ~= nil and MeasuredSize ~= nil then
			UpdateAtResult = WeightedOrderStatisticTreeModule.updateAt(UpdateAtResult, A, MeasuredSize)
			
			return
		end
		if MeasuredAtResult == nil and MeasuredSize ~= nil then
			UpdateAtResult = measureAt(UpdateAtResult, A, MeasuredSize)
			
			return
		end
		if MeasuredAtResult ~= nil and MeasuredSize == nil then
			UpdateAtResult = unmeasureAt(UpdateAtResult, A)
		end
	end
	
	local Insert = nil
	Insert = if FFlagViewRecyclerReact084 then function(p6: number, p7, p8)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), growUnmeasuredRun (upval), concatenateMergingUnmeasured (upval), InsertMeasuredAt (upval)
		local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
		
		if NodeItemCountResult == 0 then
			UpdateAtResult = WeightedOrderStatisticTreeModule.newNode(1, p7, p8)
			
			return
		end
		if p7 ~= nil then
			UpdateAtResult = InsertMeasuredAt(UpdateAtResult, p6, p7, p8)
			
			return
		end
		if p6 <= NodeItemCountResult then
			local GrowUnmeasuredRunResult2
			UpdateAtResult, GrowUnmeasuredRunResult2 = growUnmeasuredRun(UpdateAtResult, p6, p8)
			
			if GrowUnmeasuredRunResult2 then return end
		end
		if p6 > 1 then
			local GrowUnmeasuredRunResult2_1
			UpdateAtResult, GrowUnmeasuredRunResult2_1 = growUnmeasuredRun(UpdateAtResult, p6 - 1, p8)
			
			if GrowUnmeasuredRunResult2_1 then return end
		end
		local SplitByItemsResult, SplitByItemsResult2 = WeightedOrderStatisticTreeModule.splitByItems(UpdateAtResult, p6 - 1)
		UpdateAtResult = concatenateMergingUnmeasured(concatenateMergingUnmeasured(SplitByItemsResult, WeightedOrderStatisticTreeModule.newNode(1, nil, p8)), SplitByItemsResult2)
	end else function(p6: number, p7)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), growUnmeasuredRun (upval), concatenateMergingUnmeasured (upval), InsertMeasuredAt (upval)
		local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
		
		if NodeItemCountResult == 0 then
			UpdateAtResult = WeightedOrderStatisticTreeModule.newNode(1, p7)
			
			return
		end
		if p7 ~= nil then
			UpdateAtResult = InsertMeasuredAt(UpdateAtResult, p6, p7)
			
			return
		end
		if p6 <= NodeItemCountResult then
			local GrowUnmeasuredRunResult2
			UpdateAtResult, GrowUnmeasuredRunResult2 = growUnmeasuredRun(UpdateAtResult, p6)
			
			if GrowUnmeasuredRunResult2 then return end
		end
		if p6 > 1 then
			local GrowUnmeasuredRunResult2_1
			UpdateAtResult, GrowUnmeasuredRunResult2_1 = growUnmeasuredRun(UpdateAtResult, p6 - 1)
			
			if GrowUnmeasuredRunResult2_1 then return end
		end
		local SplitByItemsResult, SplitByItemsResult2 = WeightedOrderStatisticTreeModule.splitByItems(UpdateAtResult, p6 - 1)
		UpdateAtResult = concatenateMergingUnmeasured(concatenateMergingUnmeasured(SplitByItemsResult, WeightedOrderStatisticTreeModule.newNode(1, nil)), SplitByItemsResult2)
	end
	
	local function remove(A: number)
		-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), shrinkUnmeasuredRun (upval), concatenateMergingUnmeasured (upval)
		if A < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < A then return end
		local ShrinkUnmeasuredRunResult2
		UpdateAtResult, ShrinkUnmeasuredRunResult2 = shrinkUnmeasuredRun(UpdateAtResult, A)
		
		if not ShrinkUnmeasuredRunResult2 then
			local SplitByItemsResult, SplitByItemsResult2 = WeightedOrderStatisticTreeModule.splitByItems(UpdateAtResult, A - 1)
			local _, SplitByItemsResult2_1 = WeightedOrderStatisticTreeModule.splitByItems(SplitByItemsResult2, 1)
			UpdateAtResult = concatenateMergingUnmeasured(SplitByItemsResult, SplitByItemsResult2_1)
		end
	end
	
	local SetItemEstimate: ((number, any) -> boolean)? = nil
	local buildFromMeasurements = nil
	
	if FFlagViewRecyclerReact084 then
		SetItemEstimate = function(p6: number, p7): boolean
			-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), FFlagViewRecyclerReact084 (upval), p2 (ref), remove (copy), Insert (ref)
			if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < p6 or WeightedOrderStatisticTreeModule.estimatedAt(UpdateAtResult, p6) == p7 then
				return false
			else
				local MeasuredAtResult = WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, p6)
				local UnitSizeAtResult = if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < p6 then 0 elseif FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.unitSizeAt(UpdateAtResult, p6, p2) else WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, p6) or p2
				remove(p6)
				Insert(p6, MeasuredAtResult, p7)
				
				return (if p6 < 1 or WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult) < p6 then 0 elseif FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.unitSizeAt(UpdateAtResult, p6, p2) else WeightedOrderStatisticTreeModule.measuredAt(UpdateAtResult, p6) or p2) ~= UnitSizeAtResult
			end
		end
		
		buildFromMeasurements = function(p6, Callback, Callback1)
			-- upvalues: UpdateAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			local List = {}
			
			for i = 1, p6 do
				local CallbackResult = Callback(i)
				local CallbackResult1 = if Callback1 == nil then nil else Callback1(i)
				local Item = List[#List]
				
				if CallbackResult == nil and Item ~= nil and Item.measuredSize == nil and Item.estimatedSize == CallbackResult1 then
					Item.itemCount += 1
				else
					table.insert(List, {
						itemCount = 1,
						measuredSize = CallbackResult,
						estimatedSize = CallbackResult1
					})
				end
			end
			UpdateAtResult = WeightedOrderStatisticTreeModule.buildBalanced(List, 1, #List)
		end
	else
		buildFromMeasurements = function(p7, Callback)
			-- upvalues: UpdateAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			local List = {}
			
			for i = 1, p7 do
				local CallbackResult = Callback(i)
				local Item = List[#List]
				
				if CallbackResult == nil and Item ~= nil and Item.measuredSize == nil then
					Item.itemCount += 1
				else
					table.insert(List, { itemCount = 1, measuredSize = CallbackResult })
				end
			end
			UpdateAtResult = WeightedOrderStatisticTreeModule.buildBalanced(List, 1, #List)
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
		buildFromArray = function(List)
			-- upvalues: UpdateAtResult (ref), WeightedOrderStatisticTreeModule (upval)
			local Buffer = table.create(#List)
			
			for i, MeasuredSize in List do
				Buffer[i] = { itemCount = 1, measuredSize = MeasuredSize }
			end
			UpdateAtResult = WeightedOrderStatisticTreeModule.buildBalanced(Buffer, 1, #Buffer)
		end,
		buildFromMeasurements = buildFromMeasurements,
		toArray = function()
			-- upvalues: length (copy), WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), p2 (ref)
			local Buffer = table.create(length())
			WeightedOrderStatisticTreeModule.appendToArray(UpdateAtResult, Buffer, p2)
			
			return Buffer
		end,
		setEstimatedItemLength = function(Value): boolean
			-- upvalues: p2 (ref), FFlagViewRecyclerReact084 (upval), WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref)
			local IsNodeItemCountResultAbove: boolean = p2 ~= Value and (if FFlagViewRecyclerReact084 then WeightedOrderStatisticTreeModule.nodeFixedCount else WeightedOrderStatisticTreeModule.nodeMeasuredCount)(UpdateAtResult) < WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
			p2 = Value
			
			return IsNodeItemCountResultAbove
		end,
		getEstimatedItemLength = function()
			-- upvalues: p2 (ref)
			return p2
		end,
		getMeasuredItemCount = function()
			-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref)
			return WeightedOrderStatisticTreeModule.nodeMeasuredCount(UpdateAtResult)
		end,
		prefersIncremental = function(Scale): boolean
			-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref)
			local NodeItemCountResult = WeightedOrderStatisticTreeModule.nodeItemCount(UpdateAtResult)
			
			return NodeItemCountResult ~= 0 and Scale * math.log(math.max(WeightedOrderStatisticTreeModule.nodeCount(UpdateAtResult), 2), 2) < NodeItemCountResult
		end,
		length = length,
		totalSum = function()
			-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref), p2 (ref)
			return WeightedOrderStatisticTreeModule.nodeEffectiveSum(UpdateAtResult, p2)
		end,
		getNodeCount = function()
			-- upvalues: WeightedOrderStatisticTreeModule (upval), UpdateAtResult (ref)
			return WeightedOrderStatisticTreeModule.nodeCount(UpdateAtResult)
		end
	}
end

return Module