-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("Foundation").Parent
local DashModule = require(Parent.Dash)
local ReactIsModule = require(Parent.ReactIs)

local function isTableNotBinding(p1): boolean --[[ Line: 7 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ReactIsModule (copy)
	return type(p1) == "table" and not ReactIsModule.isBinding(p1)
end

local function deepJoin(Tbl, List)
	-- upvalues: ReactIsModule (copy), deepJoin (copy), isTableNotBinding (copy)
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		if isTableNotBinding(Value) then
			local Entry = Copy[i]
			
			if isTableNotBinding(Entry) then
				Copy[i] = deepJoin(Copy[i], Value)
				continue
			end
		end
		Copy[i] = Value
	end
	return Copy
end

return function(p1, List)
	-- upvalues: deepJoin (copy), DashModule (copy)
	local T = {}
	
	if type(p1) == "table" and type(List) == "table" then
		for i, _ in List do
			T[i] = p1[i]
		end
	end
	return (DashModule.union(p1, (deepJoin(List, T))))
end