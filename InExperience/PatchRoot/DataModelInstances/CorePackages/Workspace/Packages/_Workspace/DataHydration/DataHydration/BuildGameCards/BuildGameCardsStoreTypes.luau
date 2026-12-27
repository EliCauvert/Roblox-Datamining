local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local _ = require(Parent.Signals)
local _ = require(DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards)

return {
	BuildGameCardsStatus = {
		Idle = "Idle",
		Loading = "Loading",
		Succeeded = "Succeeded",
		Failed = "Failed"
	}
}