-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PlayWithRewardState = script:FindFirstAncestor("PlayWithRewardState")
local SetPlayWithRewardStateModule = require(PlayWithRewardState.SetPlayWithRewardState)
local _ = require(PlayWithRewardState.PlayWithRewardAdData)
local Config = {
	flowId = "",
	universeId = "",
	isAdDataExpected = false,
	adData = nil
}

return function(p1, p2)
	-- upvalues: Config (copy), SetPlayWithRewardStateModule (copy)
	local p3 = p1 or table.clone(Config)
	
	return if p2.type == SetPlayWithRewardStateModule.name then {
		flowId = p2.flowId,
		universeId = p2.universeId,
		isAdDataExpected = p2.isAdDataExpected,
		adData = p2.adData
	} else p3
end