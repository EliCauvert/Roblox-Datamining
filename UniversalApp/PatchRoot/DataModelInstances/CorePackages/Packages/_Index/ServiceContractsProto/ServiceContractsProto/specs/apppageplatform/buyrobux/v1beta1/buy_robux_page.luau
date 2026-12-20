return {
	messages = {
		GetBuyRobuxSduiPageRequest = "GetBuyRobuxSduiPageRequest|1,payment_session_id,,s,,optional;2,purchase_flow_id,,s,,optional;3,client_capabilities,,m,client_capabilities.ClientCapabilities,;4,cached_roblox_component_to_template_id,,s,,map:GetBuyRobuxSduiPageRequest_CachedRobloxComponentToTemplateIdEntry",
		GetBuyRobuxSduiPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GetBuyRobuxSduiPageResponse = "GetBuyRobuxSduiPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GetBuyRobuxSduiPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GetBuyRobuxSduiPageResponse_LocalizedLiteralsEntry",
		GetBuyRobuxSduiPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetBuyRobuxSduiPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"GetBuyRobuxSduiPageRequest",
		"GetBuyRobuxSduiPageResponse"
	}
}