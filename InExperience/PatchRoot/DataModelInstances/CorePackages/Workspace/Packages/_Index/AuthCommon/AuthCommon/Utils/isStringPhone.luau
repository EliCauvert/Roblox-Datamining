-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text: string): boolean
	if Text and Text ~= "" then
		assert(Text, "")
		local Enabled = #Text:gsub("[^%d]", "") >= 6
		
		return string.find(Text, "^%+*[%d%-%s%.%(%)]+$") ~= nil and Enabled
	else
		return false
	end
end