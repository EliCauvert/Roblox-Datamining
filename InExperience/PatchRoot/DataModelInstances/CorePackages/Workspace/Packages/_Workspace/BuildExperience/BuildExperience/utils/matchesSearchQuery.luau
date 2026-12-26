-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text: string, Text1: string): boolean
	return Text1 == "" or Text ~= nil and Text ~= "" and string.find(string.lower(Text), string.lower(Text1), 1, true) ~= nil
end