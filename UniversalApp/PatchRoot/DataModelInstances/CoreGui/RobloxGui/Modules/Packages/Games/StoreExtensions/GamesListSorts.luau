local Games = script:FindFirstAncestor("Games")
local _ = Games.Parent

return {
	create = function(_)
		-- upvalues: Games (copy)
		return {
			fetchData = function(_, _)
				-- upvalues: Games (upval)
				return require(Games.Generated.GamesRequests).GetSortsMetadata({
					sessionId = require(Games.Generated.StateStores.DiscoverPageSessionStateStore).get().get()
				}):andThen(function(Result)
					local SortMetadata = Result and Result.sortMetadata
					
					if not SortMetadata then
						error("No sort list found in response.")
					end
					local Sorts = {}
					
					for _, value in SortMetadata do
						table.insert(Sorts, {
							name = value.sortId,
							displayName = value.sortDisplayName,
							gameSetTypeId = tostring(value.gameSetTypeId),
							gameSetTargetId = value.gameSetTargetId
						})
					end
					return { sorts = Sorts }
				end)
			end
		}
	end
}