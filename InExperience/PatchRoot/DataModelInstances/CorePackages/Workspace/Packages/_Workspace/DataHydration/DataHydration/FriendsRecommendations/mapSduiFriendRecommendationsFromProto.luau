-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script.Parent.SduiFriendRecommendationTypes)
local SduiRecommendationTypeModule = require(script.Parent.SduiRecommendationType)

local function mapRecommendationTypeFromProto(RecommendationType) --[[ Line: 6 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SduiRecommendationTypeModule (copy)
	return if RecommendationType == "RECOMMENDATION_TYPE_USER" or RecommendationType == SduiRecommendationTypeModule.User then SduiRecommendationTypeModule.User elseif RecommendationType == "RECOMMENDATION_TYPE_CONTACT" or RecommendationType == SduiRecommendationTypeModule.Contact then SduiRecommendationTypeModule.Contact else SduiRecommendationTypeModule.Invalid
end

return function(List)
	-- upvalues: SduiRecommendationTypeModule (copy), mapRecommendationTypeFromProto (copy)
	local T = {}
	
	for i, Value in List do
		local Copy = table.clone(Value)
		local RecommendationType = Copy.recommendationType
		Copy.recommendationType = mapRecommendationTypeFromProto(RecommendationType)
		T[i] = Copy
	end
	return T
end