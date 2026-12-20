local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local CreateLoggerModule = require(Parent.Host.createLogger)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local SearchTelemetryModule = require(Parent.SearchHeaderWidget.Generated.SearchTelemetry)
local SearchTabRoutesModule = require(SearchResults.searchTabRoutes)
local SearchResultsExperimentsModule = require(SearchResults.Generated.SearchResultsExperiments)
local HttpService = game:GetService("HttpService")
local SearchResults1 = CreateLoggerModule("SearchResults")

local function _(Text: string): string
	return if #Text <= 1950 then Text else string.sub(Text, 1, (utf8.offset(Text, 0, 1951) or 1951) - 1)
end

return function(Text: string, SearchType: string, p1, _)
	-- upvalues: SearchTabRoutesModule (copy), SearchResults1 (copy), HttpService (copy), RuntimeHostModule (copy), SessionsModule (copy), SearchTelemetryModule (copy), SearchResultsExperimentsModule (copy)
	if p1 ~= nil and p1 ~= "" and SearchType == "Auto" then
		SearchType = "Games"
	end
	local SearchTabRoutesModuleEntry = SearchTabRoutesModule[SearchType]
	
	if SearchTabRoutesModuleEntry == nil then
		SearchResults1.warning("submitSearch: the search type has no results tab, so the search does not open", { searchType = SearchType })
		
		return
	end
	local Text1 = if #Text <= 1950 then Text else string.sub(Text, 1, (utf8.offset(Text, 0, 1951) or 1951) - 1)
	local Guid = HttpService:GenerateGUID(true)
	local Guid1 = HttpService:GenerateGUID(true)
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	local CurrentRouteResult = RuntimeHost.navigation.currentRoute(false)
	local config = {
		topResultsSearchUuid = if SearchTabRoutesModuleEntry == SearchTabRoutesModule.TopResults then Guid else HttpService:GenerateGUID(true),
		gamesSearchUuid = if SearchTabRoutesModuleEntry == SearchTabRoutesModule.Games then Guid else HttpService:GenerateGUID(true),
		playersSearchUuid = if SearchTabRoutesModuleEntry == SearchTabRoutesModule.Players then Guid else HttpService:GenerateGUID(true)
	}
	local OmniSearch = SessionsModule.OmniSearch
	OmniSearch.set()
	OmniSearch.metadata.omniSearchUuid.set(Guid1)
	OmniSearch.metadata.searchKeyword.set(Text1)
	OmniSearch.metadata.searchType.set(SearchType)
	OmniSearch.metadata.searchTabUuid.set(Guid)
	OmniSearch.metadata.searchSourceEvent.set("ConfirmSearch")
	
	if SearchType ~= "Auto" then
		SearchTelemetryModule.sendSearch(SearchType, {
			act = "search",
			isAutoSearchType = false,
			kwd = Text1,
			locale = game:GetService("LocalizationService").RobloxLocaleId,
			currentPage = CurrentRouteResult
		})
	end
	SessionsModule.GameSearchAutocomplete.remove()
	SearchResultsExperimentsModule.SearchResultsPageUX.logExposure()
	RuntimeHost.navigation.navigate("SearchResultsContainer", {
		searchKeyword = Text1,
		searchUuid = Guid,
		searchType = SearchType,
		globalSessionId = Guid1,
		topResultsSearchUuid = config.topResultsSearchUuid,
		gamesSearchUuid = config.gamesSearchUuid,
		playersSearchUuid = config.playersSearchUuid,
		searchOriginPage = CurrentRouteResult,
		subtab = SearchTabRoutesModuleEntry
	})
end