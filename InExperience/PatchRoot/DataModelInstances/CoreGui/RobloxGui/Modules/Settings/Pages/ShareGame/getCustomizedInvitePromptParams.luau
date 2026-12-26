-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ConstantsModule = require(game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Constants)
local FFlagFixPromptGameInviteUIMissingDisplayName = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags).FFlagFixPromptGameInviteUIMissingDisplayName

return function(ExperienceInviteOptions, Callback)
	-- upvalues: ConstantsModule (copy), FFlagFixPromptGameInviteUIMissingDisplayName (copy)
	local InviteUser = if ExperienceInviteOptions and ExperienceInviteOptions.InviteUser ~= 0 then ExperienceInviteOptions.InviteUser else nil
	local CallbackResult, CallbackResult2 = Callback(if InviteUser then ConstantsModule.Triggers.DeveloperSingle else ConstantsModule.Triggers.DeveloperMultiple, InviteUser)
	
	if not CallbackResult then
		return nil
	end
	local T = {}
	
	if FFlagFixPromptGameInviteUIMissingDisplayName and InviteUser then
		T.inviteUserId = InviteUser
	end
	if CallbackResult2 and ExperienceInviteOptions then
		if ExperienceInviteOptions.InviteMessageId ~= "" then
			T.inviteMessageId = ExperienceInviteOptions.InviteMessageId
		end
		if ExperienceInviteOptions.InviteUser ~= 0 then
			T.inviteUserId = ExperienceInviteOptions.InviteUser
		end
		if ExperienceInviteOptions.PromptMessage ~= "" then
			T.promptMessage = ExperienceInviteOptions.PromptMessage
		end
		if ExperienceInviteOptions.LaunchData ~= "" then
			T.launchData = ExperienceInviteOptions.LaunchData
		end
	end
	return T
end