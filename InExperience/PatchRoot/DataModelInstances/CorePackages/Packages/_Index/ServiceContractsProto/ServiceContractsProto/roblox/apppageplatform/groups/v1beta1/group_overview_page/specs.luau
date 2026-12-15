return {
	messages = {
		GroupOverviewPageRequest = "GroupOverviewPageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:GroupOverviewPageRequest_CachedRobloxComponentToTemplateIdEntry;4,experiences_page_token,,s,,",
		GroupOverviewPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GroupOverviewPageResponse = "GroupOverviewPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GroupOverviewPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GroupOverviewPageResponse_LocalizedLiteralsEntry",
		GroupOverviewPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GroupOverviewPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "GroupOverviewPageRequest", "GroupOverviewPageResponse" }
}