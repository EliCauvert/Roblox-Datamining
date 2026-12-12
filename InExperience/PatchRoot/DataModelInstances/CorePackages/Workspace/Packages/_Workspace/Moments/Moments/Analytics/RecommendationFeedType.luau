local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Enums.MomentsFeedType)
local RecommendationSource = require(Moments.Parent.MomentsCommon).Analytics.RecommendationSource

return {
	forSurface = function(p1)
		return if p1 == "profile" or p1 == "search" then p1 else nil
	end,
	fromSurfaceSource = function(MyMoments)
		-- upvalues: RecommendationSource (copy)
		return if MyMoments == RecommendationSource.Profile or MyMoments == RecommendationSource.MyMoments then "profile" elseif MyMoments == RecommendationSource.Search then "search" else nil
	end
}