-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1, Key, Callback)
	if p1[Key] == nil then
		p1[Key] = Callback(p1, Key)
	end
	return p1[Key]
end