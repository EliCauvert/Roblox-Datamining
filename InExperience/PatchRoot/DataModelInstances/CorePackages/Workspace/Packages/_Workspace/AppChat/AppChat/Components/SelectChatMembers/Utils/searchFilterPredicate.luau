-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text: string, p1): boolean
	if not Text or Text == "" then
		return true
	end
	local DisplayName = p1.displayName
	
	if p1.alias ~= nil then
		DisplayName ..= p1.alias
	end
	return string.find(string.lower(DisplayName), string.lower(Text), 1, true) ~= nil
end