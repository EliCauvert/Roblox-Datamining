-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TableDifferenceModule = require(script.Parent.tableDifference)

local function membershipTable(p1) --[[ Line: 8 | Recovered 2 calls inlined by the compiler ]]
	local T = {}
	
	for i = 1, #p1 do
		T[p1[i]] = true
	end
	return T
end

local function listOfKeys(List) --[[ Line: 20 | Recovered 1 call inlined by the compiler ]]
	local List1 = {}
	
	for i, _ in pairs(List) do
		table.insert(List1, i)
	end
	return List1
end

return function(p2, p3)
	-- upvalues: TableDifferenceModule (copy), listOfKeys (copy), membershipTable (copy)
	return listOfKeys(TableDifferenceModule(membershipTable(p2), membershipTable(p3)))
end