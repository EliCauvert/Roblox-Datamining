-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Types.Component)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GetSupportedActionsForProfileTypeModule = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)

return function()
	-- upvalues: EnumsModule (copy), GetSupportedActionsForProfileTypeModule (copy)
	return {
		{ component = EnumsModule.Components.ContactProfileHeader },
		{ component = EnumsModule.Components.ContactDescription },
		{
			isActionsV2Supported = true,
			component = EnumsModule.Components.Actions,
			supportedActions = GetSupportedActionsForProfileTypeModule(EnumsModule.ProfileTypes.Contact)
		}
	}
end