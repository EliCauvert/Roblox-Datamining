local config = {
	Windows = true,
	iOS = true,
	Android = true,
	OSX = true,
	Win32 = true,
	Windows_Universal = true
}

return {
	isOnPartySupportedDevice = function(Player): boolean
		-- upvalues: config (copy)
		return Player.VRDevice == "" and typeof(Player.OsPlatform) == "string" and config[Player.OsPlatform] == true
	end,
	tryCreate = function(Player, Player1, Callback): boolean
		-- upvalues: config (copy)
		if not Player then
			return false
		elseif Player.PartyId == "" or Player1.PartyId ~= "" then
			return false
		elseif Player.VRDevice == "" and (typeof(Player.OsPlatform) == "string" and config[Player.OsPlatform] == true) and (Player1.VRDevice == "" and (typeof(Player1.OsPlatform) == "string" and config[Player1.OsPlatform] == true)) then
			local PartyInviteNudgeInExperience, PartyInviteNudgeInExperience2 = Callback(Player.UserId, Player1.UserId, "PartyInviteNudgeInExperience")
			
			return PartyInviteNudgeInExperience and (typeof(PartyInviteNudgeInExperience2) == "table" and PartyInviteNudgeInExperience2.nudge ~= nil)
		else
			return false
		end
	end
}