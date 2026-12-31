return {
	messages = {
		LibraryPageRequest = "LibraryPageRequest|1,view,,e,View,;2,cursor,,s,,;3,page_size,,i,,;4,config_key,,s,,;5,surface_key,,s,,;6,cached_roblox_component_to_template_id,,s,,map:LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry;7,client_capabilities,,m,client_capabilities.ClientCapabilities,;8,subcategory,,s,,optional;9,owner_user_id,,l,,optional;10,include_navigation,,b,,optional",
		LibraryPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		CollectionPageRequest = "CollectionPageRequest|1,collection_id,,s,,;2,view,,e,View,;3,cursor,,s,,;4,page_size,,i,,;5,config_key,,s,,;6,surface_key,,s,,;7,cached_roblox_component_to_template_id,,s,,map:CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry;8,client_capabilities,,m,client_capabilities.ClientCapabilities,",
		CollectionPageRequest_CachedRobloxComponentToTemplateIdEntry = "CachedRobloxComponentToTemplateIdEntry|1,key,,s,,;2,value,,s,,",
		PageResponse = "PageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:PageResponse_TemplatesEntry;4,localized_literals,,s,,map:PageResponse_LocalizedLiteralsEntry",
		PageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		PageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {
		View = "VIEW_INVALID=0,VIEW_ALL=1,VIEW_COLLECTIONS=2,VIEW_GAMES=3,VIEW_AVATARS=4,VIEW_AVATAR_ITEMS=5,VIEW_SONGS=6"
	},
	exports = {
		"LibraryPageRequest",
		"CollectionPageRequest",
		"PageResponse",
		"View"
	}
}