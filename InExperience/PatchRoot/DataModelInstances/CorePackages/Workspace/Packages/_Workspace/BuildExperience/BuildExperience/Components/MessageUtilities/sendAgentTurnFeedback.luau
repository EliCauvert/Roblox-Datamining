local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local CreatorAgentChatModule = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildExperienceAgentTurnFeedbackApplicationModule = require(BuildExperience.Flags.FFlagBuildExperienceAgentTurnFeedbackApplication)
local _ = require(script.Parent.FeedbackAction)
local config = {
	eventName = "agentTurnFeedback",
	description = "Fires when a user interacts with an agent turn (thumbs up, thumbs down, copy, or revert).",
	backends = { "Points", "EventIngest" },
	throttlingPercentage = game:DefineFastInt("AgentTurnFeedbackEventThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 7, 30 }
}
local Debug = CreatorAgentChatModule.debug

return function(Action, p1, p2)
	-- upvalues: FFlagBuildExperienceAgentTurnFeedbackApplicationModule (copy), Debug (copy), TelemetryService (copy), config (copy)
	local CustomFields = {
		action = Action,
		application = if FFlagBuildExperienceAgentTurnFeedbackApplicationModule then "build" else nil,
		universeid = p1.universeId,
		placeid = p1.placeId,
		sessionid = p1.sessionId,
		sequenceId = p1.sequenceId,
		turnId = p1.turnId
	}
	Debug.log("info", "agent_turn_feedback sending event", { customFields = CustomFields });
	(if p2 == nil then TelemetryService else p2):LogEvent(config, { customFields = CustomFields })
end