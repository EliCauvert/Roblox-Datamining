-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local RoduxModule = require(EditProfileBackground.Parent.Rodux)
local ProfileRoduxNetworkingModule = require(EditProfileBackground.Networking.ProfileRoduxNetworking)

return function()
	-- upvalues: RoduxModule (copy), ProfileRoduxNetworkingModule (copy)
	return RoduxModule.combineReducers({
		NetworkStatus = ProfileRoduxNetworkingModule.installReducer()
	})
end