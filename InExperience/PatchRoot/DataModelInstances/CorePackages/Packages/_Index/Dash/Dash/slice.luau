-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local InsertFunction = table.insert

return function(p1, p2, p3)
	-- upvalues: InsertFunction (copy)
	local T = {}
	local p4 = p2 or 1
	local p5 = p3 or #p1
	
	if p4 < 0 then
		p4 = #p1 + p4
	end
	if p5 and p5 < 0 then
		p5 = #p1 + p5
	end
	for i = p4, p5 do
		InsertFunction(T, p1[i])
	end
	return T
end