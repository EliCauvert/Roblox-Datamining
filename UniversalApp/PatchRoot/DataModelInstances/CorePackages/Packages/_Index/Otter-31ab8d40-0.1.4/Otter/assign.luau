-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, ...)
	for i = 1, select("#", ...) do
		for i1, Value in pairs((select(i, ...))) do
			p1[i1] = Value
		end
	end
	return p1
end