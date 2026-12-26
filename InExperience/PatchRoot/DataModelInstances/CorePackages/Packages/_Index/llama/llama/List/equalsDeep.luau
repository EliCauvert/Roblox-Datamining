-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local EqualObjectsModule = require(script.Parent.Parent.equalObjects)

local function equalsDeepOneWay(p1, p2): boolean
	-- upvalues: equalsDeepOneWay (copy)
	if type(p1) == "table" and type(p2) == "table" then
		for i = 1, #p1 do
			if not equalsDeepOneWay(p1[i], p2[i]) then
				return false
			end
		end
	elseif p1 ~= p2 then
		return false
	end
	return true
end

return function(...): boolean
	-- upvalues: EqualObjectsModule (copy), equalsDeepOneWay (copy)
	if EqualObjectsModule(...) then
		return true
	end
	local Selected = select("#", ...)
	
	for i = 1, Selected do
		local Selected1 = select(i, ...)
		
		for i1 = 1, Selected do
			if i1 ~= i and not equalsDeepOneWay(Selected1, (select(i1, ...))) then
				return false
			end
		end
	end
	return true
end