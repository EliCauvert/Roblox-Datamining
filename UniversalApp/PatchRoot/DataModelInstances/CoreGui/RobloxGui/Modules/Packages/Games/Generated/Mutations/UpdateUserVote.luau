local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local CreateMutationModule = require(Parent.Data.createMutation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local UserVoteDataStoreModule = require(Games.Generated.DataStores.UserVoteDataStore)
local UserVoteModule = require(Games.StoreExtensions.UserVote)
local VotesDataStoreModule = require(Games.Generated.DataStores.VotesDataStore)

return table.freeze({
	call = function(p1)
		-- upvalues: UserVoteModule (copy), RuntimeHostModule (copy), VotesDataStoreModule (copy), GamesRequestsModule (copy), UserVoteDataStoreModule (copy), CreateMutationModule (copy)
		local UpdateUserVote = UserVoteModule.create(RuntimeHostModule.getRuntimeHost()).mutations.UpdateUserVote
		local config = { Votes = VotesDataStoreModule.get() }
		
		return CreateMutationModule({
			name = "UpdateUserVote",
			send = function(p2)
				-- upvalues: GamesRequestsModule (upval)
				return (GamesRequestsModule.UpdateUserVote(p2))
			end,
			record = {
				store = UserVoteDataStoreModule.get(),
				key = function(p2): string
					return (tostring(p2.universeId))
				end
			},
			guard = function(p2, p3)
				-- upvalues: UpdateUserVote (copy), config (copy)
				return UpdateUserVote.guard(p2, p3, config)
			end,
			onFailure = function(p2, p3)
				-- upvalues: UpdateUserVote (copy), config (copy)
				return UpdateUserVote.onFailure(p2, p3, config)
			end,
			optimistic = function(p2, p3)
				-- upvalues: UpdateUserVote (copy), config (copy)
				return UpdateUserVote.optimistic(p2, p3, config)
			end
		})(p1)
	end
})