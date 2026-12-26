-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local function valuesEqual(Key, Key1, Keys): boolean
	-- upvalues: valuesEqual (copy)
	if Key == Key1 then
		return true
	end
	if type(Key) ~= "table" or type(Key1) ~= "table" then
		return false
	end
	local Keys1 = Keys or {}
	
	if Keys1[Key] == Key1 then
		return true
	end
	Keys1[Key] = Key1
	
	for i, Value in Key do
		if not valuesEqual(Value, Key1[i], Keys1) then
			return false
		end
	end
	for i1 in Key1 do
		if Key[i1] == nil then
			return false
		end
	end
	return true
end

local function itemContentsEqual(List, List1): boolean
	-- upvalues: valuesEqual (copy)
	for i, Value in List do
		if i ~= "position" and not valuesEqual(Value, List1[i]) then
			return false
		end
	end
	for i1 in List1 do
		if i1 ~= "position" and List[i1] == nil then
			return false
		end
	end
	return true
end

return {
	build = function(p1, p2)
		-- upvalues: itemContentsEqual (copy)
		local T = if p2 == nil then {} else p2.items
		local T1 = if p2 == nil then {} else p2.byKey
		local Buffer = table.create(#p1)
		local ByKey = {}
		local Enabled = false
		
		for i = #p1, 1, -1 do
			local v1 = p1[i]
			local StableKey = v1.stable_key
			
			if ByKey[StableKey] == nil then
				local Entry = T1[StableKey]
				
				if Entry ~= nil and (Entry == v1 or itemContentsEqual(Entry, v1)) then
					v1 = Entry
				end
				table.insert(Buffer, v1)
				ByKey[StableKey] = v1
				Enabled = Enabled or T[#Buffer] ~= v1
			end
		end
		return if p2 == nil or Enabled or #Buffer ~= #T then { items = Buffer, byKey = ByKey } else p2
	end,
	getKey = function(p3)
		return p3.stable_key
	end
}