return {
	messages = {
		GroupSidebarSectionPageRequest = "GroupSidebarSectionPageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:GroupSidebarSectionPageRequest_CachedRobloxComponentToTemplateIdEntry",
		GroupSidebarSectionPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GroupSidebarSectionPageResponse = "GroupSidebarSectionPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GroupSidebarSectionPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GroupSidebarSectionPageResponse_LocalizedLiteralsEntry",
		GroupSidebarSectionPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GroupSidebarSectionPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"GroupSidebarSectionPageRequest",
		"GroupSidebarSectionPageResponse"
	}
}