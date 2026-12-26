-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return (require(script.Parent.Parent.Parent.React).createContext({
	selectedFriendsSize = 0,
	selectedFriends = {},
	addFriend = function() end,
	removeFriend = function() end,
	isFriendSelected = function(): boolean
		return false
	end,
	preselectedUsers = {},
	onRemoveCallback = function() end
}))