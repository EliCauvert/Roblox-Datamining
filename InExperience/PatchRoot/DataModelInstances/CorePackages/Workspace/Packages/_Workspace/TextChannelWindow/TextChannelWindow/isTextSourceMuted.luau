-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ChatMuteModule = require(script:FindFirstAncestor("TextChannelWindow").Parent.ChatMute)

return function(Player: Player)
	-- upvalues: ChatMuteModule (copy)
	if ChatMuteModule.isUserIdMuted((tostring(Player.UserId))) then
		return true
	else
		local Player1 = game:GetService("Players"):GetPlayerByUserId(Player.UserId)
		
		return Player1 ~= nil and (ChatMuteModule.isUsernameMuted(Player1.Name) or ChatMuteModule.isDisplayNameMuted(Player1.DisplayName))
	end
end