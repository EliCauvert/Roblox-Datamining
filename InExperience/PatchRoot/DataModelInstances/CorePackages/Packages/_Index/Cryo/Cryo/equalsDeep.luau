-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local EqualObjectsModule = require(script.Parent.equalObjects)

local function compareDeep(List, List1): boolean
	-- upvalues: compareDeep (copy)
	if type(List) ~= "table" or type(List1) ~= "table" then
		return List == List1
	end
	for i, Value in List do
		if not compareDeep(List1[i], Value) then
			return false
		end
	end
	for i1, Value1 in List1 do
		if not compareDeep(List[i1], Value1) then
			return false
		end
	end
	return true
end

return function(...): boolean
	-- upvalues: EqualObjectsModule (copy), compareDeep (copy)
	if EqualObjectsModule(...) then
		return true
	end
	local Selected = select(1, ...)
	
	for i = 2, select("#", ...) do
		if not compareDeep(Selected, (select(i, ...))) then
			return false
		end
	end
	return true
end