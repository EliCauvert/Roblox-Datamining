-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FriendsRequestsModule = require(Parent.DataHydration.FriendsRequests)
local GetResult = DataHydrationModule.Friends.FriendsStore.get()
local GetResult1 = FriendsRequestsModule.FriendsRequestsStore.get()
local Flags = { skipFetch = true }

return function(Enabled)
	-- upvalues: ReactModule (copy), GetResult1 (copy), SignalsModule (copy), GetResult (copy), Flags (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), GetResult1 (upval)
		return if Enabled == false then nil else GetResult1.getFriendsRequests()
	end, { Enabled })
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), GetResult (upval), Flags (upval)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: UseMemoResult (upval), GetResult (upval), Flags (upval)
			local DataResult = if UseMemoResult then UseMemoResult.data(p1) else nil
			
			if not DataResult then
				return {}
			end
			local List = {}
			
			for _, Request in DataResult.requests do
				local FriendshipStatus = GetResult.GetFriendshipStatus(Request.id, Flags)
				local DataResult1 = if FriendshipStatus then FriendshipStatus.data(p1) else nil
				
				if DataResult1 == nil or DataResult1 == Enum.FriendStatus.FriendRequestReceived then
					table.insert(List, Request)
				end
			end
			return List
		end)
	end, { UseMemoResult })))
end