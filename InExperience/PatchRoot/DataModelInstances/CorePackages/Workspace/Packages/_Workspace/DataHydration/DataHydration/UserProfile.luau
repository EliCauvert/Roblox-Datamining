-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UserProfileDataHydrationModule = require(script.UserProfileDataHydration)

return {
	resolveField = UserProfileDataHydrationModule.resolveField,
	updateFromHydration = UserProfileDataHydrationModule.updateFromHydration,
	getAndFetchUserInfo = UserProfileDataHydrationModule.getAndFetchUserInfo,
	getAndFetchUserNames = UserProfileDataHydrationModule.getAndFetchUserNames,
	getAndFetchUserNamesByUserIds = UserProfileDataHydrationModule.getAndFetchUserNamesByUserIds
}