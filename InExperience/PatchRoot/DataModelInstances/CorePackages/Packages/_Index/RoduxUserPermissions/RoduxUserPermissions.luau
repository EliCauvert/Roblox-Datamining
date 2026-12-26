-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local DashModule = require(Parent.Dash)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local NetworkingUserSettingsModule = require(Parent.NetworkingUserSettings)
local NetworkingAccountInformationModule = require(Parent.NetworkingAccountInformation)
local UserPermissionsReducerModule = require(script.Reducers.UserPermissionsReducer)

return {
	config = function(p1)
		-- upvalues: DashModule (copy), NetworkingUserSettingsModule (copy), RoduxNetworkingModule (copy), NetworkingAccountInformationModule (copy), UserPermissionsReducerModule (copy)
		local JoinResult = DashModule.join(p1, {
			networkingUserSettings = NetworkingUserSettingsModule.config({ roduxNetworking = RoduxNetworkingModule.mock() }),
			networkingAccountInformation = NetworkingAccountInformationModule.config({ roduxNetworking = RoduxNetworkingModule.mock() })
		})
		
		return {
			installReducer = function()
				-- upvalues: UserPermissionsReducerModule (upval), JoinResult (ref)
				return UserPermissionsReducerModule(JoinResult)
			end
		}
	end
}