-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local RoduxModule = require(EditProfile.Parent.Rodux)
local ProfileRoduxNetworkingModule = require(EditProfile.Networking.ProfileRoduxNetworking)

return function()
	-- upvalues: RoduxModule (copy), ProfileRoduxNetworkingModule (copy)
	return RoduxModule.combineReducers({
		NetworkStatus = ProfileRoduxNetworkingModule.installReducer()
	})
end