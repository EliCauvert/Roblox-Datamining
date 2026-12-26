-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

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