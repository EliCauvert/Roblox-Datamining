return function(Items, p1, Callback: (any) -> ())
	local List = {}
	local List1 = {}
	
	for i, item in Items do
		local Forms = item.forms
		
		if #Forms == 0 then
			Callback(`header item {item.id} declares no forms; it takes no room`)
		end
		local v1 = -1e999
		
		for i1 = 2, #Forms do
			local Rank = Forms[i1].rank
			
			if Rank == nil then
				Callback(`header item {item.id} form {Forms[i1].name} has no rank; it steps right after the last one`)
			end
			local Largest = math.max(Rank or (List1[#List1] or v1), v1)
			v1 = Largest
			local Count = #List + 1
			while Count > 1 and Largest < List1[Count - 1] do
				Count -= 1
			end
			table.insert(List, Count, i)
			table.insert(List1, Count, Largest)
		end
	end
	local CountList = #List
	local Gaps = p1.gaps
	local Buffer = table.create(#Items, 1)
	
	local function needed()
		-- upvalues: Items (copy), Buffer (copy), Gaps (copy), p1 (copy)
		local NewMin = 0
		local NewMin1 = 0
		local NewMin2 = 0
		local Count = 0
		local Count1 = 0
		local Count2 = 0
		
		for i, item in Items do
			local Form = item.forms[Buffer[i]]
			
			if Form ~= nil and Form.isHidden ~= true then
				if Form.slot == "leading" then
					NewMin += Form.min + (if Count > 0 then Gaps.leading else 0)
					Count += 1
				elseif Form.slot == "center" then
					NewMin1 += Form.min + (if Count1 > 0 then Gaps.center else 0)
					Count1 += 1
				else
					NewMin2 += Form.min + (if Count2 > 0 then Gaps.trailing else 0)
					Count2 += 1
				end
			end
		end
		return p1.required(NewMin, NewMin1, NewMin2)
	end
	
	local Buffer1 = table.create(CountList + 1, 0)
	
	for i2 = 0, CountList do
		if i2 > 0 then
			local Entry = List[i2]
			Buffer[Entry] += 1
		end
		Buffer1[i2 + 1] = needed()
	end
	table.freeze(List)
	table.freeze(Buffer1)
	
	return table.freeze({
		items = Items,
		stepCount = CountList,
		thresholds = Buffer1,
		resolve = function(p2): number
			-- upvalues: CountList (copy), Buffer1 (copy)
			for i = 0, CountList - 1 do
				if Buffer1[i + 1] <= p2 then
					return i
				end
			end
			return CountList
		end,
		formAt = function(p3, p4: number): number
			-- upvalues: CountList (copy), List (copy)
			local Count = 1
			
			for i = 1, math.min(p4, CountList) do
				if List[i] == p3 then
					Count += 1
				end
			end
			return Count
		end
	})
end