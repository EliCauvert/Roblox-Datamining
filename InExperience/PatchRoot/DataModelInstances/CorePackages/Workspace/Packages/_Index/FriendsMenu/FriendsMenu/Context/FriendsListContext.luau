-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local ReactModule = require(FriendsMenu.Parent.React)
local _ = require(FriendsMenu.friendsMenuModalType)

return (ReactModule.createContext({
	hasFriends = false,
	isFetchingFriends = false,
	isFriendsListFetchFailed = false,
	searchFriendsString = "",
	friends = {},
	searchFriends = function()
		return {}
	end,
	fetchMoreFriends = function()
		return {}
	end,
	friendsNames = { loading = true }
}))