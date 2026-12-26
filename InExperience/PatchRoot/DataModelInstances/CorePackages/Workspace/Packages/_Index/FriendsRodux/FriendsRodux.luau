-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local LlamaModule = require(Parent.llama)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local NetworkingBlocking = require(Parent.LuaSocialLibrariesDeps).NetworkingBlocking
local UserBlockingNetworkingModule = require(Parent.UserBlockingNetworking)
local FriendsReducerModule = require(script.Reducers.FriendsReducer)
local ActionsModule = require(script.Actions)
local SelectorsModule = require(script.Selectors)
local ModelsModule = require(script.Models)
local EnumsModule = require(script.Enums)

return {
	["jest.config"] = script["jest.config"],
	config = function(p1)
		-- upvalues: LlamaModule (copy), Parent (copy), RoduxNetworkingModule (copy), NetworkingBlocking (copy), UserBlockingNetworkingModule (copy), FriendsReducerModule (copy), ActionsModule (copy), SelectorsModule (copy), ModelsModule (copy), EnumsModule (copy)
		local JoinResult = LlamaModule.Dictionary.join(p1, {
			friendsNetworking = require(Parent.FriendsNetworking).config({ roduxNetworking = RoduxNetworkingModule.mock() }),
			networkingBlocking = NetworkingBlocking.config({ roduxNetworking = RoduxNetworkingModule.mock() }),
			userBlockingNetworking = UserBlockingNetworkingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() })
		})
		
		return {
			installReducer = function()
				-- upvalues: FriendsReducerModule (upval), JoinResult (ref)
				return FriendsReducerModule(JoinResult)
			end,
			Actions = ActionsModule(JoinResult),
			Selectors = SelectorsModule(JoinResult),
			Models = ModelsModule,
			Enums = EnumsModule
		}
	end
}