-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 29.0ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeTypeModule = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local _ = require(ViewRecycler.Core.Virtualizer.ItemSequence)
local _ = require(ViewRecycler.Core.Types)

return function(ItemSequence, Predicate)
	-- upvalues: DataSourceChangeTypeModule (copy)
	local ItemSequence1 = ItemSequence
	local Callback = Predicate
	local v1 = nil
	local Flag = true
	
	local function applyShift(Left, Lazy) --[[ Line: 33 | Recovered 64 calls inlined by the compiler ]]
		if Left ~= nil then
			Left.index += Lazy
			Left.lazy += Lazy
		end
	end
	
	local function push(Node)
		-- upvalues: applyShift (copy)
		local Lazy = Node.lazy
		
		if Lazy ~= 0 then
			local Left = Node.left
			applyShift(Left, Lazy)
			local Right = Node.right
			applyShift(Right, Lazy)
			Node.lazy = 0
		end
	end
	
	local function height(Left) --[[ Line: 49 | Recovered 62 calls inlined by the compiler ]]
		return if Left == nil then 0 else Left.height
	end
	
	local function updateHeight(Node)
		-- upvalues: height (copy)
		local Left = Node.left
		local Right = Node.right
		Node.height = math.max(height(Left), height(Right)) + 1
	end
	
	local function rotateLeft(Left)
		-- upvalues: applyShift (copy), height (copy)
		local Right = Left.right
		local Lazy = Left.lazy
		
		if Lazy ~= 0 then
			local Left1 = Left.left
			applyShift(Left1, Lazy)
			local Right1 = Left.right
			applyShift(Right1, Lazy)
			Left.lazy = 0
		end
		local Lazy1 = Right.lazy
		
		if Lazy1 ~= 0 then
			local Left2 = Right.left
			applyShift(Left2, Lazy1)
			local Right4 = Right.right
			applyShift(Right4, Lazy1)
			Right.lazy = 0
		end
		Left.right = Right.left
		Right.left = Left
		local Left3 = Left.left
		local Right2 = Left.right
		Left.height = math.max(height(Left3), height(Right2)) + 1
		local Left4 = Right.left
		local Right3 = Right.right
		Right.height = math.max(height(Left4), height(Right3)) + 1
		
		return Right
	end
	
	local function rotateRight(Node)
		-- upvalues: applyShift (copy), height (copy)
		local Left = Node.left
		local Lazy = Node.lazy
		
		if Lazy ~= 0 then
			local Left1 = Node.left
			applyShift(Left1, Lazy)
			local Right = Node.right
			applyShift(Right, Lazy)
			Node.lazy = 0
		end
		local Lazy1 = Left.lazy
		
		if Lazy1 ~= 0 then
			local Left2 = Left.left
			applyShift(Left2, Lazy1)
			local Right = Left.right
			applyShift(Right, Lazy1)
			Left.lazy = 0
		end
		Node.left = Left.right
		Left.right = Node
		local Left3 = Node.left
		local Right = Node.right
		Node.height = math.max(height(Left3), height(Right)) + 1
		local Left4 = Left.left
		local Right1 = Left.right
		Left.height = math.max(height(Left4), height(Right1)) + 1
		
		return Left
	end
	
	local function balance(Left)
		-- upvalues: applyShift (copy), height (copy)
		local Left1 = Left.left
		local Right = Left.right
		Left.height = math.max(height(Left1), height(Right)) + 1
		local Left2 = Left.left
		local Right1 = Left.right
		local HeightResultDelta = height(Left2) - height(Right1)
		
		if HeightResultDelta > 1 then
			local Left3 = Left.left
			local Lazy = Left3.lazy
			
			if Lazy ~= 0 then
				local Left4 = Left3.left
				applyShift(Left4, Lazy)
				local Right2 = Left3.right
				applyShift(Right2, Lazy)
				Left3.lazy = 0
			end
			local Left5 = Left3.left
			local Right3 = Left3.right
			
			if height(Left5) < height(Right3) then
				local Right4 = Left3.right
				local Lazy1 = Left3.lazy
				
				if Lazy1 ~= 0 then
					local Left7 = Left3.left
					applyShift(Left7, Lazy1)
					local Right11 = Left3.right
					applyShift(Right11, Lazy1)
					Left3.lazy = 0
				end
				local Lazy2 = Right4.lazy
				
				if Lazy2 ~= 0 then
					local Left8 = Right4.left
					applyShift(Left8, Lazy2)
					local Right41 = Right4.right
					applyShift(Right41, Lazy2)
					Right4.lazy = 0
				end
				Left3.right = Right4.left
				Right4.left = Left3
				local Left9 = Left3.left
				local Right2 = Left3.right
				Left3.height = math.max(height(Left9), height(Right2)) + 1
				local Left10 = Right4.left
				local Right31 = Right4.right
				Right4.height = math.max(height(Left10), height(Right31)) + 1
				Left.left = Right4
			end
			local Left6 = Left.left
			local Lazy1 = Left.lazy
			
			if Lazy1 ~= 0 then
				local Left11 = Left.left
				applyShift(Left11, Lazy1)
				local Right5 = Left.right
				applyShift(Right5, Lazy1)
				Left.lazy = 0
			end
			local Lazy3 = Left6.lazy
			
			if Lazy3 ~= 0 then
				local Left12 = Left6.left
				applyShift(Left12, Lazy3)
				local Right6 = Left6.right
				applyShift(Right6, Lazy3)
				Left6.lazy = 0
			end
			Left.left = Left6.right
			Left6.right = Left
			local Left13 = Left.left
			local Right7 = Left.right
			Left.height = math.max(height(Left13), height(Right7)) + 1
			local Left14 = Left6.left
			local Right8 = Left6.right
			Left6.height = math.max(height(Left14), height(Right8)) + 1
			
			return Left6
		else
			if not (HeightResultDelta < -1) then
				return Left
			end
			local Right9 = Left.right
			local Lazy = Right9.lazy
			
			if Lazy ~= 0 then
				local Left15 = Right9.left
				applyShift(Left15, Lazy)
				local Right6 = Right9.right
				applyShift(Right6, Lazy)
				Right9.lazy = 0
			end
			local Right5 = Right9.right
			local Left16 = Right9.left
			
			if height(Right5) < height(Left16) then
				local Left17 = Right9.left
				local Lazy4 = Right9.lazy
				
				if Lazy4 ~= 0 then
					local Left18 = Right9.left
					applyShift(Left18, Lazy4)
					local Right8 = Right9.right
					applyShift(Right8, Lazy4)
					Right9.lazy = 0
				end
				local Lazy41 = Left17.lazy
				
				if Lazy41 ~= 0 then
					local Left19 = Left17.left
					applyShift(Left19, Lazy41)
					local Right10 = Left17.right
					applyShift(Right10, Lazy41)
					Left17.lazy = 0
				end
				Right9.left = Left17.right
				Left17.right = Right9
				local Left20 = Right9.left
				local Right91 = Right9.right
				Right9.height = math.max(height(Left20), height(Right91)) + 1
				local Left21 = Left17.left
				local Right12 = Left17.right
				Left17.height = math.max(height(Left21), height(Right12)) + 1
				Left.right = Left17
			end
			local Right7 = Left.right
			local Lazy3 = Left.lazy
			
			if Lazy3 ~= 0 then
				local Left22 = Left.left
				applyShift(Left22, Lazy3)
				local Right13 = Left.right
				applyShift(Right13, Lazy3)
				Left.lazy = 0
			end
			local Lazy5 = Right7.lazy
			
			if Lazy5 ~= 0 then
				local Left23 = Right7.left
				applyShift(Left23, Lazy5)
				local Right14 = Right7.right
				applyShift(Right14, Lazy5)
				Right7.lazy = 0
			end
			Left.right = Right7.left
			Right7.left = Left
			local Left24 = Left.left
			local Right15 = Left.right
			Left.height = math.max(height(Left24), height(Right15)) + 1
			local Left25 = Right7.left
			local Right16 = Right7.right
			Right7.height = math.max(height(Left25), height(Right16)) + 1
			
			return Right7
		end
	end
	
	local _ = nil
	
	local function v15(Left, Node, Right)
		-- upvalues: v15 (ref), balance (copy), applyShift (copy), height (copy)
		local HeightResult = height(Left)
		local HeightResult1 = height(Right)
		
		if HeightResult1 + 1 < HeightResult then
			local Lazy = Left.lazy
			
			if Lazy ~= 0 then
				local Left1 = Left.left
				applyShift(Left1, Lazy)
				local Right1 = Left.right
				applyShift(Right1, Lazy)
				Left.lazy = 0
			end
			Left.right = v15(Left.right, Node, Right)
			
			return (balance(Left))
		elseif HeightResult + 1 < HeightResult1 then
			local Lazy = Right.lazy
			
			if Lazy ~= 0 then
				local Left3 = Right.left
				applyShift(Left3, Lazy)
				local Right3 = Right.right
				applyShift(Right3, Lazy)
				Right.lazy = 0
			end
			Right.left = v15(Left, Node, Right.left)
			
			return (balance(Right))
		else
			Node.left = Left
			Node.right = Right
			Node.lazy = 0
			local Left2 = Node.left
			local Right2 = Node.right
			Node.height = math.max(height(Left2), height(Right2)) + 1
			
			return Node
		end
	end
	
	local function split(Node, FromIndex)
		-- upvalues: split (copy), v15 (ref), applyShift (copy)
		if Node == nil then
			return nil, nil
		end
		local Lazy = Node.lazy
		
		if Lazy ~= 0 then
			local Left = Node.left
			applyShift(Left, Lazy)
			local Right = Node.right
			applyShift(Right, Lazy)
			Node.lazy = 0
		end
		if Node.index < FromIndex then
			local SplitResult, SplitResult2 = split(Node.right, FromIndex)
			local Left = Node.left
			Node.left = nil
			Node.right = nil
			
			return v15(Left, Node, SplitResult), SplitResult2
		else
			local SplitResult1, SplitResult2_1 = split(Node.left, FromIndex)
			local Right = Node.right
			Node.left = nil
			Node.right = nil
			
			return SplitResult1, v15(SplitResult2_1, Node, Right)
		end
	end
	
	local function removeFirst(Left)
		-- upvalues: removeFirst (copy), balance (copy), applyShift (copy), height (copy)
		local Lazy = Left.lazy
		
		if Lazy ~= 0 then
			local Left1 = Left.left
			applyShift(Left1, Lazy)
			local Right = Left.right
			applyShift(Right, Lazy)
			Left.lazy = 0
		end
		if Left.left == nil then
			local Right = Left.right
			Left.right = nil
			local Left2 = Left.left
			local Right1 = Left.right
			Left.height = math.max(height(Left2), height(Right1)) + 1
			
			return Right, Left
		else
			local RemoveFirstResult2
			Left.left, RemoveFirstResult2 = removeFirst(Left.left)
			
			return balance(Left), RemoveFirstResult2
		end
	end
	
	local function join(Left, Node)
		-- upvalues: removeFirst (copy), balance (copy), v15 (ref), applyShift (copy), height (copy)
		if Left == nil then
			return Node
		end
		if Node == nil then
			return Left
		end
		local Lazy = Node.lazy
		
		if Lazy ~= 0 then
			local Left1 = Node.left
			applyShift(Left1, Lazy)
			local Right = Node.right
			applyShift(Right, Lazy)
			Node.lazy = 0
		end
		local Right2 = nil
		local Node1 = nil
		if Node.left == nil then
			local Right = Node.right
			Node.right = nil
			local Left2 = Node.left
			local Right1 = Node.right
			Node.height = math.max(height(Left2), height(Right1)) + 1
			Right2 = Right
			Node1 = Node
		else
			local RemoveFirstResult2
			Node.left, RemoveFirstResult2 = removeFirst(Node.left)
			Right2 = balance(Node)
			Node1 = RemoveFirstResult2
		end
		return v15(Left, Node1, Right2)
	end
	
	local function newNode(Index)
		return {
			height = 1,
			lazy = 0,
			left = nil,
			right = nil,
			index = Index
		}
	end
	
	local function buildBalanced(p1, p2, Count)
		-- upvalues: buildBalanced (copy), height (copy)
		if Count < p2 then
			return nil
		else
			local FlooredCount = math.floor((p2 + Count) / 2)
			local Data = {
				height = 1,
				lazy = 0,
				left = nil,
				right = nil,
				index = p1[FlooredCount]
			}
			Data.left = buildBalanced(p1, p2, FlooredCount - 1)
			Data.right = buildBalanced(p1, FlooredCount + 1, Count)
			local Left = Data.left
			local Right = Data.right
			Data.height = math.max(height(Left), height(Right)) + 1
			
			return Data
		end
	end
	
	local function rebuild()
		-- upvalues: Callback (ref), ItemSequence1 (ref), v1 (ref), buildBalanced (copy), Flag (ref)
		local List = {}
		
		if Callback ~= nil then
			for i = 1, ItemSequence1.getItemCount() do
				if Callback((ItemSequence1.getItemKey(i))) then
					table.insert(List, i)
				end
			end
		end
		v1 = buildBalanced(List, 1, #List)
		Flag = false
	end
	
	return {
		setPredicate = function(Value): boolean
			-- upvalues: Callback (ref), Flag (ref)
			if Callback == Value then
				return false
			else
				Callback = Value
				Flag = true
				
				return true
			end
		end,
		setItemSequence = function(Value)
			-- upvalues: ItemSequence1 (ref), Flag (ref)
			if ItemSequence1 ~= Value then
				ItemSequence1 = Value
				Flag = true
			end
		end,
		applyDataSourceChange = function(p1)
			-- upvalues: Flag (ref), Callback (ref), DataSourceChangeTypeModule (upval), split (copy), v1 (ref), buildBalanced (copy), removeFirst (copy), balance (copy), v15 (ref), applyShift (copy), height (copy)
			if Flag or Callback == nil then return end
			for _, Change in p1.changes do
				if Change.type == DataSourceChangeTypeModule.Reset or Change.type == DataSourceChangeTypeModule.Reorder then
					Flag = true
					break
				end
				if Change.type == DataSourceChangeTypeModule.Insert then
					local Index = Change.index
					local CountKeys = #Change.keys
					local SplitResult, SplitResult2 = split(v1, Index)
					applyShift(SplitResult2, CountKeys)
					local List = {}
					
					for i, Key in Change.keys do
						if Callback(Key) then
							table.insert(List, Index + i - 1)
						end
					end
					local Balanced = buildBalanced(List, 1, #List)
					local Left2 = nil
					
					if SplitResult == nil then
						Left2 = Balanced
					elseif Balanced == nil then
						Left2 = SplitResult
					else
						local Lazy1 = Balanced.lazy
						
						if Lazy1 ~= 0 then
							local Left3 = Balanced.left
							applyShift(Left3, Lazy1)
							local Right = Balanced.right
							applyShift(Right, Lazy1)
							Balanced.lazy = 0
						end
						local Right2 = nil
						local Balanced1 = nil
						if Balanced.left == nil then
							local Right = Balanced.right
							Balanced.right = nil
							local Left4 = Balanced.left
							local Right1 = Balanced.right
							Balanced.height = math.max(height(Left4), height(Right1)) + 1
							Right2 = Right
							Balanced1 = Balanced
						else
							local RemoveFirstResult2
							Balanced.left, RemoveFirstResult2 = removeFirst(Balanced.left)
							Right2 = balance(Balanced)
							Balanced1 = RemoveFirstResult2
						end
						Left2 = v15(SplitResult, Balanced1, Right2)
					end
					local SplitResult5 = nil
					if Left2 == nil then
						SplitResult5 = SplitResult2
					elseif SplitResult2 == nil then
						SplitResult5 = Left2
					else
						local Lazy2 = SplitResult2.lazy
						
						if Lazy2 ~= 0 then
							local Left5 = SplitResult2.left
							applyShift(Left5, Lazy2)
							local Right = SplitResult2.right
							applyShift(Right, Lazy2)
							SplitResult2.lazy = 0
						end
						local Right4 = nil
						local SplitResult6 = nil
						if SplitResult2.left == nil then
							local Right = SplitResult2.right
							SplitResult2.right = nil
							local Left6 = SplitResult2.left
							local Right3 = SplitResult2.right
							SplitResult2.height = math.max(height(Left6), height(Right3)) + 1
							Right4 = Right
							SplitResult6 = SplitResult2
						else
							local RemoveFirstResult2_1
							SplitResult2.left, RemoveFirstResult2_1 = removeFirst(SplitResult2.left)
							Right4 = balance(SplitResult2)
							SplitResult6 = RemoveFirstResult2_1
						end
						SplitResult5 = v15(Left2, SplitResult6, Right4)
					end
					v1 = SplitResult5
				else
					if Change.type ~= DataSourceChangeTypeModule.Remove then
						if Change.type == DataSourceChangeTypeModule.Move then
							local FromIndex: number = Change.fromIndex
							local ToIndex: number = Change.toIndex
							
							if FromIndex < ToIndex then
								local SplitResult11, SplitResult2_6 = split(v1, FromIndex)
								local SplitResult12, SplitResult2_7 = split(SplitResult2_6, FromIndex + 1)
								local SplitResult13, SplitResult2_8 = split(SplitResult2_7, ToIndex + 1)
								applyShift(SplitResult13, -1)
								if SplitResult12 ~= nil then
									SplitResult12.index = ToIndex
								end
								local Left9 = nil
								if SplitResult11 == nil then
									Left9 = SplitResult13
								elseif SplitResult13 == nil then
									Left9 = SplitResult11
								else
									local Lazy5 = SplitResult13.lazy
									
									if Lazy5 ~= 0 then
										local Left13 = SplitResult13.left
										applyShift(Left13, Lazy5)
										local Right = SplitResult13.right
										applyShift(Right, Lazy5)
										SplitResult13.lazy = 0
									end
									local RemoveFirstResult = nil
									local BalanceResult = nil
									if SplitResult13.left == nil then
										local Right = SplitResult13.right
										SplitResult13.right = nil
										local Left14 = SplitResult13.left
										local Right9 = SplitResult13.right
										SplitResult13.height = math.max(height(Left14), height(Right9)) + 1
										BalanceResult = Right
										RemoveFirstResult = SplitResult13
									else
										local RemoveFirstResult2_3
										SplitResult13.left, RemoveFirstResult2_3 = removeFirst(SplitResult13.left)
										BalanceResult = balance(SplitResult13)
										RemoveFirstResult = RemoveFirstResult2_3
									end
									Left9 = v15(SplitResult11, RemoveFirstResult, BalanceResult)
								end
								local Left7 = nil
								if Left9 == nil then
									Left7 = SplitResult12
								elseif SplitResult12 == nil then
									Left7 = Left9
								else
									local Lazy6 = SplitResult12.lazy
									
									if Lazy6 ~= 0 then
										local Left15 = SplitResult12.left
										applyShift(Left15, Lazy6)
										local Right = SplitResult12.right
										applyShift(Right, Lazy6)
										SplitResult12.lazy = 0
									end
									local BalanceResult = nil
									local RemoveFirstResult = nil
									if SplitResult12.left == nil then
										local Right = SplitResult12.right
										SplitResult12.right = nil
										local Left16 = SplitResult12.left
										local Right10 = SplitResult12.right
										SplitResult12.height = math.max(height(Left16), height(Right10)) + 1
										BalanceResult = Right
										RemoveFirstResult = SplitResult12
									else
										local RemoveFirstResult2_2
										SplitResult12.left, RemoveFirstResult2_2 = removeFirst(SplitResult12.left)
										BalanceResult = balance(SplitResult12)
										RemoveFirstResult = RemoveFirstResult2_2
									end
									Left7 = v15(Left9, RemoveFirstResult, BalanceResult)
								end
								local Left12 = nil
								if Left7 == nil then
									Left12 = SplitResult2_8
								elseif SplitResult2_8 == nil then
									Left12 = Left7
								else
									local Lazy4 = SplitResult2_8.lazy
									
									if Lazy4 ~= 0 then
										local Left17 = SplitResult2_8.left
										applyShift(Left17, Lazy4)
										local Right = SplitResult2_8.right
										applyShift(Right, Lazy4)
										SplitResult2_8.lazy = 0
									end
									local Right12 = nil
									local SplitResult14 = nil
									if SplitResult2_8.left == nil then
										local Right = SplitResult2_8.right
										SplitResult2_8.right = nil
										local Left18 = SplitResult2_8.left
										local Right11 = SplitResult2_8.right
										SplitResult2_8.height = math.max(height(Left18), height(Right11)) + 1
										Right12 = Right
										SplitResult14 = SplitResult2_8
									else
										local RemoveFirstResult2_6
										SplitResult2_8.left, RemoveFirstResult2_6 = removeFirst(SplitResult2_8.left)
										Right12 = balance(SplitResult2_8)
										SplitResult14 = RemoveFirstResult2_6
									end
									Left12 = v15(Left7, SplitResult14, Right12)
								end
								v1 = Left12
							else
								local SplitResult1, SplitResult2_1 = split(v1, ToIndex)
								local SplitResult3, SplitResult2_2 = split(SplitResult2_1, FromIndex)
								local SplitResult4, SplitResult2_3 = split(SplitResult2_2, FromIndex + 1)
								applyShift(SplitResult3, 1)
								if SplitResult4 ~= nil then
									SplitResult4.index = ToIndex
								end
								local Left1 = nil
								if SplitResult1 == nil then
									Left1 = SplitResult4
								elseif SplitResult4 == nil then
									Left1 = SplitResult1
								else
									local Lazy7 = SplitResult4.lazy
									
									if Lazy7 ~= 0 then
										local Left19 = SplitResult4.left
										applyShift(Left19, Lazy7)
										local Right = SplitResult4.right
										applyShift(Right, Lazy7)
										SplitResult4.lazy = 0
									end
									local Right14 = nil
									local SplitResult15 = nil
									if SplitResult4.left == nil then
										local Right = SplitResult4.right
										SplitResult4.right = nil
										local Left20 = SplitResult4.left
										local Right13 = SplitResult4.right
										SplitResult4.height = math.max(height(Left20), height(Right13)) + 1
										Right14 = Right
										SplitResult15 = SplitResult4
									else
										local RemoveFirstResult2_7
										SplitResult4.left, RemoveFirstResult2_7 = removeFirst(SplitResult4.left)
										Right14 = balance(SplitResult4)
										SplitResult15 = RemoveFirstResult2_7
									end
									Left1 = v15(SplitResult1, SplitResult15, Right14)
								end
								local Left = nil
								if Left1 == nil then
									Left = SplitResult3
								elseif SplitResult3 == nil then
									Left = Left1
								else
									local Lazy = SplitResult3.lazy
									
									if Lazy ~= 0 then
										local Left21 = SplitResult3.left
										applyShift(Left21, Lazy)
										local Right = SplitResult3.right
										applyShift(Right, Lazy)
										SplitResult3.lazy = 0
									end
									local Right16 = nil
									local SplitResult16 = nil
									if SplitResult3.left == nil then
										local Right = SplitResult3.right
										SplitResult3.right = nil
										local Left22 = SplitResult3.left
										local Right15 = SplitResult3.right
										SplitResult3.height = math.max(height(Left22), height(Right15)) + 1
										Right16 = Right
										SplitResult16 = SplitResult3
									else
										local RemoveFirstResult2_8
										SplitResult3.left, RemoveFirstResult2_8 = removeFirst(SplitResult3.left)
										Right16 = balance(SplitResult3)
										SplitResult16 = RemoveFirstResult2_8
									end
									Left = v15(Left1, SplitResult16, Right16)
								end
								local v2 = nil
								if Left == nil then
									v2 = SplitResult2_3
								elseif SplitResult2_3 == nil then
									v2 = Left
								else
									local Lazy = SplitResult2_3.lazy
									
									if Lazy ~= 0 then
										local Left8 = SplitResult2_3.left
										applyShift(Left8, Lazy)
										local Right = SplitResult2_3.right
										applyShift(Right, Lazy)
										SplitResult2_3.lazy = 0
									end
									local Right8 = nil
									local SplitResult10 = nil
									if SplitResult2_3.left == nil then
										local Right = SplitResult2_3.right
										SplitResult2_3.right = nil
										local Left11 = SplitResult2_3.left
										local Right7 = SplitResult2_3.right
										SplitResult2_3.height = math.max(height(Left11), height(Right7)) + 1
										Right8 = Right
										SplitResult10 = SplitResult2_3
									else
										local RemoveFirstResult2_5
										SplitResult2_3.left, RemoveFirstResult2_5 = removeFirst(SplitResult2_3.left)
										Right8 = balance(SplitResult2_3)
										SplitResult10 = RemoveFirstResult2_5
									end
									v2 = v15(Left, SplitResult10, Right8)
								end
								v1 = v2
							end
						end
						continue
					end
					local Index = Change.index
					local IndexDelta = Index + #Change.keys - 1
					local SplitResult7, SplitResult2_4 = split(v1, Index)
					local _, SplitResult2_5 = split(SplitResult2_4, IndexDelta + 1)
					local Negated = -#Change.keys
					applyShift(SplitResult2_5, Negated)
					local SplitResult8 = nil
					if SplitResult7 == nil then
						SplitResult8 = SplitResult2_5
					elseif SplitResult2_5 == nil then
						SplitResult8 = SplitResult7
					else
						local Lazy3 = SplitResult2_5.lazy
						
						if Lazy3 ~= 0 then
							local Left8 = SplitResult2_5.left
							applyShift(Left8, Lazy3)
							local Right = SplitResult2_5.right
							applyShift(Right, Lazy3)
							SplitResult2_5.lazy = 0
						end
						local SplitResult9 = nil
						local Right6 = nil
						if SplitResult2_5.left == nil then
							local Right = SplitResult2_5.right
							SplitResult2_5.right = nil
							local Left10 = SplitResult2_5.left
							local Right5 = SplitResult2_5.right
							SplitResult2_5.height = math.max(height(Left10), height(Right5)) + 1
							Right6 = Right
							SplitResult9 = SplitResult2_5
						else
							local RemoveFirstResult2_4
							SplitResult2_5.left, RemoveFirstResult2_4 = removeFirst(SplitResult2_5.left)
							Right6 = balance(SplitResult2_5)
							SplitResult9 = RemoveFirstResult2_4
						end
						SplitResult8 = v15(SplitResult7, SplitResult9, Right6)
					end
					v1 = SplitResult8
				end
			end
		end,
		resolveActive = function(Callback)
			-- upvalues: Flag (ref), rebuild (copy), v1 (ref), applyShift (copy)
			if Flag then
				rebuild()
			end
			local Index = nil
			local Index1 = nil
			local Left = v1
			while Left ~= nil do
				local Lazy = Left.lazy
				
				if Lazy ~= 0 then
					local Left1 = Left.left
					applyShift(Left1, Lazy)
					local Right = Left.right
					applyShift(Right, Lazy)
					Left.lazy = 0
				end
				if Callback(Left.index) then
					Index = Left.index
					Left = Left.right
				else
					Index1 = Left.index
					Left = Left.left
				end
			end
			return Index, Index1
		end
	}
end