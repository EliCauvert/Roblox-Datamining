-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstantsModule = require(GameInvite.GameInviteConstants)
local _ = require(GameInvite.gameInviteModalType)
local GetCustomizedInvitePromptUserIdModule = require(script.Parent.getCustomizedInvitePromptUserId)

return function(p1)
	-- upvalues: GetCustomizedInvitePromptUserIdModule (copy), GameInviteConstantsModule (copy)
	return GetCustomizedInvitePromptUserIdModule(p1) and GameInviteConstantsModule.Triggers.DeveloperSingle or GameInviteConstantsModule.Triggers.DeveloperMultiple
end