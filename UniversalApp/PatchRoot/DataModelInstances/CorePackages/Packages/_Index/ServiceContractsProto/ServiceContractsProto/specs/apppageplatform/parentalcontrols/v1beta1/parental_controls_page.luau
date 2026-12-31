return {
	messages = {
		ParentalControlsPageRequest = "ParentalControlsPageRequest|1,cached_roblox_component_to_template_id,,s,,map:ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,page_key,,s,,;4,page_params,,m,struct.Struct,;5,pagination,,m,RequestPagination,",
		ParentalControlsPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		ParentalControlsPageResponse = "ParentalControlsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:ParentalControlsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:ParentalControlsPageResponse_LocalizedLiteralsEntry;5,pagination,,m,ResponsePagination,",
		ParentalControlsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		ParentalControlsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,",
		RequestPagination = "RequestPagination|1,cursor,,s,,",
		ResponsePagination = "ResponsePagination|1,next_cursor,,s,,"
	},
	enums = {},
	exports = {
		"ParentalControlsPageRequest",
		"ParentalControlsPageResponse",
		"RequestPagination",
		"ResponsePagination"
	}
}