return {
	messages = {
		GroupPeekPageRequest = "GroupPeekPageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:GroupPeekPageRequest_CachedRobloxComponentToTemplateIdEntry",
		GroupPeekPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GroupPeekPageResponse = "GroupPeekPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GroupPeekPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GroupPeekPageResponse_LocalizedLiteralsEntry",
		GroupPeekPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GroupPeekPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "GroupPeekPageRequest", "GroupPeekPageResponse" }
}