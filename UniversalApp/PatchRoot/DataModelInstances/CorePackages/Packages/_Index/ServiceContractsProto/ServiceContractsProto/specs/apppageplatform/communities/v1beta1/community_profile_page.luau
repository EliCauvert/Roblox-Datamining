return {
	messages = {
		CommunityProfilePageRequest = "CommunityProfilePageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:CommunityProfilePageRequest_CachedRobloxComponentToTemplateIdEntry",
		CommunityProfilePageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		CommunityProfilePageResponse = "CommunityProfilePageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:CommunityProfilePageResponse_TemplatesEntry;4,localized_literals,,s,,map:CommunityProfilePageResponse_LocalizedLiteralsEntry",
		CommunityProfilePageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		CommunityProfilePageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"CommunityProfilePageRequest",
		"CommunityProfilePageResponse"
	}
}