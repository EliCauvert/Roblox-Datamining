-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local RoduxModule = require(ProfileShareLinks.Parent.Rodux)
local ConfiguredRoduxNetworkingModule = require(ProfileShareLinks.Networking.configuredRoduxNetworking)
local ProfileShareLinksReducerModule = require(script.Parent.ProfileShareLinksReducer)

return function()
	-- upvalues: RoduxModule (copy), ProfileShareLinksReducerModule (copy), ConfiguredRoduxNetworkingModule (copy)
	return RoduxModule.combineReducers({
		ProfileShareLinks = ProfileShareLinksReducerModule,
		NetworkingStatus = ConfiguredRoduxNetworkingModule.installReducer()
	})
end