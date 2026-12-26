-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local _ = require(FriendsMenu.friendsMenuModalType)
local ConstantsModule = require(FriendsMenu.Constants)
local GetFFlagFriendsMenuDummyLoadingFriendsFixFunction = require(Parent.SharedFlags).GetFFlagFriendsMenuDummyLoadingFriendsFix

local function v4(FriendFrequentRank)
	-- upvalues: GetFFlagFriendsMenuDummyLoadingFriendsFixFunction (copy), ConstantsModule (copy)
	return {
		displayName = "",
		hasVerifiedBadge = false,
		isFetching = true,
		isFriend = true,
		lastLocation = "",
		name = "",
		presence = "",
		isLoadingPlaceholder = true,
		friendFrequentRank = FriendFrequentRank,
		friendRank = FriendFrequentRank,
		id = GetFFlagFriendsMenuDummyLoadingFriendsFixFunction() and ConstantsModule.DummyFriendsPrefix .. tostring(FriendFrequentRank) or tostring(FriendFrequentRank),
		lastOnline = DateTime.now()
	}
end

return function(p1)
	-- upvalues: v4 (copy)
	local T = {}
	
	for i = 1, p1 do
		T[i] = v4(i)
	end
	return T
end