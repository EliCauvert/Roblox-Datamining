-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Types.Component)
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)

function GetProfilePlatform(ProfileId)
	-- upvalues: EnumsModule (copy), GetProfilePlatformModule (copy)
	local Components = {
		{ component = EnumsModule.Components.UserProfileHeader },
		{ component = EnumsModule.Components.About }
	}
	table.insert(Components, { component = EnumsModule.Components.ProfileBackground })
	
	return GetProfilePlatformModule.API({
		includeComponentOrdering = false,
		profileId = ProfileId,
		profileType = EnumsModule.ProfileTypes.User,
		components = Components
	})
end

return GetProfilePlatform