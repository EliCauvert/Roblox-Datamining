-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InsertFunction = table.insert

return function(List)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for i, _ in List do
		InsertFunction(T, i)
	end
	return T
end