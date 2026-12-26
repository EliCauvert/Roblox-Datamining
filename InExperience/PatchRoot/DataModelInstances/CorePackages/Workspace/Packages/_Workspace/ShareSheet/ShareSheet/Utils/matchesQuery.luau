-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Pattern, ...): boolean
	for _, Value in { ... } do
		if string.find(string.lower(Value), Pattern, 1, true) ~= nil then
			return true
		end
	end
	return false
end