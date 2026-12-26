-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(List): boolean
	for _, Value in List do
		if Value.current == nil then
			return false
		end
	end
	return true
end