-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string): string
	if utf8.len(Text) == nil then
		return string.lower(Text)
	else
		return string.lower(utf8.nfdnormalize(Text))
	end
end