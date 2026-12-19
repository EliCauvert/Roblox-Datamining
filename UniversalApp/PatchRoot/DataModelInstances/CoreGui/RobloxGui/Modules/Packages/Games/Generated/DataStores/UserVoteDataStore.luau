local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local UserVoteModule = require(Games.StoreExtensions.UserVote)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.UserVote", function(p1)
	-- upvalues: UserVoteModule (copy), HostFlagsModule (copy), CreateEntityStoreModule (copy), Games (copy)
	local NewUserVote = UserVoteModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "Games.UserVote",
		cache = {
			fetchedFields = table.freeze({ "userVote", "canVote", "reasonForNotVoteable" }),
			timeToLiveSec = HostFlagsModule().FIntUSER_VOTE_CACHE_TTL_SECONDS
		},
		resolver = {
			canMultiGet = false,
			canMutate = true,
			logError = NewUserVote.logError
		},
		fetchData = NewUserVote.fetchData
	})
	local Copy = table.clone(EntityStoreModule)
	
	function Copy.clear()
		-- upvalues: Games (upval), EntityStoreModule (copy)
		require(Games.Generated.DataStores.VotesDataStore).get().clear()
		EntityStoreModule.clear()
	end
	
	local Copy1 = table.clone(Copy)
	local ApiResult = NewUserVote.api(Copy)
	Copy1.getOptimisticAndFetch = ApiResult.getOptimisticAndFetch
	Copy1.getOptimisticAndFetchMany = ApiResult.getOptimisticAndFetchMany
	
	return Copy1
end)