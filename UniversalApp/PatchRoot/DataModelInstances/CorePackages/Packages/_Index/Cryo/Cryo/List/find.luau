-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2): number?
	for i = 1, #p1 do
		if p1[i] == p2 then
			return i
		end
	end
	return nil
end