-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local FStringMomentsPostInsightsIxpLayerModule = require(Moments.Flags.FStringMomentsPostInsightsIxpLayer)
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource

return function(p1, Profile)
	-- upvalues: RecommendationSource (copy), Players (copy), MomentsCommonModule (copy), FStringMomentsPostInsightsIxpLayerModule (copy)
	if Profile ~= RecommendationSource.Profile then return end
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer ~= nil and p1.creatorId == LocalPlayer.UserId then
		MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsPostInsightsIxpLayerModule)
	end
end