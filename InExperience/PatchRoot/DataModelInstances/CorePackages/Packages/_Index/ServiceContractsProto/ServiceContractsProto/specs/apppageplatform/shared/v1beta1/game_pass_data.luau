return {
	messages = {
		PriceDiscountDetail = "PriceDiscountDetail|1,type,,s,,;2,amount_in_robux,,l,,;3,percent,,l,,",
		GamePassData = "GamePassData|1,id,,s,,;2,display_name,,s,,;3,price,,l,,;4,product_id,,l,,;5,is_owned,,b,,;6,display_icon_image_asset_id,,l,,;7,display_description,,s,,;8,price_discount_details,,m,PriceDiscountDetail,repeated;9,user_base_price_in_robux,,l,,;10,is_discounted,,b,,;11,can_configure,,b,,;12,created_time,,m,timestamp.Timestamp,;13,updated_time,,m,timestamp.Timestamp,;14,total_up_votes,,l,,optional;15,total_down_votes,,l,,optional;16,user_vote,,b,,optional;17,is_purchasable,,b,,optional"
	},
	enums = {},
	exports = { "PriceDiscountDetail", "GamePassData" }
}