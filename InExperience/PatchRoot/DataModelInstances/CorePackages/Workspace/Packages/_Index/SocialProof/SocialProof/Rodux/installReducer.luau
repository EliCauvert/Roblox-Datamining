-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SocialProof = script:FindFirstAncestor("SocialProof")
local RoduxModule = require(SocialProof.Parent.Rodux)
local MyRoduxNetworkingModule = require(SocialProof.Networking.myRoduxNetworking)
local ConnectionsByEntityIdModule = require(SocialProof.Rodux.ConnectionsByEntityId)

return function()
	-- upvalues: RoduxModule (copy), MyRoduxNetworkingModule (copy), ConnectionsByEntityIdModule (copy)
	return RoduxModule.combineReducers({
		NetworkStatus = MyRoduxNetworkingModule.installReducer(),
		ConnectionsByEntityId = ConnectionsByEntityIdModule
	})
end