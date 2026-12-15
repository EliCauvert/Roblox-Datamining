return {
	messages = {
		CampaignPageRequest = "CampaignPageRequest|1,request_id,,s,,;2,screen_size,,s,,",
		CampaignPageResponse = "CampaignPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:CampaignPageResponse_TemplatesEntry;4,localized_literals,,s,,map:CampaignPageResponse_LocalizedLiteralsEntry",
		CampaignPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		CampaignPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = { "CampaignPageRequest", "CampaignPageResponse" }
}