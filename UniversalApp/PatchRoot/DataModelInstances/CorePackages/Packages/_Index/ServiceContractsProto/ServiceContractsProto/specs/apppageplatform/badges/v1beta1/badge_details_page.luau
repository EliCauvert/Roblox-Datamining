return {
	messages = {
		BadgeDetailsPageRequest = "BadgeDetailsPageRequest|1,badge_id,,l,,;2,user_id,,l,,;3,page_entry_format,,e,page_entry_content.PageEntryFormat,;4,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		BadgeDetailsPageResponse = "BadgeDetailsPageResponse|1,page_entries,,m,BadgeDetailsPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:BadgeDetailsPageResponse_TemplatesEntry",
		BadgeDetailsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		BadgeDetailsPageV2Response = "BadgeDetailsPageV2Response|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:BadgeDetailsPageV2Response_TemplatesEntry",
		BadgeDetailsPageV2Response_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		BadgeDetailsPageEntry = "BadgeDetailsPageEntry|1,page_entry,,m,page_entry.PageEntry,;2,badge_details,,m,BadgeDetailsContent,oneof:kind",
		BadgeDetailsContent = "BadgeDetailsContent|1,badge_id,,s,,;2,universe_id,,s,,;3,localized_literals,,m,BadgeDetailsContent_LocalizedLiterals,;4,creator_key,,s,,",
		BadgeDetailsContent_LocalizedLiterals = "LocalizedLiterals|1,info_table,,m,BadgeDetailsContent_LocalizedLiterals_InfoTable,;2,action_module,,m,BadgeDetailsContent_LocalizedLiterals_ActionModule,;3,overflow_menu,,m,BadgeDetailsContent_LocalizedLiterals_OverflowMenu,",
		BadgeDetailsContent_LocalizedLiterals_InfoTable = "InfoTable|1,type_label,,s,,;2,earned_label,,s,,;3,updated_label,,s,,;4,experience_label,,s,,;5,rarity_label,,s,,;6,won_yesterday_label,,s,,;7,won_ever_label,,s,,",
		BadgeDetailsContent_LocalizedLiterals_ActionModule = "ActionModule|1,share,,s,,;2,report,,s,,",
		BadgeDetailsContent_LocalizedLiterals_OverflowMenu = "OverflowMenu|1,report,,s,,;2,remove,,s,,"
	},
	enums = {},
	exports = {
		"BadgeDetailsPageRequest", "BadgeDetailsPageResponse",
		"BadgeDetailsPageV2Response", "BadgeDetailsPageEntry", "BadgeDetailsContent",
		"BadgeDetailsContent_LocalizedLiterals",
		"BadgeDetailsContent_LocalizedLiterals_InfoTable",
		"BadgeDetailsContent_LocalizedLiterals_ActionModule",
		"BadgeDetailsContent_LocalizedLiterals_OverflowMenu"
	}
}