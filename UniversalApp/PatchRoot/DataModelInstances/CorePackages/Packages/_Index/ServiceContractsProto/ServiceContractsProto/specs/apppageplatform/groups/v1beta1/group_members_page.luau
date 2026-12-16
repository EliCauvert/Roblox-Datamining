return {
	messages = {
		GroupMembersPageRequest = "GroupMembersPageRequest|1,group_id,,s,,;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_roblox_component_to_template_id,,s,,map:GroupMembersPageRequest_CachedRobloxComponentToTemplateIdEntry;4,role_set_id,,s,,;5,cursor,,s,,;6,config_key,,s,,;7,surface_key,,s,,",
		GroupMembersPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GroupMembersPageResponse = "GroupMembersPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GroupMembersPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GroupMembersPageResponse_LocalizedLiteralsEntry",
		GroupMembersPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GroupMembersPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "GroupMembersPageRequest", "GroupMembersPageResponse" }
}