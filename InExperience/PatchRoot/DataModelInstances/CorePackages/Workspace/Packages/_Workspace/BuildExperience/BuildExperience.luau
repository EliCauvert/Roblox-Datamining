-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return {
	AssistantBuild = require(script.Components.ChatSheet.AssistantBuild),
	BuildPage = require(script.BuildPage),
	BuildPillMenu = require(script.Components.BuildPillMenu.BuildPillMenu),
	BuildPillMenuPortalHost = require(script.Components.BuildPillMenu.BuildPillMenuPortalHost),
	BuildEventReceiver = require(script.BuildEventReceiver),
	GetBuildPillMenuPortalStore = require(script.Stores.GetBuildPillMenuPortalStore),
	GetAssistantBuildStore = require(script.Stores.GetAssistantBuildStore),
	GetAdsCampaignDeepLinkStore = require(script.Stores.GetAdsCampaignDeepLinkStore),
	requestAdsCampaign = require(script.utils.requestAdsCampaign),
	GetCreatorAgentResumeStore = require(script.Stores.GetCreatorAgentResumeStore),
	GetPlayButtonStore = require(script.Stores.GetPlayButtonStore),
	mountChatSheet = require(script.mountChatSheet),
	mountCreatorAgentResumeToastReceiver = require(script.mountCreatorAgentResumeToastReceiver),
	sendBuildExperienceEvent = require(script.Telemetry.sendBuildExperienceEvent),
	UnpublishedPlaytestModeTooltip = require(script.Components.UnpublishedPlaytestModeTooltip.UnpublishedPlaytestModeTooltip),
	["jest.config"] = script["jest.config"]
}