return {
	messages = {
		DevStoreSeeAllRequest = "DevStoreSeeAllRequest|1,universe_id,,l,,",
		DevStoreSeeAllResponse = "DevStoreSeeAllResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:DevStoreSeeAllResponse_TemplatesEntry;4,localized_literals,,s,,map:DevStoreSeeAllResponse_LocalizedLiteralsEntry",
		DevStoreSeeAllResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		DevStoreSeeAllResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "DevStoreSeeAllRequest", "DevStoreSeeAllResponse" }
}