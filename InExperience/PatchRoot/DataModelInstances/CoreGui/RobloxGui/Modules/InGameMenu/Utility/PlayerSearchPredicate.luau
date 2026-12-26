-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(Text: string, Text1: string, p1): boolean
	return Text == nil or Text == "" or (p1 and string.find(utf8.nfdnormalize(p1):lower(), utf8.nfdnormalize(Text):lower(), 1, true) ~= nil or string.find(Text1:lower(), Text:lower(), 1, true) ~= nil)
end