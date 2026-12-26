-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("FriendsLanding").Parent

return {
	supportedActions = { "Chat", "JoinExperience" },
	chatEntryPoint = require(Parent.SocialCommon).Enums.ChatEntryPointNames.FriendsLandingPage,
	analytics = {
		surface = require(Parent.UserList).Enums.CtaSurfaces.FriendsLandingPage
	}
}