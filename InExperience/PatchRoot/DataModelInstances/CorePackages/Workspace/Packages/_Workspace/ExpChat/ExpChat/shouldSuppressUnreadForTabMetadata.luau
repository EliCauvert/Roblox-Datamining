-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Text: string): boolean
	return Text ~= nil and Text ~= "" and (string.sub(Text, 1, 18) == "Roblox.ChatEnabled" or (string.sub(Text, 1, 14) == "Roblox.Welcome" or (string.sub(Text, 1, 14) == "Roblox.Summary" or string.sub(Text, 1, 22) == "Roblox.Whisper.Welcome")))
end