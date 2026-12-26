-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FilterStatesModule = require(script:FindFirstAncestor("FriendsLanding").Friends.filterStates)
local Data = {
	all = FilterStatesModule.All,
	online = FilterStatesModule.Online,
	trusted = FilterStatesModule.Trusted
}

return function(Text: string)
	-- upvalues: FilterStatesModule (copy), Data (copy)
	return if Text == nil then FilterStatesModule.All else Data[string.lower(Text)] or FilterStatesModule.All
end