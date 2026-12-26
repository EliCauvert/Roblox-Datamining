-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(...): boolean
	for i = 1, select("#", ...) - 1 do
		if select(i, ...) ~= select(i + 1, ...) then
			return false
		end
	end
	return true
end