local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local FriendRecommendationData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.friend_recommendation_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: FriendRecommendationData (copy)
	return require(FriendRecommendationData)
end))