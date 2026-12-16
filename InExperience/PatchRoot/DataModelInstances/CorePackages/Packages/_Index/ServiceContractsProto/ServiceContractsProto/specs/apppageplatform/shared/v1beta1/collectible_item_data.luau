return {
	messages = {
		CollectibleItemCreator = "CollectibleItemCreator|1,id,,s,,optional;2,name,,s,,optional;3,type,,s,,optional;4,target_id,,s,,optional;5,has_verified_badge,,b,,optional",
		CollectibleItemExperience = "CollectibleItemExperience|1,id,,s,,;2,name,,s,,optional;3,detail_page_link,,s,,optional",
		CollectibleItemData = "CollectibleItemData|1,id,,s,,;2,collectible_product_id,,s,,optional;3,name,,s,,optional;4,description,,s,,optional;5,creator,,m,CollectibleItemCreator,;6,price,,l,,optional;7,lowest_price,,l,,optional;8,units_available_for_consumption,,l,,optional;9,offsale_deadline,,s,,optional;10,asset_stock,,l,,optional;11,has_resellers,,b,,optional;12,universe_ids,,s,,repeated;13,sale_location_type,,s,,optional;14,quantity_limit_per_user,,i,,optional;15,resale_restriction,,i,,optional;16,lowest_available_resale_product_id,,s,,optional;17,lowest_available_resale_item_instance_id,,s,,optional;18,experiences,,m,CollectibleItemExperience,repeated"
	},
	enums = {},
	exports = {
		"CollectibleItemCreator",
		"CollectibleItemExperience",
		"CollectibleItemData"
	}
}