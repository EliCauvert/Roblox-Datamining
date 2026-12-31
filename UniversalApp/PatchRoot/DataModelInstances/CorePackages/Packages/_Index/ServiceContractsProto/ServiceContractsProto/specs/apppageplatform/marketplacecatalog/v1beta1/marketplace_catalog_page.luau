return {
	messages = {
		MarketplaceCatalogPageRequest = "MarketplaceCatalogPageRequest|1,request_id,,s,,;2,context,,s,,;3,screen_size,,s,,;4,pagination,,m,RequestPagination,;5,config_key,,s,,;6,surface_key,,s,,",
		RequestPagination = "RequestPagination|1,cursor,,s,,optional;2,page_size,,i,,optional;3,direction,,e,PaginationDirection,optional",
		MarketplaceCatalogPageResponse = "MarketplaceCatalogPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:MarketplaceCatalogPageResponse_TemplatesEntry;4,localized_literals,,s,,map:MarketplaceCatalogPageResponse_LocalizedLiteralsEntry;5,pagination,,m,Pagination,",
		MarketplaceCatalogPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		MarketplaceCatalogPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,",
		Pagination = "Pagination|1,next_cursor,,s,,optional"
	},
	enums = {
		PaginationDirection = "PAGINATION_DIRECTION_INVALID=0,PAGINATION_DIRECTION_FORWARD=1,PAGINATION_DIRECTION_BACKWARD=2"
	},
	exports = {
		"MarketplaceCatalogPageRequest",
		"RequestPagination",
		"MarketplaceCatalogPageResponse",
		"Pagination",
		"PaginationDirection"
	}
}