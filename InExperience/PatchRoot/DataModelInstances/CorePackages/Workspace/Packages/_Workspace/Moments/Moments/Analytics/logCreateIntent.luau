-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Analytics = require(script:FindFirstAncestor("Moments").Parent.MomentsCommon).Analytics
local FunnelEventNames = Analytics.FunnelEventNames

return function(Source)
	-- upvalues: Analytics (copy), FunnelEventNames (copy)
	local StartSessionResult = Analytics.SessionManager.startSession(FunnelEventNames.FunnelTypes.CreationFlow)
	Analytics.fireFunnelAnalyticsEvent(FunnelEventNames.FunnelTypes.CreationFlow, FunnelEventNames.CreationFlowSteps.CreateIntent, StartSessionResult, { source = Source })
	Analytics.fireAnalyticsEvent(Analytics.EventNames.MomentCreationStarted, { source = Source, creationSessionId = StartSessionResult })
	Analytics.reportMomentsCreationStep("create_intent")
end