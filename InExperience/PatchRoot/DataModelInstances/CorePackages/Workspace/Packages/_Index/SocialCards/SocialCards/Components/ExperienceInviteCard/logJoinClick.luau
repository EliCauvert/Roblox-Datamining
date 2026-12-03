local Parent = script:FindFirstAncestor("SocialCards").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local GetPlatformTargetFunction = require(Parent.Analytics).getPlatformTarget
local TelemetryService = game:GetService("TelemetryService")
local config = {
	eventName = "clickBtnFromInviteCardInChat",
	throttlingPercentage = 10000,
	description = "Join pressed on a chat experience invite card (ctx touch)",
	links = "https://roblox.atlassian.net/browse/ROACTCHAT-3040",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	lastUpdated = { 2026, 11, 20 }
}

local function getClickArgs(p1)
	-- upvalues: GetPlatformTargetFunction (copy)
	return {
		eventContext = "touch",
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = { conversationId = p1.conversationId, placeId = p1.placeId },
		legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
	}
end

return {
	CLICK_CONFIG = config,
	getClickArgs = getClickArgs,
	logJoinClick = function(p1)
		-- upvalues: TelemetryService (copy), config (copy), getClickArgs (copy)
		TelemetryService:LogEvent(config, (getClickArgs(p1)))
	end
}