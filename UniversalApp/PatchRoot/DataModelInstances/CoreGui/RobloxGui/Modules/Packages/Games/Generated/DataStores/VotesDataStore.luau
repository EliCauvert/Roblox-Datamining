local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local VotesModule = require(Games.StoreExtensions.Votes)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.Votes", function(p1)
	-- upvalues: VotesModule (copy), GamesRequestsModule (copy), CreateEntityStoreModule (copy)
	local NewVotes = VotesModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "Games.Votes",
		cache = { sanitizeItem = NewVotes.sanitizeItem },
		resolver = { logError = NewVotes.logError },
		fetchData = function(List)
			-- upvalues: GamesRequestsModule (upval), NewVotes (copy)
			local List1 = {}
			
			for i in List do
				table.insert(List1, i)
			end
			table.sort(List1)
			
			return GamesRequestsModule.GetGameVotes({ universeIds = table.concat(List1, ",") }):andThen(function(Result)
				-- upvalues: NewVotes (upval), List1 (copy)
				return NewVotes.fromResponse(Result, List1)
			end)
		end
	})
	local Copy = table.clone(EntityStoreModule)
	local ApiResult = NewVotes.api(EntityStoreModule)
	Copy.fillVoteItems = ApiResult.fillVoteItems
	Copy.updateVoteItem = ApiResult.updateVoteItem
	Copy.updateVoteItems = ApiResult.updateVoteItems
	
	return Copy
end)