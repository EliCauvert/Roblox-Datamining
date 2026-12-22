local config = {
	Friends_AddFriends_PeopleYouMayKnow = "Friends_AddFriends_PeopleYouMayKnow",
	Home_PeopleYouMayKnow = "Home_PeopleYouMayKnow",
	Friends_AddFriends_Search = "Friends_AddFriends_Search",
	Search_Omnisearch_People = "Search_Omnisearch_People",
	settingsPolicy = "showInContextPersonalizedRecommendationsSettings"
}
config.surfacePolicies = table.freeze({
	[config.Friends_AddFriends_PeopleYouMayKnow] = "showInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow",
	[config.Home_PeopleYouMayKnow] = "showInContextPersonalizedRecommendationsHomePeopleYouMayKnow",
	[config.Friends_AddFriends_Search] = "showInContextPersonalizedRecommendationsFriendsAddFriendsSearch",
	[config.Search_Omnisearch_People] = "showInContextPersonalizedRecommendationsSearchOmnisearchPeople"
})

return table.freeze(config)