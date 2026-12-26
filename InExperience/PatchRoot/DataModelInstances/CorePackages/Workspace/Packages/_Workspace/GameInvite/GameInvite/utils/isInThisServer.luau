-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("GameInvite").Parent.DataHydration)

return function(p1, GameId): boolean
	return p1 ~= nil and (GameId ~= "" and p1.gameId == GameId)
end