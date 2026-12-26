-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local RoduxModule = require(ProfileQRCode.Parent.Rodux)
local ConfiguredRoduxNetworkingModule = require(ProfileQRCode.Networking.configuredRoduxNetworking)
local ShareUrlReducerModule = require(script.Parent.ShareUrlReducer)

return function()
	-- upvalues: RoduxModule (copy), ConfiguredRoduxNetworkingModule (copy), ShareUrlReducerModule (copy)
	return RoduxModule.combineReducers({
		NetworkStatus = ConfiguredRoduxNetworkingModule.installReducer(),
		ShareUrl = ShareUrlReducerModule
	})
end