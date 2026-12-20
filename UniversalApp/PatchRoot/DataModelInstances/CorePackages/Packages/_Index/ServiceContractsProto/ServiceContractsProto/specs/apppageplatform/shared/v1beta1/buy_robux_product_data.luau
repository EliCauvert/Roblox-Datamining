return {
	messages = {
		BuyRobuxOneTimeProductData = "BuyRobuxOneTimeProductData|1,product_id,,s,,;2,provider_product_id,,s,,;3,robux_amount,,l,,;4,non_promotional_platform_robux_amount,,l,,optional;5,display_price,,s,,;6,display_name,,s,,;7,inline_badge,,m,BuyRobuxInlineBadgeData,;8,is_call_to_action,,b,,;9,bonus_robux,,m,BuyRobuxBonusRobuxData,",
		BuyRobuxIconData = "BuyRobuxIconData|1,name,,s,,;2,variant,,s,,",
		BuyRobuxInlineBadgeData = "BuyRobuxInlineBadgeData|1,icon,,m,BuyRobuxIconData,;2,text,,s,,",
		BuyRobuxBonusRobuxData = "BuyRobuxBonusRobuxData|1,amount,,l,,;2,icon,,m,BuyRobuxIconData,;3,text,,s,,",
		BuyRobuxSubscriptionProductData = "BuyRobuxSubscriptionProductData|1,product_id,,s,,;4,is_free_trial,,b,,;5,display_price,,s,,;6,benefits,,m,BuyRobuxSubscriptionBenefitData,repeated;7,robux_amount,,l,,;8,strikethrough_display_price,,s,,optional;9,is_redirect,,b,,;11,button_text,,s,,;12,title,,s,,;13,billing_period_selection,,m,BuyRobuxSubscriptionBillingPeriodSelectionData,",
		BuyRobuxSubscriptionBillingPeriodSelectionData = "BuyRobuxSubscriptionBillingPeriodSelectionData|1,title,,s,,;2,description,,s,,;3,best_value_text,,s,,;4,options,,m,BuyRobuxSubscriptionBillingPeriodOptionData,repeated;5,terms_url_path,,s,,",
		BuyRobuxSubscriptionBillingPeriodOptionData = "BuyRobuxSubscriptionBillingPeriodOptionData|1,product_id,,s,,;2,months,,i,,;3,title,,s,,;4,description,,s,,optional;5,display_price,,s,,;6,strikethrough_display_price,,s,,optional;7,is_best_value,,b,,;8,is_free_trial,,b,,;9,button_text,,s,,;10,legal_text,,s,,",
		BuyRobuxSubscriptionBenefitData = "BuyRobuxSubscriptionBenefitData|1,icon,,m,BuyRobuxIconData,;2,text,,s,,"
	},
	enums = {},
	exports = {
		"BuyRobuxOneTimeProductData", "BuyRobuxIconData", "BuyRobuxInlineBadgeData",
		"BuyRobuxBonusRobuxData", "BuyRobuxSubscriptionProductData",
		"BuyRobuxSubscriptionBillingPeriodSelectionData",
		"BuyRobuxSubscriptionBillingPeriodOptionData",
		"BuyRobuxSubscriptionBenefitData"
	}
}