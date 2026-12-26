-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Players = game:GetService("Players")

return function(Object, Player)
	-- upvalues: Players (copy)
	local Player1 = nil
	for _, TextSource in ipairs(Object:GetChildren()) do
		if TextSource:IsA("TextSource") then
			Player1 = Players:GetPlayerByUserId(TextSource.UserId)
			
			if Player1 and Player1 ~= Player then
				return Player1.DisplayName
			end
		end
	end
	return nil
end