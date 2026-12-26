-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetFFlagEnableAppChatInExperienceFunction = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience
local GetShouldShowPlatformChatBasedOnPolicyModule = require(script:FindFirstAncestor("Chrome").Flags.GetShouldShowPlatformChatBasedOnPolicy)

return function()
	-- upvalues: GetFFlagEnableAppChatInExperienceFunction (copy), GetShouldShowPlatformChatBasedOnPolicyModule (copy)
	return GetFFlagEnableAppChatInExperienceFunction() and GetShouldShowPlatformChatBasedOnPolicyModule()
end