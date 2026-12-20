local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local _ = require(script.Parent.custom_options)
local AgeRecommendationData = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.age_recommendation_data

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), {}, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: AgeRecommendationData (copy)
	return require(AgeRecommendationData)
end))