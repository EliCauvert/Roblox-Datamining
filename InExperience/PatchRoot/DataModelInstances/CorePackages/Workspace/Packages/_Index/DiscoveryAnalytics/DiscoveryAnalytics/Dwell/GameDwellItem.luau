-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	identity = function(p1): string
		return `{if p1.rank > 0 then `rank:{p1.rank}` else `cell:{p1.cell}`}/{p1.universeId}/{p1.adFlag}/{p1.adId}`
	end
}