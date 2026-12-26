-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local SignalsReactModule = require(Parent.SignalsReact)
local RoduxKey = require(UserSearch.Common.Constants).RODUX_KEY
local GetDeepValueFunction = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local FFlagSduiUserSearchTile = require(Parent.SharedFlags).FFlagSduiUserSearchTile
local FFlagUserSearchRefreshPendingFriendshipStatusModule = require(UserSearch.Flags.FFlagUserSearchRefreshPendingFriendshipStatus)
local UseGetFriendshipStatusFunction = require(Parent.FriendsHydrationReact).useGetFriendshipStatus
local FollowingStore = require(Parent.DataHydration.Following).FollowingStore
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()
local Flags = { skipFetch = true }

local function useRefetchPendingFriendshipStatus(p1)
	-- upvalues: ReactModule (copy), GetResult (copy), Flags (copy)
	ReactModule.useEffect(function()
		-- upvalues: GetResult (upval), p1 (copy), Flags (upval)
		local FriendshipStatus = GetResult.GetFriendshipStatus(p1, Flags)
		
		if FriendshipStatus and FriendshipStatus.data(false) == Enum.FriendStatus.FriendRequestSent then
			GetResult.RefetchFriendshipStatus(p1)
		end
	end, { p1 })
end

return function(LocalUserId)
	-- upvalues: FFlagSduiUserSearchTile (copy), UseGetFriendshipStatusFunction (copy), FFlagUserSearchRefreshPendingFriendshipStatusModule (copy), ReactModule (copy), GetResult (copy), Flags (copy), FollowingStore (copy), SignalsReactModule (copy), LocalUserIdStore (copy), UseSelectorFunction (copy), GetDeepValueFunction (copy), RoduxKey (copy)
	if FFlagSduiUserSearchTile then
		local UseGetFriendshipStatusResult = UseGetFriendshipStatusFunction(LocalUserId)
		
		if FFlagUserSearchRefreshPendingFriendshipStatusModule then
			ReactModule.useEffect(function()
				-- upvalues: GetResult (upval), LocalUserId (copy), Flags (upval)
				local FriendshipStatus = GetResult.GetFriendshipStatus(LocalUserId, Flags)
				
				if FriendshipStatus and FriendshipStatus.data(false) == Enum.FriendStatus.FriendRequestSent then
					GetResult.RefetchFriendshipStatus(LocalUserId)
				end
			end, { LocalUserId })
		end
		return {
			status = UseGetFriendshipStatusResult,
			following = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
				-- upvalues: FollowingStore (upval), LocalUserId (copy)
				return FollowingStore.get().GetIsFollowing(LocalUserId)
			end, { LocalUserId }).data) == true,
			isMyself = SignalsReactModule.useSignalState(LocalUserIdStore.getCurrentUserId) == LocalUserId
		}
	else
		local UseGetFriendshipStatusResult1 = UseGetFriendshipStatusFunction(LocalUserId, Flags)
		
		if FFlagUserSearchRefreshPendingFriendshipStatusModule then
			ReactModule.useEffect(function()
				-- upvalues: GetResult (upval), LocalUserId (copy), Flags (upval)
				local FriendshipStatus = GetResult.GetFriendshipStatus(LocalUserId, Flags)
				
				if FriendshipStatus and FriendshipStatus.data(false) == Enum.FriendStatus.FriendRequestSent then
					GetResult.RefetchFriendshipStatus(LocalUserId)
				end
			end, { LocalUserId })
		end
		return UseSelectorFunction(function(p1)
			-- upvalues: GetDeepValueFunction (upval), RoduxKey (upval), LocalUserId (copy), UseGetFriendshipStatusResult1 (copy)
			return {
				status = UseGetFriendshipStatusResult1,
				following = (GetDeepValueFunction(p1, string.format("%s.Friends.followings.followingStatuses.%s", RoduxKey, LocalUserId)) or {}).isFollowing or false,
				isMyself = p1.LocalUserId == LocalUserId
			}
		end)
	end
end