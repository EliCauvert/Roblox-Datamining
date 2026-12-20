return {
	messages = {
		StreamPageRequest = "StreamPageRequest|1,cursor,,s,,;2,max_rows,,i,,;3,notification_id,,s,,optional;6,state,,s,,optional;4,client_capabilities,,m,client_capabilities.ClientCapabilities,;5,cached_roblox_component_to_template_id,,s,,map:StreamPageRequest_CachedRobloxComponentToTemplateIdEntry;7,client_attributes,,s,,map:StreamPageRequest_ClientAttributesEntry",
		StreamPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		StreamPageRequest_ClientAttributesEntry = "ClientAttributesEntry|1,key,,s,,;2,value,,s,,",
		StreamPageResponse = "StreamPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:StreamPageResponse_TemplatesEntry;4,localized_literals,,s,,map:StreamPageResponse_LocalizedLiteralsEntry;5,next_cursor,,s,,",
		StreamPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		StreamPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "StreamPageRequest", "StreamPageResponse" }
}