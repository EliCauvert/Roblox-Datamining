return {
	messages = {
		BadgesSeeAllRequest = "BadgesSeeAllRequest|1,universe_id,,l,,;2,user_id,,l,,;3,page_size,,i,,;4,cursor,,s,,;5,page_entry_format,,e,page_entry_content.PageEntryFormat,;6,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		Pagination = "Pagination|1,page_size,,i,,;2,next_cursor,,s,,;3,prev_cursor,,s,,;4,total,,l,,",
		BadgesGridPageEntry = "BadgesGridPageEntry|1,section_title,,s,,;2,badges,,m,BadgesGridPageEntry_BadgeInputData,repeated;3,collection_id,,s,,;4,collection_position,,s,,;5,universe_id,,s,,",
		BadgesGridPageEntry_BadgeInputData = "BadgeInputData|1,badge_id,,s,,",
		BadgesSeeAllPageEntry = "BadgesSeeAllPageEntry|1,page_entry,,m,page_entry.PageEntry,;2,badges_grid,,m,BadgesGridPageEntry,oneof:kind",
		BadgesSeeAllResponse = "BadgesSeeAllResponse|1,page_entries,,m,BadgesSeeAllPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:BadgesSeeAllResponse_TemplatesEntry;4,pagination,,m,Pagination,",
		BadgesSeeAllResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		BadgesSeeAllV2Response = "BadgesSeeAllV2Response|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:BadgesSeeAllV2Response_TemplatesEntry;4,pagination,,m,Pagination,",
		BadgesSeeAllV2Response_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,"
	},
	enums = {},
	exports = {
		"BadgesSeeAllRequest", "Pagination", "BadgesGridPageEntry",
		"BadgesGridPageEntry_BadgeInputData", "BadgesSeeAllPageEntry",
		"BadgesSeeAllResponse", "BadgesSeeAllV2Response"
	}
}