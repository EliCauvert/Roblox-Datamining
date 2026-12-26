-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, Scale, Scale1, p2, p3): number
	local p4 = p3 or 0
	local Smallest = p1 - Scale1 * Scale * 2
	
	if p2 then
		Smallest = math.min(Smallest, p2 * Scale)
	end
	return (math.max(Smallest, p4))
end