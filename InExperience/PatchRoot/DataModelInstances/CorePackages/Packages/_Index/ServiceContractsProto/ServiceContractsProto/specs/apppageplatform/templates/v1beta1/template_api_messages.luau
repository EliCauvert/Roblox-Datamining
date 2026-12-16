return {
	messages = {
		DisplayLocationTemplateMapping = "DisplayLocationTemplateMapping|1,display_location,,e,display_location.DisplayLocation,;2,roblox_component_to_template_id,,s,,map:DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry",
		DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry = "RobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GetTemplatesRequest = "GetTemplatesRequest|1,display_locations,,e,display_location.DisplayLocation,repeated;2,client_capabilities,,m,client_capabilities.ClientCapabilities,;3,cached_component_mappings,,m,DisplayLocationTemplateMapping,repeated;4,locale,,s,,",
		GetTemplatesResponse = "GetTemplatesResponse|1,templates,,m,template_entry.TemplateEntry,map:GetTemplatesResponse_TemplatesEntry;2,component_mappings,,m,DisplayLocationTemplateMapping,repeated;3,valid_cached_component_mappings,,m,DisplayLocationTemplateMapping,repeated;4,localized_literals,,s,,map:GetTemplatesResponse_LocalizedLiteralsEntry",
		GetTemplatesResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetTemplatesResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"DisplayLocationTemplateMapping",
		"GetTemplatesRequest",
		"GetTemplatesResponse"
	}
}