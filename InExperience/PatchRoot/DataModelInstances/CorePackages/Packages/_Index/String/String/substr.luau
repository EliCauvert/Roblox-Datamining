-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Text: string, StartIndex: number, A: number): string
	return if A and A <= 0 then "" else string.sub(Text, StartIndex, A and StartIndex + A - 1 or nil)
end