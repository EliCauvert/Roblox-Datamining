local SearchGamesPage = script:FindFirstAncestor("SearchGamesPage")
local Parent = SearchGamesPage.Parent
local SearchSduiMapperModule = require(Parent.OmniFeedSduiMapper.SearchSduiMapper)
local SearchGamesPageDefinitionModule = require(SearchGamesPage.Generated.SearchGamesPageDefinition)
local GamesSearchRecordsModule = require(SearchGamesPage.gamesSearchRecords)
local SearchViewportModule = require(SearchGamesPage.searchViewport)
local ToGamesSearchFeedModule = require(SearchGamesPage.toGamesSearchFeed)
local Identifier = require(Parent.OmniFeedSduiMapper.SearchSduiLocations).DISPLAY_LOCATION_SEARCH_RESULTS.identifier

return {
	dataKey = function(p1): string
		return `SearchGamesPage-{p1.gamesSearchUuid}`
	end,
	requestFields = function(p1, p2)
		-- upvalues: SearchViewportModule (copy)
		local SearchViewportModuleResult = SearchViewportModule(`SearchGamesPage-{p1.gamesSearchUuid}`, p2 ~= nil and p2.nextPage)
		
		return {
			viewportWidth = if SearchViewportModuleResult then SearchViewportModuleResult.X else nil,
			viewportHeight = if SearchViewportModuleResult then SearchViewportModuleResult.Y else nil
		}
	end,
	isEmpty = function(Callback): boolean
		-- upvalues: Identifier (copy)
		local CallbackResult = Callback(Identifier)
		
		if CallbackResult == nil then
			return false
		end
		local EntryOrder = CallbackResult.entry_order
		
		if type(EntryOrder) ~= "table" then
			return true
		end
		for _ in EntryOrder do
			return false
		end
		return true
	end,
	beforePageBuild = function(p1, _, p2)
		-- upvalues: GamesSearchRecordsModule (copy), Parent (copy)
		local GamesSearchRecordsModuleResult, GamesSearchRecordsModuleResult2 = GamesSearchRecordsModule(p1)
		local GetResult = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get()
		local GetResult1 = require(Parent.Games.Generated.DataStores.VotesDataStore).get()
		
		if p2 then
			GetResult.fillMany(GamesSearchRecordsModuleResult)
			GetResult1.fillMany(GamesSearchRecordsModuleResult2)
			
			return
		else
			GetResult.updateMany(GamesSearchRecordsModuleResult, false)
			GetResult1.updateMany(GamesSearchRecordsModuleResult2, false)
		end
	end,
	buildEntry = function(Callback, p1)
		-- upvalues: ToGamesSearchFeedModule (copy), SearchSduiMapperModule (copy), SearchGamesPageDefinitionModule (copy)
		local CallbackResult = Callback(false)
		local GamesSearchFeedModule = if CallbackResult then ToGamesSearchFeedModule(CallbackResult) else nil
		
		return if GamesSearchFeedModule == nil then nil else SearchSduiMapperModule({
			groups = GamesSearchFeedModule.groups,
			nextPageToken = GamesSearchFeedModule.nextPageToken,
			paginationMethod = GamesSearchFeedModule.paginationMethod,
			searchId = p1.gamesSearchUuid,
			searchQuery = p1.searchKeyword,
			configKey = `SearchGamesPage-{p1.gamesSearchUuid}`,
			surfaceKey = SearchGamesPageDefinitionModule.sduiPage.surfaceKey
		}, "DISPLAY_LOCATION_SEARCH_RESULTS")
	end,
	onEntryFailed = function(_, _) end
}