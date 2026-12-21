local SearchPeoplePage = script:FindFirstAncestor("SearchPeoplePage")
local SearchPeoplePageDefinitionModule = require(SearchPeoplePage.Generated.SearchPeoplePageDefinition)
local SearchSduiMapperModule = require(SearchPeoplePage.Parent.OmniFeedSduiMapper.SearchSduiMapper)
local ToPeopleSearchFeedModule = require(SearchPeoplePage.toPeopleSearchFeed)

return {
	dataKey = function(p1): string
		return `SearchPeoplePage-{p1.playersSearchUuid}`
	end,
	isStub = function(p1): boolean
		return (utf8.len(p1.searchKeyword) or 0) < 3
	end,
	buildEntry = function(Callback, p1)
		-- upvalues: ToPeopleSearchFeedModule (copy), SearchSduiMapperModule (copy), SearchPeoplePageDefinitionModule (copy)
		local CallbackResult = Callback(false)
		local PeopleSearchFeedModule = if CallbackResult then ToPeopleSearchFeedModule(CallbackResult) else nil
		
		return if PeopleSearchFeedModule == nil then nil else SearchSduiMapperModule({
			groups = PeopleSearchFeedModule.groups,
			nextPageToken = PeopleSearchFeedModule.nextPageToken,
			paginationMethod = PeopleSearchFeedModule.paginationMethod,
			searchId = p1.playersSearchUuid,
			searchQuery = p1.searchKeyword,
			configKey = `SearchPeoplePage-{p1.playersSearchUuid}`,
			surfaceKey = SearchPeoplePageDefinitionModule.sduiPage.surfaceKey
		}, "DISPLAY_LOCATION_SEARCH_RESULTS")
	end,
	onEntryFailed = function(_, _) end
}