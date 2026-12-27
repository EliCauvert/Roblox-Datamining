local Parent = script:FindFirstAncestor("FriendsChat").Parent

return game:DefineFastFlag("FriendsChatSuggestedUsersCtaAnalytics", false) and require(Parent.SharedFlags).FFlagUserRowCtaAnalytics