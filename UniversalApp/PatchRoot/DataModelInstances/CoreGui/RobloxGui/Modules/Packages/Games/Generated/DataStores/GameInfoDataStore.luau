local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GameInfoModule = require(Games.StoreExtensions.GameInfo)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("Games.GameInfo", function(p1)
	-- upvalues: GameInfoModule (copy), CreateEntityStoreModule (copy)
	local NewGameInfo = GameInfoModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, {
		name = "Games.GameInfo",
		cache = {
			fetchedFields = table.freeze({
				"id", "name", "description", "rootPlaceId", "creatorType", "creatorId",
				"playerCount", "genreL1", "genreL2", "createdDate", "updatedDate",
				"favoriteCount", "totalVisits", "canonicalUrlPath", "isOfficiallyLicensed",
				"isCommunityLicensed", "isUnavailable", "maxPlayers"
			}),
			sanitizeItem = NewGameInfo.sanitizeItem,
			timeToLiveSec = NewGameInfo.timeToLive()
		},
		resolver = {
			shouldReplaceItems = true,
			logError = NewGameInfo.logError
		},
		fetchData = NewGameInfo.fetchData
	})
	local Copy = table.clone(EntityStoreModule)
	local ApiResult = NewGameInfo.api(EntityStoreModule)
	Copy.getUniverseIdForPlaceId = ApiResult.getUniverseIdForPlaceId
	Copy.fillMany = ApiResult.fillMany
	Copy.update = ApiResult.update
	Copy.updateMany = ApiResult.updateMany
	
	return Copy
end)