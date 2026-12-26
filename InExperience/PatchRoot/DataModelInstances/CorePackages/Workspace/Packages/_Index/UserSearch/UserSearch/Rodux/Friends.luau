-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local RoduxFriendsModule = require(UserSearch.Rodux.RoduxFriends)
local ConvertActionsFunction = require(Parent.SocialReducerAdaptors).convertActions
local FriendsActionAdaptorFunction = require(Parent.SocialReducerAdaptors).friendsActionAdaptor

return ConvertActionsFunction(RoduxFriendsModule.installReducer(), FriendsActionAdaptorFunction(RoduxFriendsModule), {
	countsByUserId = {},
	byUserId = {},
	requests = { receivedCount = 0 },
	recommendations = {},
	friendshipStatus = {},
	followings = {},
	friendsRankByUserId = {}
})