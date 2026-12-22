local SearchPeoplePage = script:FindFirstAncestor("SearchPeoplePage")
local Parent = SearchPeoplePage.Parent
local SearchPeoplePageDefinitionModule = require(SearchPeoplePage.Generated.SearchPeoplePageDefinition)
local SearchSduiLocationsModule = require(Parent.OmniFeedSduiMapper.SearchSduiLocations)
local SearchSduiMapperModule = require(Parent.OmniFeedSduiMapper.SearchSduiMapper)
local ToPeopleSearchFeedModule = require(SearchPeoplePage.toPeopleSearchFeed)
local Identifier = SearchSduiLocationsModule.DISPLAY_LOCATION_SEARCH_PEOPLE_TAB.identifier

return {
	dataKey = function(p1): string
		return `SearchPeoplePage-{p1.playersSearchUuid}`
	end,
	isStub = function(p1): boolean
		return (utf8.len(p1.searchKeyword) or 0) < 3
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
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB")
	end,
	onEntryFailed = function(_, _) end
}