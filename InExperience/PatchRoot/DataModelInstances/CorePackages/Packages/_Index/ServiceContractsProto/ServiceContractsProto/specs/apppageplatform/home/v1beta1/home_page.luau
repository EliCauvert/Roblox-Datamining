return {
	messages = {
		HomePageRequest = "HomePageRequest|1,session_id,,s,,;2,topic_ids,,s,,repeated;3,contextual_features,,s,,map:HomePageRequest_ContextualFeaturesEntry;4,cached_roblox_component_to_template_id,,s,,map:HomePageRequest_CachedRobloxComponentToTemplateIdEntry;5,client_capabilities,,m,client_capabilities.ClientCapabilities,;6,collection_layout,,m,HomeCollectionLayoutInfo,",
		HomePageRequest_ContextualFeaturesEntry = "ContextualFeaturesEntry|1,key,,s,,;2,value,,s,,",
		HomePageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		HomeCollectionLayoutInfo = "HomeCollectionLayoutInfo|1,items_per_row,,i,,map:HomeCollectionLayoutInfo_ItemsPerRowEntry;2,rows_above_fold,,i,,",
		HomeCollectionLayoutInfo_ItemsPerRowEntry = "ItemsPerRowEntry|1,key,,s,,;2,value,,i,,",
		HomePageResponse = "HomePageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:HomePageResponse_TemplatesEntry;4,localized_literals,,s,,map:HomePageResponse_LocalizedLiteralsEntry;5,request_id,,s,,",
		HomePageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		HomePageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"HomePageRequest",
		"HomeCollectionLayoutInfo",
		"HomePageResponse"
	}
}