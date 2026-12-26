-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(List, UserId)
	for _, Value in pairs(List) do
		if Value.userId == UserId then
			return Value
		end
	end
	return nil
end