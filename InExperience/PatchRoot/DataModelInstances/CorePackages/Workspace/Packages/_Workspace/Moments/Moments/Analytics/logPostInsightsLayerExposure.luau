local Parent = script:FindFirstAncestor("Moments").Parent
local Players = game:GetService("Players")
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local FStringMomentsPostInsightsIxpLayer = require(Parent.SharedFlags).FStringMomentsPostInsightsIxpLayer
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource

return function(p1, Profile)
	-- upvalues: RecommendationSource (copy), Players (copy), MomentsCommonModule (copy), FStringMomentsPostInsightsIxpLayer (copy)
	if Profile ~= RecommendationSource.Profile then return end
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer ~= nil and p1.creatorId == LocalPlayer.UserId then
		MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsPostInsightsIxpLayer)
		
		return
	end
end