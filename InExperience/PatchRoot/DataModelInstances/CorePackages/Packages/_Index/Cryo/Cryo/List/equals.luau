-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local EqualObjectsModule = require(script.Parent.Parent.equalObjects)

local function compare(p1, p2): boolean
	if type(p1) ~= "table" or type(p2) ~= "table" then
		return p1 == p2
	end
	if #p1 ~= #p2 then
		return false
	end
	for i = 1, #p1 do
		if p1[i] ~= p2[i] then
			return false
		end
	end
	return true
end

return function(...): boolean
	-- upvalues: EqualObjectsModule (copy), compare (copy)
	if EqualObjectsModule(...) then
		return true
	end
	local Selected = select(1, ...)
	
	for i = 2, select("#", ...) do
		if not compare(Selected, (select(i, ...))) then
			return false
		end
	end
	return true
end