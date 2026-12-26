-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	Enum = { IN_APP = "IN_APP", IN_EXPERIENCE = "IN_EXPERIENCE" },
	get = function(): string
		return if game.GameId == 0 then "IN_APP" else "IN_EXPERIENCE"
	end
}