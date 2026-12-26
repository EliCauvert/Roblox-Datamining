-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Players = game:GetService("Players")

return function(Object)
	-- upvalues: Players (copy)
	if not Object then
		return nil
	end
	for _, Player in pairs(Players:GetPlayers()) do
		local Character = Player.Character
		
		if Character and Object:IsDescendantOf(Character) then
			return Player
		end
	end
	return nil
end