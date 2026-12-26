-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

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
		end
	end
}