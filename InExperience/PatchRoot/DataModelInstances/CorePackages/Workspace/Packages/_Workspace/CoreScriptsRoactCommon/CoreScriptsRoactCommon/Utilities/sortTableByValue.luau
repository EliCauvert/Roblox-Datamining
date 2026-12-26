-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function defaultCompareFn(p1, p2): boolean
	return p1.value < p2.value
end

return function(List, p1)
	-- upvalues: defaultCompareFn (copy)
	local List1 = {}
	local DefaultCompareFn = if p1 then p1 else defaultCompareFn
	
	for Key, Value in List do
		table.insert(List1, { key = Key, value = Value })
	end
	table.sort(List1, DefaultCompareFn)
	
	return List1
end