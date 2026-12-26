-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserProfilesModule = require(script:FindFirstAncestor("ProfileQRCode").Parent.UserProfiles)

return function(p1)
	-- upvalues: UserProfilesModule (copy)
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { p1 },
		query = UserProfilesModule.Queries.userProfilesDisplayNameAndUsernameByUserIds
	})
	
	return if UseUserProfilesFetchResult.data then {
		displayName = UserProfilesModule.Selectors.getDisplayNameFromId(UseUserProfilesFetchResult.data, p1) or "",
		username = UserProfilesModule.Selectors.getUsernameFromId(UseUserProfilesFetchResult.data, p1) or ""
	} else { displayName = "", username = "" }
end