-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Analytics = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames

return function(p1)
	-- upvalues: Analytics (copy), EventNames (copy)
	Analytics.fireAnalyticsEvent(EventNames.FeedEndStateReached, {
		source = p1.source,
		recommendationSource = p1.recommendationSource,
		feedSourceId = p1.feedSourceId,
		itemPosition = tostring(p1.itemPosition)
	})
end