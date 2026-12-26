-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, Text: string)
	local v1 = p1
	
	for _, Value in ipairs(Text:split(".")) do
		if v1[Value] == nil then
			return nil
		end
		v1 = v1[Value]
	end
	return v1
end