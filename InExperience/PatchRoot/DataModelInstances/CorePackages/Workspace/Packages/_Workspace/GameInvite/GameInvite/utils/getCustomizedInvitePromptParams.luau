-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local GetCustomizedInvitePromptUserIdModule = require(script.Parent.getCustomizedInvitePromptUserId)
local _ = require(GameInvite.gameInviteModalType)
local FFlagFixPromptGameInviteUIMissingDisplayName = require(Parent.SharedFlags).FFlagFixPromptGameInviteUIMissingDisplayName

return function(ExperienceInviteOptions, Trigger, Callback)
	-- upvalues: GetCustomizedInvitePromptUserIdModule (copy), FFlagFixPromptGameInviteUIMissingDisplayName (copy)
	local CustomizedInvitePromptUserIdModule = GetCustomizedInvitePromptUserIdModule(ExperienceInviteOptions)
	local CallbackResult, CallbackResult2 = Callback(Trigger, CustomizedInvitePromptUserIdModule)
	
	if not CallbackResult then
		return nil
	end
	local Data = { trigger = Trigger }
	
	if FFlagFixPromptGameInviteUIMissingDisplayName and CustomizedInvitePromptUserIdModule then
		Data.inviteUserId = CustomizedInvitePromptUserIdModule
	end
	if CallbackResult2 and ExperienceInviteOptions then
		if ExperienceInviteOptions.InviteMessageId ~= "" then
			Data.inviteMessageId = ExperienceInviteOptions.InviteMessageId
		end
		if CustomizedInvitePromptUserIdModule then
			Data.inviteUserId = CustomizedInvitePromptUserIdModule
		end
		if ExperienceInviteOptions.PromptMessage ~= "" then
			Data.promptMessage = ExperienceInviteOptions.PromptMessage
		end
		if ExperienceInviteOptions.LaunchData ~= "" then
			Data.launchData = ExperienceInviteOptions.LaunchData
		end
	end
	return Data
end