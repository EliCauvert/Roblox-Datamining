-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.1ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local Module = {}

local function nodeHeight(Left) --[[ Line: 34 | Recovered 12 calls inlined by the compiler ]]
	return if Left == nil then 0 else Left.height
end

local function nodeItemCount(Left) --[[ Line: 38 | Recovered 14 calls inlined by the compiler ]]
	return if Left == nil then 0 else Left.subtreeItemCount
end

local function nodeMeasuredCount(Left) --[[ Line: 42 | Recovered 2 calls inlined by the compiler ]]
	return if Left == nil then 0 else Left.subtreeMeasuredCount
end

local NodeFixedCount: ((any) -> any)? = nil
local Callback: ((any) -> any)? = nil

if FFlagViewRecyclerReact084 then
	NodeFixedCount = function(p1)
		return if p1 == nil then 0 else p1.subtreeFixedCount
	end
else
	Callback = function(Left)
		return if Left == nil then 0 else Left.subtreeMeasuredSum
	end
end
local function nodeCount(Left) --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
	return if Left == nil then 0 else Left.subtreeNodeCount
end

local function nodeEffectiveSum(Left, Scale) --[[ Line: 61 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagViewRecyclerReact084 (copy)
	return if Left == nil then 0 else (if FFlagViewRecyclerReact084 then Left.subtreeFixedSum else Left.subtreeMeasuredSum) + (Left.subtreeItemCount - (if FFlagViewRecyclerReact084 then Left.subtreeFixedCount else Left.subtreeMeasuredCount)) * Scale
end

local UnitSize = if FFlagViewRecyclerReact084 then function(p1, p2)
	return p1.measuredSize or (p1.estimatedSize or p2)
end else nil

local function ownEffectiveSum(p1, p2) --[[ Line: 81 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagViewRecyclerReact084 (copy)
	return if p1.measuredSize == nil then p1.itemCount * (FFlagViewRecyclerReact084 and p1.estimatedSize or p2) else p1.measuredSize
end

local function refresh(Right)
	-- upvalues: FFlagViewRecyclerReact084 (copy), Callback (ref), nodeItemCount (copy), nodeMeasuredCount (copy), nodeCount (copy), nodeHeight (copy)
	local ItemCount = nil
	local MeasuredSize = nil
	
	if FFlagViewRecyclerReact084 then
		ItemCount = Right.itemCount
		MeasuredSize = Right.measuredSize
	end
	assert((if FFlagViewRecyclerReact084 then ItemCount else Right.itemCount) >= 1, "WeightedOrderStatisticTree: node itemCount must be positive")
	assert((if FFlagViewRecyclerReact084 then MeasuredSize else Right.measuredSize) == nil or (if FFlagViewRecyclerReact084 then ItemCount else Right.itemCount) == 1, "WeightedOrderStatisticTree: measured nodes must represent exactly one item")
	local NewSubtreeItemCount = nil
	local NewSubtreeMeasuredCount: number? = nil
	local NewSubtreeFixedCount: number? = nil
	local NewSubtreeFixedSum: number? = nil
	local NewSubtreeNodeCount: number? = nil
	local Height = nil
	local Height1 = nil
	
	if FFlagViewRecyclerReact084 then
		NewSubtreeItemCount = ItemCount
		NewSubtreeMeasuredCount = 0
		NewSubtreeFixedCount = 0
		NewSubtreeFixedSum = 0
		NewSubtreeNodeCount = 1
		Height = 0
		Height1 = 0
		
		if MeasuredSize == nil then
			local EstimatedSize = Right.estimatedSize
			
			if EstimatedSize ~= nil then
				NewSubtreeFixedCount = ItemCount
				NewSubtreeFixedSum = ItemCount * EstimatedSize
			end
		else
			NewSubtreeMeasuredCount = 1
			NewSubtreeFixedCount = 1
			NewSubtreeFixedSum = MeasuredSize
		end
		local Left = Right.left
		
		if Left ~= nil then
			NewSubtreeItemCount += Left.subtreeItemCount
			NewSubtreeMeasuredCount += Left.subtreeMeasuredCount
			NewSubtreeFixedCount += Left.subtreeFixedCount
			NewSubtreeFixedSum += Left.subtreeFixedSum
			NewSubtreeNodeCount += Left.subtreeNodeCount
			Height = Left.height
		end
		local Right1 = Right.right
		
		if Right1 ~= nil then
			NewSubtreeItemCount += Right1.subtreeItemCount
			NewSubtreeMeasuredCount += Right1.subtreeMeasuredCount
			NewSubtreeFixedCount += Right1.subtreeFixedCount
			NewSubtreeFixedSum += Right1.subtreeFixedSum
			NewSubtreeNodeCount += Right1.subtreeNodeCount
			Height1 = Right1.height
		end
	end
	local SubtreeItemCount = nil
	if FFlagViewRecyclerReact084 then
		SubtreeItemCount = NewSubtreeItemCount
	else
		local Left = Right.left
		local NewNodeItemCountResult = nodeItemCount(Left) + Right.itemCount
		local Right2 = Right.right
		SubtreeItemCount = NewNodeItemCountResult + nodeItemCount(Right2)
	end
	Right.subtreeItemCount = SubtreeItemCount
	local SubtreeMeasuredCount = nil
	
	if FFlagViewRecyclerReact084 then
		SubtreeMeasuredCount = NewSubtreeMeasuredCount
	else
		local Left = Right.left
		local NewNodeMeasuredCountResult = nodeMeasuredCount(Left) + (if Right.measuredSize == nil then 0 else 1)
		local Right3 = Right.right
		SubtreeMeasuredCount = NewNodeMeasuredCountResult + nodeMeasuredCount(Right3)
	end
	Right.subtreeMeasuredCount = SubtreeMeasuredCount
	
	if FFlagViewRecyclerReact084 then
		Right.subtreeFixedCount = NewSubtreeFixedCount
		Right.subtreeFixedSum = NewSubtreeFixedSum
	else
		Right.subtreeMeasuredSum = Callback(Right.left) + (Right.measuredSize or 0) + Callback(Right.right)
	end
	local SubtreeNodeCount = nil
	if FFlagViewRecyclerReact084 then
		SubtreeNodeCount = NewSubtreeNodeCount
	else
		local Left = Right.left
		local NewNodeCountResult = nodeCount(Left) + 1
		local Right4 = Right.right
		SubtreeNodeCount = NewNodeCountResult + nodeCount(Right4)
	end
	Right.subtreeNodeCount = SubtreeNodeCount
	local A = 1
	local Height2 = nil
	
	if FFlagViewRecyclerReact084 then
		Height2 = if Height1 < Height then Height else Height1
	else
		local Left = Right.left
		local Right5 = Right.right
		Height2 = math.max(nodeHeight(Left), nodeHeight(Right5))
	end
	Right.height = A + Height2
end

local NewNode = nil
NewNode = if FFlagViewRecyclerReact084 then function(ItemCount, MeasuredSize, EstimatedSize)
	-- upvalues: refresh (copy)
	local Data = {
		subtreeMeasuredCount = 0,
		subtreeFixedCount = 0,
		subtreeFixedSum = 0,
		subtreeNodeCount = 1,
		height = 1,
		left = nil,
		right = nil,
		itemCount = ItemCount,
		measuredSize = MeasuredSize,
		estimatedSize = EstimatedSize,
		subtreeItemCount = ItemCount
	}
	refresh(Data)
	
	return Data
end else function(ItemCount, MeasuredSize)
	-- upvalues: refresh (copy)
	local Data = {
		subtreeNodeCount = 1,
		height = 1,
		left = nil,
		right = nil,
		itemCount = ItemCount,
		measuredSize = MeasuredSize,
		subtreeItemCount = ItemCount,
		subtreeMeasuredCount = if MeasuredSize == nil then 0 else 1,
		subtreeMeasuredSum = MeasuredSize or 0
	}
	refresh(Data)
	
	return Data
end

local function rotateRight(Right) --[[ Line: 211 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: refresh (copy)
	local Left = Right.left
	Right.left = Left.right
	Left.right = Right
	refresh(Right)
	refresh(Left)
	
	return Left
end

local function rotateLeft(Left) --[[ Line: 220 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: refresh (copy)
	local Right = Left.right
	Left.right = Right.left
	Right.left = Left
	refresh(Left)
	refresh(Right)
	
	return Right
end

local function balance(Right)
	-- upvalues: refresh (copy), rotateLeft (copy), rotateRight (copy), nodeHeight (copy)
	refresh(Right)
	local Left = Right.left
	local Right1 = Right.right
	local NodeHeightResultDelta = nodeHeight(Left) - nodeHeight(Right1)
	
	if NodeHeightResultDelta > 1 then
		local Left1 = Right.left
		local Left11 = Left1.left
		local Right2 = Left1.right
		
		if nodeHeight(Left11) < nodeHeight(Right2) then
			Right.left = rotateLeft(Left1)
		end
		return rotateRight(Right)
	elseif NodeHeightResultDelta < -1 then
		local Right3 = Right.right
		local Right4 = Right3.right
		local Left2 = Right3.left
		
		if nodeHeight(Right4) < nodeHeight(Left2) then
			Right.right = rotateRight(Right3)
		end
		return rotateLeft(Right)
	else
		return Right
	end
end

local function join(Left, Right, Right1)
	-- upvalues: join (copy), balance (copy), nodeHeight (copy)
	if nodeHeight(Right1) + 1 < nodeHeight(Left) then
		Left.right = join(Left.right, Right, Right1)
		
		return (balance(Left))
	elseif nodeHeight(Left) + 1 < nodeHeight(Right1) then
		Right1.left = join(Left, Right, Right1.left)
		
		return (balance(Right1))
	else
		Right.left = Left
		Right.right = Right1
		
		return (balance(Right))
	end
end

local function popMinimum(Left)
	-- upvalues: refresh (copy), popMinimum (copy), balance (copy)
	if Left.left == nil then
		local Right = Left.right
		Left.left = nil
		Left.right = nil
		refresh(Left)
		
		return Right, Left
	else
		local PopMinimumResult2
		Left.left, PopMinimumResult2 = popMinimum(Left.left)
		
		return balance(Left), PopMinimumResult2
	end
end

local function popMaximum(Right)
	-- upvalues: refresh (copy), popMaximum (copy), balance (copy)
	if Right.right == nil then
		local Left = Right.left
		Right.left = nil
		Right.right = nil
		refresh(Right)
		
		return Left, Right
	else
		local PopMaximumResult2
		Right.right, PopMaximumResult2 = popMaximum(Right.right)
		
		return balance(Right), PopMaximumResult2
	end
end

local function concatenate(Left, Left1) --[[ Line: 289 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: refresh (copy), popMinimum (copy), balance (copy), join (copy)
	if Left == nil then
		return Left1
	end
	if Left1 == nil then
		return Left
	end
	local Right1 = nil
	local Left2 = nil
	if Left1.left == nil then
		local Right = Left1.right
		Left1.left = nil
		Left1.right = nil
		refresh(Left1)
		Right1 = Right
		Left2 = Left1
	else
		local PopMinimumResult2
		Left1.left, PopMinimumResult2 = popMinimum(Left1.left)
		Right1 = balance(Left1)
		Left2 = PopMinimumResult2
	end
	return (join(Left, Left2, Right1))
end

local function splitByItems(Left, NewItemCount)
	-- upvalues: splitByItems (copy), balance (copy), refresh (copy), popMinimum (copy), join (copy), FFlagViewRecyclerReact084 (copy), NewNode (ref), concatenate (copy), nodeItemCount (copy)
	if Left == nil then
		return nil, nil
	end
	local Left1 = Left.left
	local NodeItemCountResult = nodeItemCount(Left1)
	local NewNodeItemCountResult = NodeItemCountResult + Left.itemCount
	
	if NewItemCount < NodeItemCountResult then
		local SplitByItemsResult, SplitByItemsResult2 = splitByItems(Left.left, NewItemCount)
		Left.left = SplitByItemsResult2
		
		return SplitByItemsResult, (balance(Left))
	end
	if NewNodeItemCountResult < NewItemCount then
		local SplitByItemsResult2_1
		Left.right, SplitByItemsResult2_1 = splitByItems(Left.right, NewItemCount - NewNodeItemCountResult)
		
		return balance(Left), SplitByItemsResult2_1
	end
	if NewItemCount == NodeItemCountResult then
		local Left2 = Left.left
		local Right = Left.right
		Left.left = nil
		Left.right = nil
		refresh(Left)
		
		if Left == nil then
			return Left2, Right
		end
		if Right == nil then
			return Left2, Left
		end
		local Right2 = nil
		local Right3 = nil
		if Right.left == nil then
			local Right1 = Right.right
			Right.left = nil
			Right.right = nil
			refresh(Right)
			Right2 = Right1
			Right3 = Right
		else
			local PopMinimumResult2
			Right.left, PopMinimumResult2 = popMinimum(Right.left)
			Right2 = balance(Right)
			Right3 = PopMinimumResult2
		end
		return Left2, (join(Left, Right3, Right2))
	elseif NewItemCount == NewNodeItemCountResult then
		local Left3 = Left.left
		local Right = Left.right
		Left.left = nil
		Left.right = nil
		refresh(Left)
		local ConcatenateResult = concatenate(Left3, Left)
		return ConcatenateResult, Right
	else
		assert(Left.measuredSize == nil, "WeightedOrderStatisticTree: cannot split a measured node")
		local NewItemCountDelta = NewItemCount - NodeItemCountResult
		local ItemCountDelta = Left.itemCount - NewItemCountDelta
		local ConcatenateResult = nil
		
		if FFlagViewRecyclerReact084 then
			local Left4 = Left.left
			local Node = NewNode(NewItemCountDelta, nil, Left.estimatedSize)
			ConcatenateResult = concatenate(Left4, Node)
		else
			local Left5 = Left.left
			local Node = NewNode(NewItemCountDelta, nil)
			ConcatenateResult = concatenate(Left5, Node)
		end
		local Node = if FFlagViewRecyclerReact084 then NewNode(ItemCountDelta, nil, Left.estimatedSize) else NewNode(ItemCountDelta, nil)
		local Right = Left.right
		
		if Node == nil then
			return ConcatenateResult, Right
		end
		if Right == nil then
			return ConcatenateResult, Node
		end
		local Right5 = nil
		local Right6 = nil
		if Right.left == nil then
			local Right4 = Right.right
			Right.left = nil
			Right.right = nil
			refresh(Right)
			Right5 = Right4
			Right6 = Right
		else
			local PopMinimumResult2_1
			Right.left, PopMinimumResult2_1 = popMinimum(Right.left)
			Right5 = balance(Right)
			Right6 = PopMinimumResult2_1
		end
		return ConcatenateResult, (join(Node, Right6, Right5))
	end
end

local InsertUnitAt = nil
InsertUnitAt = if FFlagViewRecyclerReact084 then function(p1, p2: number, p3, p4)
	-- upvalues: NewNode (ref), InsertUnitAt (ref), balance (copy), nodeItemCount (copy)
	if p1 == nil then
		return NewNode(1, p3, p4)
	end
	local Left = p1.left
	local NewNodeItemCountResult = nodeItemCount(Left) + 1
	
	if p2 <= NewNodeItemCountResult then
		p1.left = InsertUnitAt(p1.left, p2, p3, p4)
	else
		p1.right = InsertUnitAt(p1.right, p2 - NewNodeItemCountResult, p3, p4)
	end
	return (balance(p1))
end else function(p1, p2: number, p3)
	-- upvalues: NewNode (ref), InsertUnitAt (ref), balance (copy), nodeItemCount (copy)
	if p1 == nil then
		return NewNode(1, p3)
	end
	local Left = p1.left
	local NewNodeItemCountResult = nodeItemCount(Left) + 1
	
	if p2 <= NewNodeItemCountResult then
		p1.left = InsertUnitAt(p1.left, p2, p3)
	else
		p1.right = InsertUnitAt(p1.right, p2 - NewNodeItemCountResult, p3)
	end
	return (balance(p1))
end

local function findMin(Left) --[[ Line: 379 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: findMin (copy)
	return if Left.left == nil then Left else findMin(Left.left)
end

local function removeUnitAt(Right, A: number)
	-- upvalues: removeUnitAt (copy), findMin (copy), FFlagViewRecyclerReact084 (copy), balance (copy), nodeItemCount (copy)
	if Right == nil then
		return nil
	end
	local Left = Right.left
	local NewNodeItemCountResult = nodeItemCount(Left) + 1
	
	if A < NewNodeItemCountResult then
		Right.left = removeUnitAt(Right.left, A)
	elseif NewNodeItemCountResult < A then
		Right.right = removeUnitAt(Right.right, A - NewNodeItemCountResult)
	else
		if Right.left == nil then
			return Right.right
		end
		if Right.right == nil then
			return Right.left
		end
		local Right1 = Right.right
		local Min = findMin(Right1)
		Right.measuredSize = Min.measuredSize
		
		if FFlagViewRecyclerReact084 then
			Right.estimatedSize = Min.estimatedSize
		end
		Right.itemCount = Min.itemCount
		Right.right = removeUnitAt(Right.right, 1)
	end
	return (balance(Right))
end

local function updateUnitAt(Left, A: number, MeasuredSize)
	-- upvalues: updateUnitAt (copy), refresh (copy), nodeItemCount (copy)
	if Left == nil then return end
	local Left1 = Left.left
	local NewNodeItemCountResult = nodeItemCount(Left1) + 1
	
	if A < NewNodeItemCountResult then
		updateUnitAt(Left.left, A, MeasuredSize)
	elseif NewNodeItemCountResult < A then
		updateUnitAt(Left.right, A - NewNodeItemCountResult, MeasuredSize)
	else
		Left.measuredSize = MeasuredSize
	end
	refresh(Left)
end

local function updateAt(Left, p1, MeasuredSize)
	-- upvalues: updateAt (copy), refresh (copy), nodeItemCount (copy)
	if Left == nil then
		return nil
	end
	local Left1 = Left.left
	local NodeItemCountResult = nodeItemCount(Left1)
	
	if p1 <= NodeItemCountResult then
		Left.left = updateAt(Left.left, p1, MeasuredSize)
	elseif NodeItemCountResult + Left.itemCount < p1 then
		Left.right = updateAt(Left.right, p1 - NodeItemCountResult - Left.itemCount, MeasuredSize)
	else
		assert(Left.itemCount == 1, "WeightedOrderStatisticTree: in-place update requires a unit node")
		Left.measuredSize = MeasuredSize
	end
	refresh(Left)
	
	return Left
end

local function measuredAt(Left, p1)
	-- upvalues: measuredAt (copy), nodeItemCount (copy)
	if Left == nil then
		return nil
	end
	local Left1 = Left.left
	local NodeItemCountResult = nodeItemCount(Left1)
	
	if p1 <= NodeItemCountResult then
		return measuredAt(Left.left, p1)
	elseif NodeItemCountResult + Left.itemCount < p1 then
		return measuredAt(Left.right, p1 - NodeItemCountResult - Left.itemCount)
	else
		return Left.measuredSize
	end
end

local unitSizeAt = nil
local estimatedAt = nil

if FFlagViewRecyclerReact084 then
	unitSizeAt = function(Left, p1, p2)
		-- upvalues: unitSizeAt (ref), UnitSize (ref), nodeItemCount (copy)
		if Left == nil then
			return p2
		end
		local Left1 = Left.left
		local NodeItemCountResult = nodeItemCount(Left1)
		
		if p1 <= NodeItemCountResult then
			return unitSizeAt(Left.left, p1, p2)
		elseif NodeItemCountResult + Left.itemCount < p1 then
			return unitSizeAt(Left.right, p1 - NodeItemCountResult - Left.itemCount, p2)
		else
			return UnitSize(Left, p2)
		end
	end
	
	estimatedAt = function(Left, p1)
		-- upvalues: estimatedAt (ref), nodeItemCount (copy)
		if Left == nil then
			return nil
		end
		local Left1 = Left.left
		local NodeItemCountResult = nodeItemCount(Left1)
		
		if p1 <= NodeItemCountResult then
			return estimatedAt(Left.left, p1)
		elseif NodeItemCountResult + Left.itemCount < p1 then
			return estimatedAt(Left.right, p1 - NodeItemCountResult - Left.itemCount)
		else
			return Left.estimatedSize
		end
	end
	
	estimatedAt, unitSizeAt = estimatedAt, unitSizeAt
end
local function prefixSumUpTo(Left, p1: number, p2)
	-- upvalues: prefixSumUpTo (copy), FFlagViewRecyclerReact084 (copy), nodeItemCount (copy), nodeEffectiveSum (copy)
	if Left == nil or p1 <= 0 then
		return 0
	end
	local Left1 = Left.left
	local NodeItemCountResult = nodeItemCount(Left1)
	
	if p1 <= NodeItemCountResult then
		return prefixSumUpTo(Left.left, p1, p2)
	else
		local Smallest = math.min(Left.itemCount, p1 - NodeItemCountResult)
		local Left2 = Left.left
		local NewNodeEffectiveSumResult = nodeEffectiveSum(Left2, p2) + (if Left.measuredSize == nil then Smallest * (FFlagViewRecyclerReact084 and Left.estimatedSize or p2) else Left.measuredSize)
		
		return if p1 <= NodeItemCountResult + Left.itemCount then NewNodeEffectiveSumResult else NewNodeEffectiveSumResult + prefixSumUpTo(Left.right, p1 - NodeItemCountResult - Left.itemCount, p2)
	end
end

local function entryAtPrefixSum(Left, p1, p2)
	-- upvalues: FFlagViewRecyclerReact084 (copy), entryAtPrefixSum (copy), nodeEffectiveSum (copy), nodeItemCount (copy), ownEffectiveSum (copy)
	if Left == nil then
		return 0, 0, 0
	end
	local Left1 = Left.left
	local NodeEffectiveSumResult = nodeEffectiveSum(Left1, p2)
	
	if p1 < NodeEffectiveSumResult then
		return entryAtPrefixSum(Left.left, p1, p2)
	end
	local Left2 = Left.left
	local NodeItemCountResult = nodeItemCount(Left2)
	local OwnEffectiveSumResult = ownEffectiveSum(Left, p2)
	
	if not (p1 < NodeEffectiveSumResult + OwnEffectiveSumResult) then
		local EntryAtPrefixSumResult, EntryAtPrefixSumResult2, EntryAtPrefixSumResult3 = entryAtPrefixSum(Left.right, p1 - NodeEffectiveSumResult - OwnEffectiveSumResult, p2)
		
		if EntryAtPrefixSumResult == 0 then
			return 0, 0, 0
		else
			return NodeItemCountResult + Left.itemCount + EntryAtPrefixSumResult, NodeEffectiveSumResult + OwnEffectiveSumResult + EntryAtPrefixSumResult2, EntryAtPrefixSumResult3
		end
	elseif Left.measuredSize ~= nil then
		return NodeItemCountResult + 1, NodeEffectiveSumResult, Left.measuredSize
	else
		local EstimatedSize = if FFlagViewRecyclerReact084 then Left.estimatedSize or p2 else nil
		local FlooredNodeEffectiveSumResult = math.floor((p1 - NodeEffectiveSumResult) / (if FFlagViewRecyclerReact084 then EstimatedSize else p2))
		local NewNodeItemCountResult = NodeItemCountResult + FlooredNodeEffectiveSumResult + 1
		local NewNodeEffectiveSumResult = NodeEffectiveSumResult + FlooredNodeEffectiveSumResult * (if FFlagViewRecyclerReact084 then EstimatedSize else p2)
		
		if FFlagViewRecyclerReact084 then
			return NewNodeItemCountResult, NewNodeEffectiveSumResult, EstimatedSize
		else
			return NewNodeItemCountResult, NewNodeEffectiveSumResult, p2
		end
	end
end

local function fillRangeFromNode(Left, ItemCountDelta, p1, p2: number, p3: number, p4, p5)
	-- upvalues: FFlagViewRecyclerReact084 (copy), fillRangeFromNode (copy), UnitSize (ref), nodeItemCount (copy), nodeEffectiveSum (copy), ownEffectiveSum (copy)
	if Left == nil then return end
	local Left1 = Left.left
	local NewItemCountDelta = ItemCountDelta + nodeItemCount(Left1) + 1
	local NewItemCountDeltaDelta = NewItemCountDelta + Left.itemCount - 1
	local Left2 = Left.left
	local NewNodeEffectiveSumResult = p1 + nodeEffectiveSum(Left2, p4)
	
	if p2 < NewItemCountDelta then
		fillRangeFromNode(Left.left, ItemCountDelta, p1, p2, p3, p4, p5)
	end
	local Largest = math.max(p2, NewItemCountDelta)
	local Smallest = math.min(p3, NewItemCountDeltaDelta)
	
	if Largest <= Smallest then
		local UnitSizeResult = if FFlagViewRecyclerReact084 then UnitSize(Left, p4) else Left.measuredSize or p4
		for i = Largest, Smallest do
			local NewI = i - p2 + 1
			local v1 = p5[NewI]
			
			if v1 == nil then
				v1 = { startOffset = 0, length = 0 }
				p5[NewI] = v1
			end
			v1.startOffset = NewNodeEffectiveSumResult + (i - NewItemCountDelta) * UnitSizeResult
			v1.length = UnitSizeResult
		end
	end
	if NewItemCountDeltaDelta < p3 then
		fillRangeFromNode(Left.right, NewItemCountDeltaDelta, NewNodeEffectiveSumResult + ownEffectiveSum(Left, p4), p2, p3, p4, p5)
	end
end

local function buildBalanced(p6, p7, p8)
	-- upvalues: FFlagViewRecyclerReact084 (copy), NewNode (ref), buildBalanced (copy), refresh (copy)
	if p8 < p7 then
		return nil
	else
		local A = (p7 + p8) // 2
		local v2 = p6[A]
		local Node = if FFlagViewRecyclerReact084 then NewNode(v2.itemCount, v2.measuredSize, v2.estimatedSize) else NewNode(v2.itemCount, v2.measuredSize)
		Node.left = buildBalanced(p6, p7, A - 1)
		Node.right = buildBalanced(p6, A + 1, p8)
		refresh(Node)
		
		return Node
	end
end

local function appendToArray(Left, List, p6)
	-- upvalues: appendToArray (copy), FFlagViewRecyclerReact084 (copy), UnitSize (ref)
	if Left == nil then return end
	appendToArray(Left.left, List, p6)
	local UnitSizeResult = if FFlagViewRecyclerReact084 then UnitSize(Left, p6) else Left.measuredSize or p6
	for _ = 1, Left.itemCount do
		table.insert(List, UnitSizeResult)
	end
	appendToArray(Left.right, List, p6)
end

Module.newNode = NewNode
Module.refresh = refresh
Module.balance = balance
Module.join = join
Module.popMinimum = popMinimum
Module.popMaximum = popMaximum
Module.concatenate = concatenate
Module.splitByItems = splitByItems
Module.insertUnitAt = InsertUnitAt
Module.removeUnitAt = removeUnitAt
Module.updateUnitAt = updateUnitAt
Module.updateAt = updateAt
Module.measuredAt = measuredAt

if FFlagViewRecyclerReact084 then
	Module.estimatedAt = estimatedAt
	Module.unitSize = UnitSize
	Module.unitSizeAt = unitSizeAt
end
Module.prefixSumUpTo = prefixSumUpTo
Module.entryAtPrefixSum = entryAtPrefixSum
Module.fillRangeFromNode = fillRangeFromNode
Module.buildBalanced = buildBalanced
Module.appendToArray = appendToArray
Module.nodeItemCount = nodeItemCount
Module.nodeMeasuredCount = nodeMeasuredCount

if FFlagViewRecyclerReact084 then
	Module.nodeFixedCount = NodeFixedCount
end
Module.nodeCount = nodeCount
Module.nodeEffectiveSum = nodeEffectiveSum

return Module