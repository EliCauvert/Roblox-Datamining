-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Array = require(script:FindFirstAncestor("ApolloLocalState").Parent.LuauPolyfill).Array

return function(_, p1, p2)
	-- upvalues: Array (copy)
	local Tbl = p1 or {}
	local p3 = p2 or {}
	
	if #p3 == 0 then
		return Tbl
	elseif #Tbl == 0 then
		return p3
	else
		return Array.concat(table.clone(Tbl), p3)
	end
end