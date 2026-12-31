return {
	messages = {
		SettingsPageRequest = "SettingsPageRequest|1,session_id,,s,,;2,cached_roblox_component_to_template_id,,s,,map:SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry;3,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		SettingsPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		SettingsPageResponse = "SettingsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:SettingsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:SettingsPageResponse_LocalizedLiteralsEntry",
		SettingsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		SettingsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,",
		FormAction = "FormAction|1,name,,s,,;2,parameters,,m,struct.Struct,",
		SaveSettingsFormRequest = "SaveSettingsFormRequest|1,diff,,m,struct.Struct,oneof:operation;2,action,,m,FormAction,oneof:operation",
		FormWriteError = "FormWriteError|1,name,,s,,;2,status,,i,,;3,message,,s,,",
		SaveSettingsFormResponse = "SaveSettingsFormResponse|1,refreshed_data,,m,config_driven_form_data.ConfigDrivenFormInputData,;2,committed_groups,,s,,repeated;3,write_errors,,m,FormWriteError,repeated"
	},
	enums = {},
	exports = {
		"SettingsPageRequest", "SettingsPageResponse", "FormAction",
		"SaveSettingsFormRequest", "FormWriteError", "SaveSettingsFormResponse"
	}
}