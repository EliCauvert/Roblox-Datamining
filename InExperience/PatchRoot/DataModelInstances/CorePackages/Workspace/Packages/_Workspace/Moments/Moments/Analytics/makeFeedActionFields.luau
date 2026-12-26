-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MomentsCommonModule = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon)

return function(MomentId, FeedItemId, p1, Action)
	-- upvalues: MomentsCommonModule (copy)
	if FeedItemId == nil or FeedItemId == "" then
		MomentsCommonModule.Analytics.reportMomentSkip("feed_action", if FeedItemId == nil then "nil" else "empty", { action = Action })
		
		return nil
	else
		return {
			momentId = MomentId,
			feedItemId = FeedItemId,
			feedSessionId = p1 or ""
		}
	end
end