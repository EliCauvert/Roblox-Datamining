return {
	messages = {
		GetChartsPageRequest = "GetChartsPageRequest|1,feed_page_token,,s,,;2,device,,s,,;3,country,,s,,;4,age_group,,s,,;5,session_id,,s,,;6,entry_pagination_key,,s,,;7,entry_page_token,,s,,;8,max_memory,,s,,;9,page_type,,s,,;10,include_placeholders,,b,,optional;11,hydration_stream_enabled,,b,,optional;12,hydration_stream_mode,,e,hydration_stream_mode.HydrationStreamMode,;13,collection_layout,,m,CollectionLayoutInfo,;14,cached_roblox_component_to_template_id,,s,,map:GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry;15,client_capabilities,,m,client_capabilities.ClientCapabilities,;16,audience,,s,,",
		GetChartsPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		CollectionLayoutInfo = "CollectionLayoutInfo|1,items_per_row,,i,,map:CollectionLayoutInfo_ItemsPerRowEntry;2,rows_above_fold,,i,,",
		CollectionLayoutInfo_ItemsPerRowEntry = "ItemsPerRowEntry|1,key,,s,,;2,value,,i,,",
		GetChartsPageResponse = "GetChartsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GetChartsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:GetChartsPageResponse_LocalizedLiteralsEntry",
		GetChartsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetChartsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,",
		GetChartsSortDetailRequest = "GetChartsSortDetailRequest|1,sort_id,,s,,;2,content_page_token,,s,,;3,device,,s,,;4,country,,s,,;5,session_id,,s,,;6,age_group,,s,,;7,max_memory,,s,,;8,selected_genre,,s,,;9,cached_roblox_component_to_template_id,,s,,map:GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry;10,client_capabilities,,m,client_capabilities.ClientCapabilities,;11,audience,,s,,",
		GetChartsSortDetailRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		GetChartsSortDetailResponse = "GetChartsSortDetailResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:GetChartsSortDetailResponse_TemplatesEntry;4,next_content_page_token,,s,,;5,localized_literals,,s,,map:GetChartsSortDetailResponse_LocalizedLiteralsEntry",
		GetChartsSortDetailResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		GetChartsSortDetailResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"GetChartsPageRequest",
		"CollectionLayoutInfo",
		"GetChartsPageResponse",
		"GetChartsSortDetailRequest",
		"GetChartsSortDetailResponse"
	}
}