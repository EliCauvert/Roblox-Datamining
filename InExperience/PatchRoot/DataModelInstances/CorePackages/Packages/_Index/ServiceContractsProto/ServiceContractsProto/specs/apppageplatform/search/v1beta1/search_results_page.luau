return {
	messages = {
		GetSearchResultsPageRequest = "GetSearchResultsPageRequest|1,search_query,,s,,;2,session_id,,s,,;3,vertical_type,,e,SearchResultsPageVerticalType,;4,global_session_id,,s,,;5,client_capabilities,,m,client_capabilities.ClientCapabilities,;6,guided_search_context,,m,GuidedSearchContext,",
		GuidedSearchContext = "GuidedSearchContext|1,selected_option,,s,,;2,suggestions,,m,GuidedSearchSuggestion,repeated",
		GuidedSearchSuggestion = "GuidedSearchSuggestion|1,id,,s,,;2,query,,s,,",
		GetSearchResultsPageResponse = "GetSearchResultsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GetSearchResultsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GetSearchResultsPageResponse_LocalizedLiteralsEntry",
		GetSearchResultsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetSearchResultsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {
		SearchResultsPageVerticalType = "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_INVALID=0,SEARCH_RESULTS_PAGE_VERTICAL_TYPE_BLENDED=1,SEARCH_RESULTS_PAGE_VERTICAL_TYPE_GAME=2,SEARCH_RESULTS_PAGE_VERTICAL_TYPE_USER=3"
	},
	exports = {
		"GetSearchResultsPageRequest",
		"GuidedSearchContext",
		"GuidedSearchSuggestion",
		"GetSearchResultsPageResponse",
		"SearchResultsPageVerticalType"
	}
}