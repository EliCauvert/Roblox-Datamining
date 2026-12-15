return {
	messages = {
		BuyRobuxBonusItemData = "BuyRobuxBonusItemData|1,bonus_id,,s,,;2,product_identifier,,s,,;3,game_pass,,m,BuyRobuxGamePassBonusData,oneof:details;4,collectible_item,,m,BuyRobuxCollectibleItemBonusData,oneof:details",
		BuyRobuxGamePassBonusData = "BuyRobuxGamePassBonusData|1,root_place_id,,s,,;2,game_pass_display_name,,s,,;3,experience_display_name,,s,,",
		BuyRobuxCollectibleItemBonusData = "BuyRobuxCollectibleItemBonusData|1,display_name,,s,,;2,image_2d_url,,s,,;3,background_image_2d_url,,s,,optional;4,creator_display_name,,s,,optional;5,creator_is_verified,,b,,"
	},
	enums = {},
	exports = {
		"BuyRobuxBonusItemData",
		"BuyRobuxGamePassBonusData",
		"BuyRobuxCollectibleItemBonusData"
	}
}