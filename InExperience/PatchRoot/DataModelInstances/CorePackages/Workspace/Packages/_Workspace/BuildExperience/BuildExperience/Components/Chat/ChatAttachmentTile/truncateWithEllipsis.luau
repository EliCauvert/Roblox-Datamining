-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Text: string, A: number): string
	local OffsetResult = utf8.offset(Text, A + 1)
	
	return if OffsetResult == nil or OffsetResult > #Text then Text else string.sub(Text, 1, OffsetResult - 1) .. "…"
end