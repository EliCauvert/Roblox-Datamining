local _ = script:FindFirstAncestor("PageRuntime").Parent
local config = {
	onEndReached = true,
	headerActions = true,
	headerTitle = true,
	listItems = true,
	listMounts = true,
	listOverscan = true,
	reportCommitted = true
}

local function _(p1): boolean
	-- upvalues: config (copy)
	return config[p1] == true
end

local _ = function(Text: string): boolean
	return string.match(Text, "^on%u") ~= nil
end

local function createPropsReader(List)
	-- upvalues: config (copy)
	local List1 = {}
	local Tbl = {}
	
	for i, value in List do
		if config[i] ~= true then
			if string.match(i, "^on%u") ~= nil then
				Tbl[i] = value
			else
				table.insert(List1, i)
				Tbl[i] = false
			end
		end
	end
	local CountList1 = #List1
	
	return function(p1)
		-- upvalues: Tbl (copy), CountList1 (copy), List1 (copy), List (copy)
		local Copy = table.clone(Tbl)
		
		for i = 1, CountList1 do
			local Entry = List1[i]
			Copy[Entry] = List[Entry](p1)
		end
		return Copy
	end
end

return {
	createPropsReader = createPropsReader,
	viewModelProps = function(p1, p2)
		-- upvalues: createPropsReader (copy)
		return createPropsReader(p1)(p2)
	end
}