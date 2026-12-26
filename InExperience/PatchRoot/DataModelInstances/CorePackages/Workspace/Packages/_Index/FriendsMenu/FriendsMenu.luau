-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local v1 = script
local FFlagUpdateInvitesToUsePaginatedFriendsModule = require(v1.Flags.FFlagUpdateInvitesToUsePaginatedFriends)
local _ = require(v1.friendsMenuModalType)

return {
	["jest.config"] = script["jest.config"],
	EmptyFriendsList = require(script.Components.EmptyFriendsList),
	FriendsListContext = require(script.Context.FriendsListContext),
	FriendsListMsg = require(v1.Components.FriendsListMsg),
	FriendsMenuContextWrapper = require(script.Context.FriendsMenuContextWrapper),
	FriendsMenuFriendsList = require(v1.Components.FriendsMenuFriendsList),
	FriendsMenuSearch = require(script.Components.FriendsMenuSearch),
	FriendsMenuShareGameInviteLink = require(script.Components.FriendsMenuShareGameInviteLink),
	InviteFriendContext = require(script.Context.InviteFriendContext),
	InviteCallbackContext = require(script.Context.InviteCallbackContext),
	FriendsListContextProvider = if FFlagUpdateInvitesToUsePaginatedFriendsModule then require(script.Context.FriendsListContextProvider2) else require(script.Context.FriendsListContextProvider),
	InviteStatus = require(script.Constants).InviteStatus,
	FriendMenuType = require(script.Enums.FriendMenuType),
	SelectedUsersContext = require(script.Context.SelectedUsersContext),
	SelectedUsersScroller = require(script.Components.SelectedUsersScroller)
}