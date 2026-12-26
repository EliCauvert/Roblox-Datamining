-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Player: Player)
	return if Player.DisplayName == nil or Player.DisplayName == "" then Player.Name else Player.DisplayName
end