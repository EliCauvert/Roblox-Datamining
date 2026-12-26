-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Set = {
	Windows = true,
	iOS = true,
	Android = true,
	OSX = true,
	Win32 = true,
	Windows_Universal = true
}

return {
	isOnPartySupportedDevice = function(Player): boolean
		-- upvalues: Set (copy)
		return Player.VRDevice == "" and typeof(Player.OsPlatform) == "string" and Set[Player.OsPlatform] == true
	end,
	tryCreate = function(Player, Player1, Callback): boolean
		-- upvalues: Set (copy)
		if not Player then
			return false
		elseif Player.PartyId == "" or Player1.PartyId ~= "" then
			return false
		elseif Player.VRDevice == "" and (typeof(Player.OsPlatform) == "string" and Set[Player.OsPlatform] == true) and (Player1.VRDevice == "" and (typeof(Player1.OsPlatform) == "string" and Set[Player1.OsPlatform] == true)) then
			local PartyInviteNudgeInExperience, PartyInviteNudgeInExperience2 = Callback(Player.UserId, Player1.UserId, "PartyInviteNudgeInExperience")
			
			return PartyInviteNudgeInExperience and (typeof(PartyInviteNudgeInExperience2) == "table" and PartyInviteNudgeInExperience2.nudge ~= nil)
		else
			return false
		end
	end
}