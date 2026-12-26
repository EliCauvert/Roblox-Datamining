-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local RoduxModule = require(SocialExperienceJoin.Parent.Rodux)
local MyRoduxNetworkingModule = require(SocialExperienceJoin.Networking.myRoduxNetworking)
local GamesModule = require(SocialExperienceJoin.Rodux.Games)

return function()
	-- upvalues: RoduxModule (copy), MyRoduxNetworkingModule (copy), GamesModule (copy)
	return RoduxModule.combineReducers({
		NetworkStatus = MyRoduxNetworkingModule.installReducer(),
		Games = GamesModule.installReducer()
	})
end