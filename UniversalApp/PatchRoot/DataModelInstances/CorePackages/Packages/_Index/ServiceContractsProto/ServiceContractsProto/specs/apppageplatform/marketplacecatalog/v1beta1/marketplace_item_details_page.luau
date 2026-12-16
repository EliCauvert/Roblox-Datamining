return {
	messages = {
		MarketplaceItemDetailsPageRequest = "MarketplaceItemDetailsPageRequest|1,item_id,,s,,;2,item_type,,s,,;3,screen_size,,s,,;4,entry_context,,s,,optional",
		MarketplaceItemDetailsPageResponse = "MarketplaceItemDetailsPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:MarketplaceItemDetailsPageResponse_TemplatesEntry;4,localized_literals,,s,,map:MarketplaceItemDetailsPageResponse_LocalizedLiteralsEntry",
		MarketplaceItemDetailsPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		MarketplaceItemDetailsPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"MarketplaceItemDetailsPageRequest",
		"MarketplaceItemDetailsPageResponse"
	}
}