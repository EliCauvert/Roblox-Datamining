-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, p1): boolean
	if p1 == nil then
		return false
	end
	for _, Value in List do
		if Value == p1 then
			return true
		end
	end
	return false
end