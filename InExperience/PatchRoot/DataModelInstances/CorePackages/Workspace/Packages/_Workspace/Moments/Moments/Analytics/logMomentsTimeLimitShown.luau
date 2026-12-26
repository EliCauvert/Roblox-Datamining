-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Analytics = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames

return function(A: number)
	-- upvalues: Analytics (copy), EventNames (copy)
	local MomentsOff: string = if A == 0 then "moments_off" else "time_up"
	Analytics.fireAnalyticsEvent(EventNames.MomentsTimeLimitShown, {
		limitState = MomentsOff,
		limitMinutes = tostring((math.floor(A / 60)))
	})
	Analytics.reportMomentsTimeLimitShown(MomentsOff)
end