-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Player: Player): boolean
	local JoinData = Player:GetJoinData()
	local Number = JoinData and tonumber(JoinData.ReferredByPlayerId)
	
	return Number == nil or Number == 0
end