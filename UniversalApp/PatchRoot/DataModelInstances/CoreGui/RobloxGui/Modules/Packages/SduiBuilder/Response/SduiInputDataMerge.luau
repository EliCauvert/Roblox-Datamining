local _ = script:FindFirstAncestor("SduiBuilder").Parent

local function _(p1): boolean
	return typeof(p1) == "table" and #p1 > 0
end

local function shallowAssignFromNew(Tbl, List)
	local Tbl1 = Tbl
	
	for i, value in List do
		if Tbl1[i] ~= value then
			if Tbl1 == Tbl then
				Tbl1 = table.clone(Tbl)
			end
			Tbl1[i] = value
		end
	end
	return Tbl1
end

local _ = function(Tbl, List)
	if #List == 0 then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for _, value in List do
		table.insert(Copy, value)
	end
	return Copy
end

local function mergeInto(Tbl, List1, Callback, List)
	-- upvalues: shallowAssignFromNew (copy), mergeInto (copy)
	local Copy = Tbl
	
	local function _(Key, p1)
		-- upvalues: Copy (ref), Tbl (copy)
		if Copy[Key] ~= p1 then
			if Copy == Tbl then
				Copy = table.clone(Tbl)
			end
			Copy[Key] = p1
		end
	end
	
	for i, value in List1 do
		if typeof(value) ~= "table" then
			if Copy[i] ~= value then
				if Copy == Tbl then
					Copy = table.clone(Tbl)
				end
				Copy[i] = value
			end
			continue
		end
		table.insert(List, (tostring(i)))
		local Entry = Tbl[i]
		local CallbackResult = if Callback then Callback(List, value, Entry) else nil
		
		if CallbackResult == "preserve" then
			table.remove(List)
		else
			if CallbackResult == "replace" then
				if Copy[i] ~= value then
					if Copy == Tbl then
						Copy = table.clone(Tbl)
					end
					Copy[i] = value
				end
			elseif CallbackResult == "merge" then
				local Value = if Entry == nil then value else shallowAssignFromNew(Entry, value)
				
				if Copy[i] ~= Value then
					if Copy == Tbl then
						Copy = table.clone(Tbl)
					end
					Copy[i] = Value
				end
			elseif CallbackResult == "append" then
				if Entry == nil then
					if Copy[i] ~= value then
						if Copy == Tbl then
							Copy = table.clone(Tbl)
						end
						Copy[i] = value
					end
				elseif typeof(value) == "table" and #value > 0 then
					local Entry1 = nil
					if #value == 0 then
						Entry1 = Entry
					else
						local Copy1 = table.clone(Entry)
						
						for _, value1 in value do
							table.insert(Copy1, value1)
						end
						Entry1 = Copy1
					end
					if Copy[i] ~= Entry1 then
						if Copy == Tbl then
							Copy = table.clone(Tbl)
						end
						Copy[i] = Entry1
					end
				else
					local ShallowAssignFromNewResult = shallowAssignFromNew(Entry, value)
					
					if Copy[i] ~= ShallowAssignFromNewResult then
						if Copy == Tbl then
							Copy = table.clone(Tbl)
						end
						Copy[i] = ShallowAssignFromNewResult
					end
				end
			else
				local T = if Entry == nil then {} else Entry
				
				if typeof(value) == "table" and #value > 0 then
					local T1 = nil
					if #value == 0 then
						T1 = T
					else
						local Copy2 = table.clone(T)
						
						for _, value2 in value do
							table.insert(Copy2, value2)
						end
						T1 = Copy2
					end
					if Copy[i] ~= T1 then
						if Copy == Tbl then
							Copy = table.clone(Tbl)
						end
						Copy[i] = T1
					end
				else
					local MergeIntoResult = mergeInto(T, value, Callback, List)
					
					if Copy[i] ~= MergeIntoResult then
						if Copy == Tbl then
							Copy = table.clone(Tbl)
						end
						Copy[i] = MergeIntoResult
					end
				end
			end
			table.remove(List)
		end
	end
	return Copy
end

return {
	ifOverlap = function(List, List1): boolean
		if List == nil or #List == 0 then
			return false
		end
		local t = {}
		
		for _, value in List do
			t[value] = true
		end
		for _, value1 in List1 do
			if t[value1] then
				return true
			end
		end
		return false
	end,
	merge = function(Tbl, p1, p2)
		-- upvalues: mergeInto (copy)
		local MergeIntoResult = mergeInto(Tbl, p1, p2, {})
		
		return if MergeIntoResult == Tbl then table.clone(Tbl) else MergeIntoResult
	end
}