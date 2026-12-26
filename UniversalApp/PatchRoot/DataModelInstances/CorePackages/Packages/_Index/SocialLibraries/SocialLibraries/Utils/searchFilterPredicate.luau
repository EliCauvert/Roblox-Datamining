-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text1: string, Text: string): boolean
	return not Text1 or Text1 == "" or string.find(string.lower(Text), string.lower(Text1), 1, true) ~= nil
end