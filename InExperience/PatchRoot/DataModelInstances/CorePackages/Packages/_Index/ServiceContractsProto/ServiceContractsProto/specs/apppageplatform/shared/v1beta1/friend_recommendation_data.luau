return {
	messages = {
		FriendRecommendationData = "FriendRecommendationData|1,recommendation_type,,e,FriendRecommendationData_RecommendationType,;2,context_type,,s,,optional;3,mutual_friends_count,,i,,optional;4,contact_name,,s,,optional;5,avatar_thumbnail_url,,s,,optional;6,headshot_thumbnail_url,,s,,optional"
	},
	enums = {
		FriendRecommendationData_RecommendationType = "RECOMMENDATION_TYPE_INVALID=0,RECOMMENDATION_TYPE_USER=1,RECOMMENDATION_TYPE_CONTACT=2"
	},
	exports = {
		"FriendRecommendationData",
		"FriendRecommendationData_RecommendationType"
	}
}