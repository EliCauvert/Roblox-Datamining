local FriendRecommendations = script:FindFirstAncestor("FriendRecommendations")
local Parent = FriendRecommendations.Parent
local FriendRecommendationsModule = require(FriendRecommendations.StoreExtensions.FriendRecommendations)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

return require(Parent.Host.hostScoped)("FriendRecommendations.FriendRecommendations", function(p1)
	-- upvalues: FriendRecommendationsModule (copy), CreateEntityStoreModule (copy)
	local NewFriendRecommendations = FriendRecommendationsModule.create(p1)
	local EntityStoreModule = CreateEntityStoreModule(p1, { name = "FriendRecommendations.FriendRecommendations" })
	local Copy = table.clone(EntityStoreModule)
	local ApiResult = NewFriendRecommendations.api(EntityStoreModule)
	Copy.getFriendRecommendation = ApiResult.getFriendRecommendation
	Copy.replaceFriendRecommendations = ApiResult.replaceFriendRecommendations
	
	return Copy
end)