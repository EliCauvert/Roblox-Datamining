local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then require(Parent.BuildUI).ChatUI.ChatCardEmphasis.ChatCardPriority else {
	PlaytestCompleted = 1,
	AdUpsell = 2,
	PushNotificationsUpsell = 3,
	AgentProposal = 4,
	BuyMoreRobux = 5
}