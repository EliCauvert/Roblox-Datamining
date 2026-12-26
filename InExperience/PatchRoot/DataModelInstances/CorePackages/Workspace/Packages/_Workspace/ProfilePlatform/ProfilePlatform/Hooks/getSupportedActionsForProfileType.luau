-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local _ = require(ProfilePlatform.Common.Enums)
local SupportedProfileTypesModule = require(ProfilePlatform.Components.CTARow.ProfileActions.SupportedProfileTypes)

return function(p1)
	-- upvalues: SupportedProfileTypesModule (copy)
	return SupportedProfileTypesModule[p1] or {}
end