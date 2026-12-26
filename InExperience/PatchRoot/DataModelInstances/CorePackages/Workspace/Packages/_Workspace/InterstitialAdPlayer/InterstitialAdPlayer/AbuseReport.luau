-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.types)

return {
	request = function(p1, SubmitterId, Category, Comment)
		return {
			abuseVector = "ad_v2",
			targetType = "ad_v2",
			category = Category,
			comment = Comment,
			submitterId = SubmitterId,
			targetIdStr = p1.trackingData.encryptedAdTrackingData
		}
	end
}