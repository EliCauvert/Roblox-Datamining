return {
	messages = {
		GameItemDetailsPageRequest = "GameItemDetailsPageRequest|1,item_id,,s,,;2,item_type,,e,GameItemType,;3,universe_id,,l,,;4,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		GameItemDetailsPageResponse = "GameItemDetailsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GameItemDetailsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GameItemDetailsPageResponse_LocalizedLiteralsEntry",
		GameItemDetailsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GameItemDetailsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {
		GameItemType = "GAME_ITEM_TYPE_INVALID=0,GAME_ITEM_TYPE_GAME_PASS=1,GAME_ITEM_TYPE_DEVELOPER_PRODUCT=2,GAME_ITEM_TYPE_SUBSCRIPTION=3"
	},
	exports = {
		"GameItemDetailsPageRequest",
		"GameItemDetailsPageResponse",
		"GameItemType"
	}
}