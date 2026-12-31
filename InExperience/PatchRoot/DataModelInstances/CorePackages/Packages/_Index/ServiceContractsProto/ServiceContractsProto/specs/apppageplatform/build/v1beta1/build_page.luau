return {
	messages = {
		BuildPageRequest = "BuildPageRequest|1,page_id,,s,,;2,session_id,,s,,;3,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		BuildPageResponse = "BuildPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:BuildPageResponse_TemplatesEntry;4,localized_literals,,s,,map:BuildPageResponse_LocalizedLiteralsEntry",
		BuildPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		BuildPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "BuildPageRequest", "BuildPageResponse" }
}