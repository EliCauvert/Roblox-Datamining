-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("SocialCards").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local GetPlatformTargetFunction = require(Parent.Analytics).getPlatformTarget
local TelemetryService = game:GetService("TelemetryService")
local Data = {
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
	CLICK_CONFIG = Data,
	getClickArgs = getClickArgs,
	logJoinClick = function(p1)
		-- upvalues: TelemetryService (copy), Data (copy), getClickArgs (copy)
		TelemetryService:LogEvent(Data, (getClickArgs(p1)))
	end
}