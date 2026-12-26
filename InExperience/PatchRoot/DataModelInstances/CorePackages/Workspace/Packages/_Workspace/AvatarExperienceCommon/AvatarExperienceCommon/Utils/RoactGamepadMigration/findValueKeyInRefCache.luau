-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Current, List)
	for i, Value in List do
		if Value.current == Current then
			return i
		end
	end
	return nil
end