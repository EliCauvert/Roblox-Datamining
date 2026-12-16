return {
	messages = {
		GroupSidebarPageRequest = "GroupSidebarPageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry;4,presentation,,e,GroupSidebarPresentation,",
		GroupSidebarPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GroupSidebarPageResponse = "GroupSidebarPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GroupSidebarPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GroupSidebarPageResponse_LocalizedLiteralsEntry",
		GroupSidebarPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GroupSidebarPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {
		GroupSidebarPresentation = "GROUP_SIDEBAR_PRESENTATION_INVALID=0,GROUP_SIDEBAR_PRESENTATION_EXPANDED=1,GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH=2"
	},
	exports = {
		"GroupSidebarPageRequest",
		"GroupSidebarPageResponse",
		"GroupSidebarPresentation"
	}
}