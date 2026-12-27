local IXPService = game:GetService("IXPService")
local ExpChatFriendsTabFewFriendsUserExperimentLayer = game:DefineFastString("ExpChatFriendsTabFewFriendsUserExperimentLayer", "ExperienceChat.FriendsTab.FewFriendsUser")
local Flag = false

return {
	logExposure = function()
		-- upvalues: Flag (ref), IXPService (copy), ExpChatFriendsTabFewFriendsUserExperimentLayer (copy)
		if not Flag then
			Flag = true
			pcall(function()
				-- upvalues: IXPService (upval), ExpChatFriendsTabFewFriendsUserExperimentLayer (upval)
				IXPService:LogFlagLinkedUserLayerExposure(ExpChatFriendsTabFewFriendsUserExperimentLayer)
			end)
			
			return
		end
	end
}