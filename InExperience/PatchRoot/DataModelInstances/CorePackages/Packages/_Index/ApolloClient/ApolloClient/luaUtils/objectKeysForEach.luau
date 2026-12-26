-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(List, Callback: (any) -> ())
	for i, _ in List do
		Callback(i)
	end
end