-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)

return {
	BUILD_HOME_SCREEN = "BuildHome",
	BUILD_CHAT_SCREEN = "BuildChat",
	getTarget = function(p1)
		return (p1.getParam("target"))
	end,
	getSubagentTaskState = function(p1)
		return (p1.getParam("subagentTaskState"))
	end,
	getSubagentTaskGroupName = function(p1)
		return (p1.getParam("subagentTaskGroupName"))
	end,
	getInitialPrompt = function(p1)
		return (p1.getParam("initialPrompt"))
	end,
	getShouldDismissOnBack = function(p1): boolean
		return p1.getParam("dismissOnBack") == true
	end,
	getUsageEntryContext = function(p1)
		return (p1.getParam("entryContext"))
	end
}