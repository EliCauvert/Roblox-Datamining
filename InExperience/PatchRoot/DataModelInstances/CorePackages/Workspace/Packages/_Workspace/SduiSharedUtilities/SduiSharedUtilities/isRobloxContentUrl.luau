-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string): boolean
	return type(Text) == "string" and (string.match(Text, "^rbxthumb://") ~= nil or string.match(Text, "^rbxasset") ~= nil)
end