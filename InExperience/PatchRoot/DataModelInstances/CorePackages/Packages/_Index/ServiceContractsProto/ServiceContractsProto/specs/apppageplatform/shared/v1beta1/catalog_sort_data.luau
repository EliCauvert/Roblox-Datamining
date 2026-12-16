return {
	messages = {
		CatalogSortContentData = "CatalogSortContentData|1,id,,s,,;2,type,,s,,;3,encrypted_ad_tracking_data,,s,,optional",
		CatalogSortCardItemFooter = "CatalogSortCardItemFooter|1,content_type,,s,,",
		CatalogSortCardStyle = "CatalogSortCardStyle|1,thumbnail_aspect_ratio,,s,,;2,background_layers,,m,background_layer.BackgroundLayer,repeated",
		CatalogSortData = "CatalogSortData|1,id,,s,,;2,type,,s,,;3,hydration_priority,,i,,;4,hydration_count,,i,,;5,content,,m,CatalogSortContentData,repeated;6,preview_columns,,l,,;7,title,,s,,;8,description,,s,,;9,card_style,,m,CatalogSortCardStyle,;10,card_footers,,m,CatalogSortCardItemFooter,repeated;11,tag_id,,s,,;12,preview_columns_by_screen_size,,i,,map:CatalogSortData_PreviewColumnsByScreenSizeEntry",
		CatalogSortData_PreviewColumnsByScreenSizeEntry = "PreviewColumnsByScreenSizeEntry|1,key,,s,,;2,value,,i,,"
	},
	enums = {},
	exports = {
		"CatalogSortContentData",
		"CatalogSortCardItemFooter",
		"CatalogSortCardStyle",
		"CatalogSortData"
	}
}