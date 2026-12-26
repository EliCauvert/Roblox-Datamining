-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ObjectIsModule = require(script.Parent.objectIs)

return function(List, List1): boolean
	-- upvalues: ObjectIsModule (copy)
	if ObjectIsModule(List, List1) then
		return true
	end
	if typeof(List) ~= "table" or List == nil or typeof(List1) ~= "table" or List1 == nil then
		return false
	end
	for i, Value in List do
		if not ObjectIsModule(List1[i], Value) then
			return false
		end
	end
	for i1, Value1 in List1 do
		if not ObjectIsModule(List[i1], Value1) then
			return false
		end
	end
	return true
end