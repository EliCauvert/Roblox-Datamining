-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local DependenciesModule = require(PYMKCarousel.dependencies)
local _ = require(PYMKCarousel.Common.OmniTypes)
local TransformOmniRecommendationsToActionsModule = require(script.Parent.transformOmniRecommendationsToActions)
local RecommendationSessionIdKey = require(PYMKCarousel.Common.Constants).RECOMMENDATION_SESSION_ID_KEY
local ConvertActionsFunction = DependenciesModule.convertActions
local RoduxAnalytics = DependenciesModule.RoduxAnalytics
local InstallReducerResult = RoduxAnalytics.installReducer()

local function v7(p1, _)
	-- upvalues: RoduxAnalytics (copy), RecommendationSessionIdKey (copy)
	local RecommendationRequestId = nil
	
	if p1 and p1.recommendations and #p1.recommendations > 0 and p1.recommendations[1] and p1.recommendations[1].contentMetadata then
		local ContentMetadata = p1.recommendations[1].contentMetadata
		RecommendationRequestId = if ContentMetadata then ContentMetadata.recommendationRequestId else nil
	end
	return RoduxAnalytics.Actions.SessionIdUpdated({
		sessionKey = RecommendationSessionIdKey,
		sessionId = RecommendationRequestId
	})
end

local function _(p1)
	-- upvalues: TransformOmniRecommendationsToActionsModule (copy), v7 (copy)
	return {
		AddOmniRecommendations = function(p2)
			-- upvalues: TransformOmniRecommendationsToActionsModule (upval), p1 (copy), v7 (upval)
			return TransformOmniRecommendationsToActionsModule(p2.recommendations or {}, p1, nil, v7)
		end
	}
end

return function(p1)
	-- upvalues: ConvertActionsFunction (copy), InstallReducerResult (copy), TransformOmniRecommendationsToActionsModule (copy), v7 (copy)
	return ConvertActionsFunction(InstallReducerResult, {
		AddOmniRecommendations = function(p2)
			-- upvalues: TransformOmniRecommendationsToActionsModule (upval), p1 (copy), v7 (upval)
			return TransformOmniRecommendationsToActionsModule(p2.recommendations or {}, p1, nil, v7)
		end
	}, {})
end