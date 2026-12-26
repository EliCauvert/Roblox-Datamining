-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(p1, Text: string): boolean
	return Text ~= p1 and (string.find(Text, "#", 1, true) ~= nil and string.find(Text, "[^#%s]") == nil)
end