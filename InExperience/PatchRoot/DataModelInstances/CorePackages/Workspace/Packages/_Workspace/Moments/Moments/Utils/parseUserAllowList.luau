-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text: string, Number): boolean
	if not Text or Text == "" then
		return false
	end
	for _, Value in string.split(Text, ",") do
		local SS = Value:match("^%s*(.-)%s*$")
		
		if SS and tonumber(SS) == Number then
			return true
		end
	end
	return false
end