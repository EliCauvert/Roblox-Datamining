-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PlayWithRewardState = script:FindFirstAncestor("PlayWithRewardState")
local MakeActionCreatorFunction = require(PlayWithRewardState.Parent.Rodux).makeActionCreator
local _ = require(PlayWithRewardState.PlayWithRewardAdData)

return MakeActionCreatorFunction(script.Name, function(FlowId, UniverseId, IsAdDataExpected, AdData)
	return {
		flowId = FlowId,
		universeId = UniverseId,
		isAdDataExpected = IsAdDataExpected,
		adData = AdData
	}
end)