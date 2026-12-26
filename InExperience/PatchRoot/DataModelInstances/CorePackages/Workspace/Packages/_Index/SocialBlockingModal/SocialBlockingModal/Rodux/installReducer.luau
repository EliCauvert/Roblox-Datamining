-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SocialBlockingModal = script:FindFirstAncestor("SocialBlockingModal")
local RoduxModule = require(SocialBlockingModal.Parent.Rodux)
local MyRoduxNetworkingModule = require(SocialBlockingModal.Networking.myRoduxNetworking)

return function()
	-- upvalues: RoduxModule (copy), MyRoduxNetworkingModule (copy)
	return RoduxModule.combineReducers({ NetworkStatus = MyRoduxNetworkingModule.installReducer() })
end