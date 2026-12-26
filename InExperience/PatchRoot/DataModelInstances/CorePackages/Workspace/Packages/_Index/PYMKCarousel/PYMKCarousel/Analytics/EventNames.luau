-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DependenciesModule = require(script.Parent.Parent.dependencies)

return DependenciesModule.enumerate(script.Name, {
	CarouselLoadedWithUsers = "CarouselLoadedWithUsers",
	PYMKCarouselLoadingTime = "PYMKCarouselLoadingTime",
	UserSeen = "UserSeen",
	UserSeenCollection = "UserSeenCollection",
	UserPressed = "UserPressed",
	RequestFriendship = "RequestFriendship",
	AcceptFriendship = "AcceptFriendship",
	PYMKUserPresenceLoad = "PYMKUserPresenceLoad",
	CarouselGenericTileClicked = if DependenciesModule.getFFlagPYMKAddFriendsEntry() then "CarouselGenericTileClicked" else nil
})