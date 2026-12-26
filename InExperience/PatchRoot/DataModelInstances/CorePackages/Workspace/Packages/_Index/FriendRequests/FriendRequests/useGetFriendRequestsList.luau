-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local GetResult = require(Parent.DataHydration.FriendsRequests).FriendsRequestsStore.get()
local DataStatus = DataHydrationModule.DataStatus
local Flags = { skipFetch = true }

return function(p1)
	-- upvalues: ReactModule (copy), GetResult (copy), Flags (copy), SignalsModule (copy), DataStatus (copy), SignalsReactModule (copy)
	local IsSkipFetch: boolean = p1 ~= nil and p1.skipFetch == true
	local ForceFetch: boolean = p1 == nil or p1.forceFetch == true
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetResult (upval), Flags (upval)
		return GetResult.getFriendsRequests(Flags)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: IsSkipFetch (copy), GetResult (upval), ForceFetch (copy)
		if not IsSkipFetch then
			GetResult.getFriendsRequests({ forceFetch = ForceFetch })
		end
	end, { IsSkipFetch, ForceFetch })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			local DataResult = UseMemoResult.data(p2)
			
			return if DataResult then DataResult.requests else {}
		end)
	end, { UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), DataStatus (upval)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: UseMemoResult (upval), DataStatus (upval)
			return UseMemoResult.status(p2) == DataStatus.NotReady
		end)
	end, { UseMemoResult })
	
	return SignalsReactModule.useSignalState(UseMemoResult1), SignalsReactModule.useSignalState(UseMemoResult2), (ReactModule.useCallback(function()
		-- upvalues: GetResult (upval)
		GetResult.fetchMoreFriendsRequests()
	end, {}))
end