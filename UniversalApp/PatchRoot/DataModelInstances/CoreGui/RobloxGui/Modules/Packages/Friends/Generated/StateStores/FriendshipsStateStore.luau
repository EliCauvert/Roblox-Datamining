local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local FriendshipsModule = require(Friends.StoreExtensions.Friendships)

local function defaults()
	return { friendStatus = {}, friends = {} }
end

local function createState()
	-- upvalues: defaults (copy), CreateSignalMapModule (copy), SignalsExperimentalModule (copy)
	local DefaultsResult = defaults()
	local SignalMapModule = CreateSignalMapModule(DefaultsResult.friendStatus)
	local SignalMapModule1 = CreateSignalMapModule(DefaultsResult.friends)
	local Count = 0
	
	return {
		getFriendStatus = SignalMapModule.get,
		friendStatusMap = SignalMapModule,
		getFriends = SignalMapModule1.get,
		friendsMap = SignalMapModule1,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), SignalMapModule (copy), SignalMapModule1 (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: SignalMapModule (upval), SignalMapModule1 (upval)
				SignalMapModule.clear()
				SignalMapModule1.clear()
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function() end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local ApiFunction = FriendshipsModule.api

local function create(Host)
	-- upvalues: createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local State, State2 = createState()
	local Clear = ObserveIdentityFunction(Host.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy)
		Clear()
		State2()
	end
	
	local ApiResult = ApiFunction(State, Host)
	
	return {
		getFriendStatus = State.getFriendStatus,
		friendStatusMap = State.friendStatusMap,
		getFriends = State.getFriends,
		friendsMap = State.friendsMap,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		applyPresences = ApiResult.applyPresences,
		applyResponse = ApiResult.applyResponse,
		fetchMoreFriends = ApiResult.fetchMoreFriends,
		getAllFriends = ApiResult.getAllFriends,
		getFriendsInGame = ApiResult.getFriendsInGame,
		getOnlineFriends = ApiResult.getOnlineFriends,
		hasFriendsInGame = ApiResult.hasFriendsInGame,
		refetchAllFriends = ApiResult.refetchAllFriends,
		searchFriends = ApiResult.searchFriends
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("Friends.Friendships", function(Host)
		-- upvalues: create (copy), Friends (copy), FriendshipsModule (copy)
		local CreateResult = create(Host)
		local list = {
			require(Friends.PresenceSyncDriver)({ host = Host, store = CreateResult }).start(),
			require(Friends.Generated.Realtime.FriendshipsRealtime).start(FriendshipsModule.realtime)
		}
		local DisposeFunction = CreateResult.dispose
		
		function CreateResult.dispose()
			-- upvalues: list (copy), DisposeFunction (copy)
			for _, value in list do
				value()
			end
			DisposeFunction()
		end
		
		return CreateResult
	end).get
})