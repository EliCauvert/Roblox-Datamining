return {
	messages = {
		CustomPrompt = "CustomPrompt|1,parameters,,s,,map:CustomPrompt_ParametersEntry;2,translations,,s,,map:CustomPrompt_TranslationsEntry",
		CustomPrompt_ParametersEntry = "ParametersEntry|1,key,,s,,;2,value,,s,,",
		CustomPrompt_TranslationsEntry = "TranslationsEntry|1,key,,s,,;2,value,,s,,",
		GetEligiblePromptsRequest = "GetEligiblePromptsRequest|1,entry_points,,s,,repeated;2,deeplink_detected,,b,,;3,prompt_styles,,s,,repeated;4,client_attributes,,s,,map:GetEligiblePromptsRequest_ClientAttributesEntry;5,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		GetEligiblePromptsRequest_ClientAttributesEntry = "ClientAttributesEntry|1,key,,s,,;2,value,,s,,",
		GetEligiblePromptsResponse = "GetEligiblePromptsResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GetEligiblePromptsResponse_TemplatesEntry;4,custom_prompts,,m,CustomPrompt,map:GetEligiblePromptsResponse_CustomPromptsEntry;5,localized_literals,,s,,map:GetEligiblePromptsResponse_LocalizedLiteralsEntry",
		GetEligiblePromptsResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetEligiblePromptsResponse_CustomPromptsEntry = "CustomPromptsEntry|1,key,,s,,;2,value,,m,CustomPrompt,",
		GetEligiblePromptsResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"CustomPrompt",
		"GetEligiblePromptsRequest",
		"GetEligiblePromptsResponse"
	}
}