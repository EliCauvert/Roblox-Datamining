-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local Players = game:GetService("Players")
local MomentsCommonModule = require(Parent.MomentsCommon)

return function(p1)
	-- upvalues: MomentsCommonModule (copy), Players (copy)
	MomentsCommonModule.Analytics.fireAnalyticsEvent(p1, {
		identifier = "moments_post_insights",
		userId = tostring(if Players.LocalPlayer then Players.LocalPlayer.UserId else 0),
		timestamp = tostring(os.time())
	})
end