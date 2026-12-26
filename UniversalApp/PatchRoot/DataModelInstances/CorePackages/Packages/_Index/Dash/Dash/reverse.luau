-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InsertFunction = table.insert

return function(p1)
	-- upvalues: InsertFunction (copy)
	local T = {}
	
	for i = #p1, 1, -1 do
		InsertFunction(T, p1[i])
	end
	return T
end