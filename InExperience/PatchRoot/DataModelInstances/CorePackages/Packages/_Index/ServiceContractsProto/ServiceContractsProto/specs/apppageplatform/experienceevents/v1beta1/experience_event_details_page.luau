return {
	messages = {
		ExperienceEventDetailsPageRequest = "ExperienceEventDetailsPageRequest|1,event_id,,l,,;2,user_id,,l,,",
		ExperienceEventDetailsPageResponse = "ExperienceEventDetailsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:ExperienceEventDetailsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:ExperienceEventDetailsPageResponse_LocalizedLiteralsEntry",
		ExperienceEventDetailsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		ExperienceEventDetailsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"ExperienceEventDetailsPageRequest",
		"ExperienceEventDetailsPageResponse"
	}
}