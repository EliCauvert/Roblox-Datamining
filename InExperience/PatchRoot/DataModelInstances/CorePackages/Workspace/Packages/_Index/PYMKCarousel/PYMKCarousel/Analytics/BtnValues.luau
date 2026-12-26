-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local DependenciesModule = require(script.Parent.Parent.dependencies)
local GetFFlagPYMKAddFriendsEntryFunction = DependenciesModule.getFFlagPYMKAddFriendsEntry

return DependenciesModule.enumerate(script.Name, {
	RequestFriendship = "requestFriendship",
	OpenPeopleList = "openPeopleList",
	AcceptFriendship = "acceptFriendship",
	FindFriends = if GetFFlagPYMKAddFriendsEntryFunction() then "findFriends" else "",
	SeeAll = if GetFFlagPYMKAddFriendsEntryFunction() then "seeAll" else ""
})