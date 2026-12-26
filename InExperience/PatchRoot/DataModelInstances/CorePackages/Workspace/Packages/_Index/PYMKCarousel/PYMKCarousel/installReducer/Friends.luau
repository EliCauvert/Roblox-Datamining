-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DependenciesModule = require(script:FindFirstAncestor("PYMKCarousel").dependencies)
local RoduxFriends = DependenciesModule.RoduxFriends
local ConvertActionsFunction = DependenciesModule.convertActions
local FriendsActionAdaptorFunction = DependenciesModule.friendsActionAdaptor
local Llama = DependenciesModule.llama
local FriendsOmniActionAdaptorModule = require(script.Parent.friendsOmniActionAdaptor)
local Config = {
	countsByUserId = {},
	byUserId = {},
	requests = {
		receivedCount = 0,
		newFriendRequestsCount = 0,
		byUserId = {},
		mutualFriends = {},
		sentAt = {},
		sourceUniverseIds = {}
	},
	recommendations = { byUserId = {}, bySource = {} },
	friendshipStatus = {},
	friendsRankByUserId = {}
}
local InstallReducerResult = RoduxFriends.installReducer()

local function _(p1)
	-- upvalues: Llama (copy), FriendsActionAdaptorFunction (copy), RoduxFriends (copy), FriendsOmniActionAdaptorModule (copy)
	return Llama.Dictionary.join(FriendsActionAdaptorFunction(RoduxFriends), FriendsOmniActionAdaptorModule(p1))
end

return function(p1)
	-- upvalues: ConvertActionsFunction (copy), InstallReducerResult (copy), Llama (copy), FriendsActionAdaptorFunction (copy), RoduxFriends (copy), FriendsOmniActionAdaptorModule (copy), Config (copy)
	return ConvertActionsFunction(InstallReducerResult, Llama.Dictionary.join(FriendsActionAdaptorFunction(RoduxFriends), FriendsOmniActionAdaptorModule(p1)), Config)
end