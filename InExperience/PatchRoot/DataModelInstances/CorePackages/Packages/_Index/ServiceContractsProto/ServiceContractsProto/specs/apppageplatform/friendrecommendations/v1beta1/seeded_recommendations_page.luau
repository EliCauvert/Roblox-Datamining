return {
	messages = {
		SeededRecommendationsRequest = "SeededRecommendationsRequest|1,seed_user_id,,l,,",
		SeededRecommendationsResponse = "SeededRecommendationsResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:SeededRecommendationsResponse_TemplatesEntry;4,localized_literals,,s,,map:SeededRecommendationsResponse_LocalizedLiteralsEntry",
		SeededRecommendationsResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		SeededRecommendationsResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"SeededRecommendationsRequest",
		"SeededRecommendationsResponse"
	}
}