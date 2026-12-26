-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReducersModule = require(script.Reducers)
local ActionsModule = require(script.Actions)
local ModelsModule = require(script.Models)
local Parent = script.Parent
local CryoModule = require(Parent.Cryo)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local FriendsNetworkingModule = require(Parent.FriendsNetworking)
local UsersNetworkingModule = require(Parent.UsersNetworking)
local RoduxUsersTypesModule = require(script.roduxUsersTypes)

return {
	config = function(p1)
		-- upvalues: CryoModule (copy), UsersNetworkingModule (copy), RoduxNetworkingModule (copy), FriendsNetworkingModule (copy), ReducersModule (copy), ActionsModule (copy), ModelsModule (copy), RoduxUsersTypesModule (copy)
		local JoinResult = CryoModule.Dictionary.join(p1, {
			usersNetworking = UsersNetworkingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() }),
			friendsNetworking = FriendsNetworkingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() })
		})
		
		return {
			installReducer = function()
				-- upvalues: ReducersModule (upval), JoinResult (ref)
				return ReducersModule(JoinResult)
			end,
			Actions = ActionsModule,
			Models = ModelsModule,
			roduxUsersTypes = RoduxUsersTypesModule
		}
	end
}