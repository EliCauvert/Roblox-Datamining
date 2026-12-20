return {
	messages = {
		MarketplaceOfferModalPageRequest = "MarketplaceOfferModalPageRequest|1,offer_id,,s,,",
		MarketplaceOfferModalPageResponse = "MarketplaceOfferModalPageResponse|1,page_entries,,m,page_entry_content.UniversalPageEntry,repeated;2,hydration_data,,m,hydration_content.HydrationContent,;3,templates,,m,template_entry.TemplateEntry,map:MarketplaceOfferModalPageResponse_TemplatesEntry;4,localized_literals,,s,,map:MarketplaceOfferModalPageResponse_LocalizedLiteralsEntry",
		MarketplaceOfferModalPageResponse_TemplatesEntry = "TemplatesEntry|1,key,,s,,;2,value,,m,template_entry.TemplateEntry,",
		MarketplaceOfferModalPageResponse_LocalizedLiteralsEntry = "LocalizedLiteralsEntry|1,key,,s,,;2,value,,s,,"
	},
	enums = {},
	exports = {
		"MarketplaceOfferModalPageRequest",
		"MarketplaceOfferModalPageResponse"
	}
}