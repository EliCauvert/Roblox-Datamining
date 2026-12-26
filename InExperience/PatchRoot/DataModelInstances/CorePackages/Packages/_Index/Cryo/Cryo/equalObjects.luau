-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(...): boolean
	local Selected = select(1, ...)
	
	for i = 2, select("#", ...) do
		if Selected ~= select(i, ...) then
			return false
		end
	end
	return true
end