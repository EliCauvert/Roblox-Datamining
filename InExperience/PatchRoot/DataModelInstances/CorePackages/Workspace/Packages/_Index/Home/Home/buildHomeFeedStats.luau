-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local function readInputValue(InputData) --[[ Line: 7 | Recovered 2 calls inlined by the compiler ]]
	local Kind = if InputData == nil then nil else InputData.kind
	
	return if Kind == nil then nil else Kind.value
end

local function isFeed(p1): boolean --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	return type(p1) == "table" and type(p1.entry_map) == "table"
end

local List = {
	"universe_items", "game_items", "song_items", "event_items", "user_items",
	"items", "cards"
}

local function hasItemList(p1): boolean
	-- upvalues: List (copy)
	for _, Value in List do
		if type(p1[Value]) == "table" then
			return true
		end
	end
	return false
end

local function hasSortId(p2): boolean --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	local SortId = p2.sort_id
	
	return SortId ~= nil and SortId ~= ""
end

local function readPoolId(p2) --[[ Line: 34 | Recovered 2 calls inlined by the compiler ]]
	local PoolId = p2.pool_id
	
	return if type(PoolId) == "string" and PoolId ~= "" then PoolId else nil
end

local function readSortId(p2, p3) --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	local SortId = p3.sort_id
	
	return if SortId == nil or SortId == "" then p2 else tostring(SortId)
end

local function countSortItems(p2, p3, p4, p5): number
	-- upvalues: List (copy), readPoolId (copy)
	local PoolId = readPoolId(p2)
	
	if PoolId == nil then
		local Total = 0
		
		for _, Value in List do
			local v1 = p2[Value]
			
			if type(v1) == "table" then
				Total += #v1
			end
		end
		return Total
	else
		local Text: string = `{p5}/{PoolId}`
		
		if p4[Text] then
			return 0
		else
			p4[Text] = true
			local ContentPools = p3.content_pools
			local ContentPool = if type(ContentPools) == "table" then ContentPools[PoolId] else nil
			local Items = if type(ContentPool) == "table" then ContentPool.items else nil
			
			return if type(Items) == "table" then #Items else 0
		end
	end
end

return function(p6)
	-- upvalues: List (copy), countSortItems (copy), readInputValue (copy), readPoolId (copy), hasSortId (copy), readSortId (copy), isFeed (copy)
	local T = {}
	
	if type(p6) ~= "table" then
		return T
	end
	local T1 = {}
	local Flag = nil
	
	for _, Value in p6.page_entries or {} do
		local InputData = Value.input_data
		local InputValue = readInputValue(InputData)
		
		if isFeed(InputValue) then
			for Position, Value1 in InputValue.entry_order or {} do
				local Entry = InputValue.entry_map[Value1]
				
				if Entry ~= nil then
					local InputData1 = Entry.input_data
					local InputValue1 = readInputValue(InputData1)
					
					if type(InputValue1) == "table" then
						Flag = true
						
						if readPoolId(InputValue1) == nil then
							Flag = false
							
							for _, Value2 in List do
								if type(InputValue1[Value2]) == "table" then
									Flag = true
									break
								end
							end
						end
						local Flag1: boolean = Flag
						
						if not Flag1 then
							Flag1 = hasSortId(InputValue1)
						end
						if Flag1 then
							local SortId = readSortId(Value1, InputValue1)
							local CountSortItemsResult = if Flag then countSortItems(InputValue1, InputValue, T1, SortId) else nil
							local Entry1 = T[SortId]
							
							if Entry1 == nil then
								T[SortId] = { itemCount = CountSortItemsResult, position = Position }
							elseif CountSortItemsResult ~= nil then
								Entry1.itemCount = (Entry1.itemCount or 0) + CountSortItemsResult
							end
						end
					end
				end
			end
		end
	end
	return T
end