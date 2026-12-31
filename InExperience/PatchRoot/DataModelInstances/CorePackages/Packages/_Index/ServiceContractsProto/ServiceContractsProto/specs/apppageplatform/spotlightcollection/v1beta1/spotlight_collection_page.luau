return {
	messages = {
		SpotlightCollectionPageRequest = "SpotlightCollectionPageRequest|1,spotlight_collection_id,,s,,;2,session_id,,s,,;3,client_capabilities,,m,client_capabilities.ClientCapabilities,;4,page_parameters,,s,,map:SpotlightCollectionPageRequest_PageParametersEntry",
		SpotlightCollectionPageRequest_PageParametersEntry = "PageParametersEntry|1,key,,s,,;2,value,,s,,",
		SpotlightCollectionPageResponse = "SpotlightCollectionPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:SpotlightCollectionPageResponse_TemplatesEntry;4,localized_literals,,s,,map:SpotlightCollectionPageResponse_LocalizedLiteralsEntry",
		SpotlightCollectionPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		SpotlightCollectionPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"SpotlightCollectionPageRequest",
		"SpotlightCollectionPageResponse"
	}
}