-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Parent.MomentsCommon)
local MomentsTTSCoachmarkImpressionCacheModule = require(MomentsCreation.Storage.MomentsTTSCoachmarkImpressionCache)

return function(p1, p2)
	-- upvalues: MomentsTTSCoachmarkImpressionCacheModule (copy)
	return if p1 and p2 then {
		kind = "voice",
		titleKey = "Feature.Moments.Label.VoiceCoachmarkTitle",
		textKey = "Feature.Moments.Label.VoiceCoachmarkBody",
		impressionCache = MomentsTTSCoachmarkImpressionCacheModule
	} else nil
end