-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetInServerPlayersStoreModule = require(FriendsChat.Stores.GetInServerPlayersStore)
local _ = require(script.Parent.SuggestedUserTypes)
local DataStatus = DataHydrationModule.DataStatus
local Set = {
	[Enum.FriendStatus.NotFriend] = true,
	[Enum.FriendStatus.FriendRequestSent] = true,
	[Enum.FriendStatus.FriendRequestReceived] = true
}

local function isSameEligibility(p1, p2): boolean
	if p1.isPending ~= p2.isPending or p1.isEnabled ~= p2.isEnabled or #p1.userIds ~= #p2.userIds then
		return false
	end
	for i, UserId in p1.userIds do
		if p2.userIds[i] ~= UserId then
			return false
		end
	end
	return true
end

return function(List, IsEnabled)
	-- upvalues: ReactModule (copy), DataHydrationModule (copy), SignalsModule (copy), GetInServerPlayersStoreModule (copy), DataStatus (copy), Set (copy), isSameEligibility (copy), SignalsReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: DataHydrationModule (upval), List (copy), SignalsModule (upval), IsEnabled (copy), GetInServerPlayersStoreModule (upval), DataStatus (upval), Set (upval), isSameEligibility (upval)
		local GetResult = DataHydrationModule.Friends.FriendsStore.get()
		local T = {}
		
		for _, Value in List do
			T[Value] = true
		end
		return SignalsModule.createComputed(function(p3)
			-- upvalues: IsEnabled (upval), GetInServerPlayersStoreModule (upval), T (copy), GetResult (copy), DataStatus (upval), Set (upval)
			if not IsEnabled then
				return { isPending = false, isEnabled = false, userIds = {} }
			end
			local UserIds = {}
			local IsPending = false
			local Count = 0
			
			for _, Value in GetInServerPlayersStoreModule(false).getUserIds(p3) do
				if Count >= 25 then break end
				if not T[Value] then
					Count += 1
					local FriendshipStatus = GetResult.GetFriendshipStatus(Value)
					local DataResult = FriendshipStatus.data(p3)
					
					if DataResult == nil then
						IsPending = IsPending or FriendshipStatus.status(p3) == DataStatus.NotReady
					elseif Set[DataResult] then
						table.insert(UserIds, Value)
					end
				end
			end
			return {
				isEnabled = true,
				userIds = UserIds,
				isPending = IsPending
			}
		end, isSameEligibility)
	end, { table.concat(List, ","), IsEnabled })))
	local UseRefResult = ReactModule.useRef(false)
	local IsPending = not UseRefResult.current and (UseSignalStateResult.isPending or UseSignalStateResult.isEnabled ~= IsEnabled)
	ReactModule.useLayoutEffect(function()
		-- upvalues: IsPending (copy), IsEnabled (copy), UseRefResult (copy)
		if not IsPending and IsEnabled then
			UseRefResult.current = true
		end
	end, { IsPending, IsEnabled })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), IsPending (copy)
		return {
			userIds = UseSignalStateResult.userIds,
			isLoading = IsPending
		}
	end, { UseSignalStateResult, IsPending })
end