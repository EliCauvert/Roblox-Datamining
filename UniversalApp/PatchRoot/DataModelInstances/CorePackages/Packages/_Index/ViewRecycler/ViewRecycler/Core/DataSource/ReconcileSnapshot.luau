-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local function applySplice(p1, p2, p3, p4: number, Count: number, List)
	local A = #p2 - p4 - Count
	local B = #p3 - p4 - Count
	
	if A > 0 then
		p1.remove(p4 + 1, A)
	end
	for i = 1, B do
		p1.insert(p4 + i, p3[p4 + i])
	end
	if List ~= nil then
		for _, Value in List do
			p1.setItem(Value, p3[Value])
		end
	end
	for i = 0, Count - 1 do
		local C = #p3 - i
		
		if p2[#p2 - i] ~= p3[C] then
			p1.setItem(C, p3[C])
		end
	end
end

local function reconcileSplice(p5, p6, p7, Callback): boolean
	-- upvalues: applySplice (copy)
	local CountP7 = #p6
	local CountP8 = #p7
	local Smallest = math.min(CountP7, CountP8)
	local A = 0
	local List = nil
	while A < Smallest do
		local B = A + 1
		local v1 = p6[B]
		local v2 = p7[B]
		
		if v1 ~= v2 then
			if Callback(v1, B) ~= Callback(v2, B) then break end
			if List == nil then
				List = {}
			end
			table.insert(List, B)
		end
		A = B
	end
	local Count = 0
	while Count < Smallest - A do
		local CountPDelta = CountP7 - Count
		local CountPDelta1 = CountP8 - Count
		
		if Callback(p6[CountPDelta], CountPDelta) ~= Callback(p7[CountPDelta1], CountPDelta1) then break end
		Count += 1
	end
	if A + Count == Smallest then
		p5.transaction(function()
			-- upvalues: applySplice (upval), p5 (copy), p6 (copy), p7 (copy), A (ref), Count (ref), List (ref)
			applySplice(p5, p6, p7, A, Count, List)
		end)
		
		return true
	else
		return false
	end
end

return function(p8, List, List1, Callback)
	-- upvalues: reconcileSplice (copy)
	if reconcileSplice(p8, List, List1, Callback) then return end
	local Buffer = table.create(#List)
	local Buffer1 = table.create(#List1)
	local T = {}
	local Tbl = {}
	
	for i, Value in List do
		local CallbackResult = Callback(Value, i)
		
		if Tbl[CallbackResult] ~= nil then
			error(`DataSource.reconcileSnapshot: duplicate key "{CallbackResult}"`, 2)
		end
		Tbl[CallbackResult] = true
		Buffer[i] = CallbackResult
		T[CallbackResult] = Value
	end
	table.clear(Tbl)
	
	for i, Value in List1 do
		local CallbackResult = Callback(Value, i)
		
		if Tbl[CallbackResult] ~= nil then
			error(`DataSource.reconcileSnapshot: duplicate key "{CallbackResult}"`, 2)
		end
		Tbl[CallbackResult] = true
		Buffer1[i] = CallbackResult
	end
	local Flag = #Buffer == #Buffer1
	
	if Flag then
		for _, Value1 in Buffer1 do
			if T[Value1] == nil then
				Flag = false
				break
			end
		end
	end
	local Count = 0
	while Count < math.min(#Buffer, #Buffer1) and Buffer[Count + 1] == Buffer1[Count + 1] do
		Count += 1
	end
	local function updateRetainedValues()
		-- upvalues: List1 (copy), T (copy), Buffer1 (copy), p8 (copy)
		for i, Value in List1 do
			if T[Buffer1[i]] ~= Value then
				p8.setItem(i, Value)
			end
		end
	end
	
	p8.transaction(function()
		-- upvalues: Flag (ref), Count (ref), Buffer (copy), Buffer1 (copy), p8 (copy), updateRetainedValues (copy), List1 (copy)
		if not Flag then
			p8.reset(List1)
			
			return
		end
		local NewCount = Count + 1
		local FoundIndex: number? = table.find(Buffer, Buffer1[NewCount])
		local FoundIndex1: number? = NewCount
		
		local function matchesMove(Index, FoundIndex): boolean
			-- upvalues: Buffer (upval), Buffer1 (upval)
			if Index == nil or FoundIndex == nil then
				return false
			end
			local Copy = table.clone(Buffer)
			table.insert(Copy, FoundIndex, (table.remove(Copy, Index)))
			
			for i, Value in Buffer1 do
				if Copy[i] ~= Value then
					return false
				end
			end
			return true
		end
		
		if not matchesMove(FoundIndex, FoundIndex1) then
			FoundIndex = NewCount
			FoundIndex1 = table.find(Buffer1, Buffer[NewCount])
		end
		if matchesMove(FoundIndex, FoundIndex1) then
			p8.moveItem(FoundIndex, FoundIndex1)
		else
			p8.reorder(Buffer1)
		end
		updateRetainedValues()
	end)
end