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