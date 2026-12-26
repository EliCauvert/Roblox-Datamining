-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local function getProperty(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1[p2]
	end)
	
	return Success == true and Result or nil
end

local function propertyMatch(p1, List): boolean
	for i, Value in pairs(List) do
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy), i (copy)
			return p1[i]
		end)
		
		if (Success == true and Result or nil) ~= Value then
			return false
		end
	end
	return true
end

return function(Object, p2)
	-- upvalues: propertyMatch (copy)
	for _, Descendant in ipairs(Object:GetDescendants()) do
		if propertyMatch(Descendant, p2) then
			return Descendant
		end
	end
	return nil
end