return {
	messages = {
		AgeRecommendationDescriptor = "AgeRecommendationDescriptor|1,name,,s,,;2,display_name,,s,,;3,contains,,b,,",
		AgeRecommendationData = "AgeRecommendationData|1,display_name,,s,,;2,display_name_with_header_short,,s,,;3,igrs_rating,,s,,;4,igrs_rating_display_message,,s,,;5,descriptors,,m,AgeRecommendationDescriptor,repeated;6,minimum_age_display,,s,,optional"
	},
	enums = {},
	exports = { "AgeRecommendationDescriptor", "AgeRecommendationData" }
}