-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Text: string)
	return (Text:gsub("+", " "):gsub("%%(%x%x)", function(p1): string
		return (string.char((tonumber(p1, 16))))
	end))
end