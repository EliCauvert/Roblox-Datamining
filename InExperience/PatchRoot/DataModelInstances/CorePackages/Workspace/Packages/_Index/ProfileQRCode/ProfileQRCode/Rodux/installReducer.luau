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