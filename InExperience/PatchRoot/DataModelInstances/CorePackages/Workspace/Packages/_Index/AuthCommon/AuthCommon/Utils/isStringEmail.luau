-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string): boolean
	if Text and Text ~= "" then
		assert(Text, "")
		
		return string.find(Text, "^.+@.+%..+$") ~= nil
	else
		return false
	end
end