-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local AddSystemInfoToArgsFunction = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local GetSearchViewportSizeFunction = require(Parent.DiscoveryUtils).getSearchViewportSize
local GetSearchResultsPageUrlModule = require(script.Parent.getSearchResultsPageUrl)
local GetSearchResultsPageConfigKeyModule = require(script.Parent.getSearchResultsPageConfigKey)
local FFlagSearchEmphasisViewportSduiModule = require(SearchResults.Flags.FFlagSearchEmphasisViewportSdui)
local Meta = nil

local function getViewportSnapshot(ConfigKey)
	-- upvalues: Meta (ref), GetSduiApiStoreFunction (copy), GetSearchViewportSizeFunction (copy)
	if Meta == nil then
		Meta = setmetatable({}, { __mode = "k" })
	end
	local Meta1 = Meta
	local Data = GetSduiApiStoreFunction().getData(ConfigKey)
	local Entry = Meta1[Data]
	
	if Entry ~= nil then
		return Entry
	end
	local SearchViewportSize = GetSearchViewportSizeFunction()
	
	if SearchViewportSize ~= nil then
		Meta1[Data] = SearchViewportSize
	end
	return SearchViewportSize
end

local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiSearchClientTemplateCache = SharedFlagsModule.FFlagSduiSearchClientTemplateCache
local FFlagSduiSearchGuidedPills = SharedFlagsModule.FFlagSduiSearchGuidedPills
local SduiSearchGuidedPillScopeModule = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)

local function buildPostBody(SearchQuery, SessionId, GlobalSessionId, CachedRobloxComponentToTemplateId, Vector, ConfigKey)
	-- upvalues: SduiSharedUtilitiesModule (copy), AddSystemInfoToArgsFunction (copy), FFlagSearchEmphasisViewportSduiModule (copy), FFlagSduiSearchClientTemplateCache (copy), FFlagSduiSearchGuidedPills (copy), SduiSearchGuidedPillScopeModule (copy)
	local Data = {
		searchQuery = SearchQuery,
		sessionId = SessionId,
		globalSessionId = GlobalSessionId,
		clientCapabilities = SduiSharedUtilitiesModule.SduiCapabilities.buildClientCapabilities():jsonEncode()
	}
	AddSystemInfoToArgsFunction(Data)
	
	if FFlagSearchEmphasisViewportSduiModule and Vector ~= nil then
		Data.viewportWidth = Vector.X
		Data.viewportHeight = Vector.Y
	end
	if FFlagSduiSearchClientTemplateCache and CachedRobloxComponentToTemplateId ~= nil and next(CachedRobloxComponentToTemplateId) ~= nil then
		Data.cachedRobloxComponentToTemplateId = CachedRobloxComponentToTemplateId
	end
	if FFlagSduiSearchGuidedPills and ConfigKey ~= nil then
		local SelectedOptionForRequest = SduiSearchGuidedPillScopeModule.getSelectedOptionForRequest(ConfigKey)
		
		if SelectedOptionForRequest ~= nil then
			local SuggestionsForRequest = SduiSearchGuidedPillScopeModule.getSuggestionsForRequest(ConfigKey)
			Data.guidedSearchContext = {
				selectedOption = SelectedOptionForRequest,
				suggestions = if SuggestionsForRequest == nil or #SuggestionsForRequest <= 0 then nil else SuggestionsForRequest
			}
		end
	end
	return Data
end

return function(SearchQuery, SessionId, GlobalSessionId, LoadTimer, p1)
	-- upvalues: FFlagSduiSearchClientTemplateCache (copy), GetSduiTemplateStoreFunction (copy), AppPage (copy), GetSearchResultsPageUrlModule (copy), GetSearchResultsPageConfigKeyModule (copy), FFlagSearchEmphasisViewportSduiModule (copy), getViewportSnapshot (copy), Parent (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), SduiSharedUtilitiesModule (copy), buildPostBody (copy), FFlagSduiSearchGuidedPills (copy)
	local CachedRobloxComponentToTemplateId = if FFlagSduiSearchClientTemplateCache then GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage.SearchPage) else nil
	local SearchResultsPageUrlModule = GetSearchResultsPageUrlModule(SearchQuery, SessionId, GlobalSessionId)
	local SearchResultsPageConfigKeyModule = GetSearchResultsPageConfigKeyModule(SessionId)
	local ViewportSnapshot = if FFlagSearchEmphasisViewportSduiModule then getViewportSnapshot(SearchResultsPageConfigKeyModule) else nil
	local SearchResultsPage = require(Parent.ServiceContractsProto).apppageplatform.search.search_results_page
	GetSduiApiStoreFunction().fetchIfNeeded({
		enableStreaming = true,
		responseType = SduiResponseType.Protobuf,
		url = SearchResultsPageUrlModule,
		surfaceKey = AppPage.SearchPage,
		configKey = SearchResultsPageConfigKeyModule,
		loadTimer = LoadTimer,
		apiProto = SearchResultsPage.GetSearchResultsPageResponse,
		enableTemplateCache = if FFlagSduiSearchClientTemplateCache then true else nil,
		mergeStrategy = SduiSharedUtilitiesModule.streamingFeedMergeStrategy,
		postConfig = {
			contentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType.Json,
			body = buildPostBody(SearchQuery, SessionId, GlobalSessionId, if FFlagSduiSearchClientTemplateCache then CachedRobloxComponentToTemplateId else nil, ViewportSnapshot, if FFlagSduiSearchGuidedPills then SearchResultsPageConfigKeyModule else nil)
		},
		buildRefreshPostBody = if FFlagSduiSearchGuidedPills then function()
			-- upvalues: buildPostBody (upval), SearchQuery (copy), SessionId (copy), GlobalSessionId (copy), FFlagSduiSearchClientTemplateCache (upval), GetSduiTemplateStoreFunction (upval), AppPage (upval), ViewportSnapshot (ref), FFlagSearchEmphasisViewportSduiModule (upval), getViewportSnapshot (upval), SearchResultsPageConfigKeyModule (copy)
			return (buildPostBody(SearchQuery, SessionId, GlobalSessionId, if FFlagSduiSearchClientTemplateCache then GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage.SearchPage) else nil, ViewportSnapshot or (if FFlagSearchEmphasisViewportSduiModule then getViewportSnapshot(SearchResultsPageConfigKeyModule) else nil), SearchResultsPageConfigKeyModule))
		end else nil
	}, p1)
end