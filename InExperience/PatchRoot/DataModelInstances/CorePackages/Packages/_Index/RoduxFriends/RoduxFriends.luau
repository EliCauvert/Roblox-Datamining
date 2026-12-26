-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent
local LlamaModule = require(Parent.llama)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local FriendsNetworkingModule = require(Parent.FriendsNetworking)
local NetworkingBlockingModule = require(Parent.NetworkingBlocking)
local FriendsReducerModule = require(script.Reducers.FriendsReducer)
local ActionsModule = require(script.Actions)
local SelectorsModule = require(script.Selectors)
local ModelsModule = require(script.Models)
local EnumsModule = require(script.Enums)

return {
	config = function(p1)
		-- upvalues: LlamaModule (copy), FriendsNetworkingModule (copy), RoduxNetworkingModule (copy), NetworkingBlockingModule (copy), FriendsReducerModule (copy), ActionsModule (copy), SelectorsModule (copy), ModelsModule (copy), EnumsModule (copy)
		local JoinResult = LlamaModule.Dictionary.join(p1, {
			friendsNetworking = FriendsNetworkingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() }),
			networkingBlocking = NetworkingBlockingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() })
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