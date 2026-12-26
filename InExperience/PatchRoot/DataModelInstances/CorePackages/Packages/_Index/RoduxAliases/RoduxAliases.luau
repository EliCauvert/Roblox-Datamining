-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local v1 = script
local Parent = v1.Parent
local LlamaModule = require(Parent.llama)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local AliasNetworkingModule = require(Parent.AliasNetworking)
local AliasesReducerModule = require(v1.Reducers.AliasesReducer)
local ActionsModule = require(v1.Actions)
local SelectorsModule = require(v1.Selectors)
local _ = require(v1.RoduxAliasesTypes)

return {
	config = function(p1)
		-- upvalues: LlamaModule (copy), AliasNetworkingModule (copy), RoduxNetworkingModule (copy), AliasesReducerModule (copy), ActionsModule (copy), SelectorsModule (copy)
		local JoinResult = LlamaModule.Dictionary.join(p1, {
			aliasNetworking = AliasNetworkingModule.config({ roduxNetworking = RoduxNetworkingModule.mock() })
		})
		
		return {
			installReducer = function()
				-- upvalues: AliasesReducerModule (upval), JoinResult (ref)
				return AliasesReducerModule(JoinResult)
			end,
			Actions = ActionsModule,
			Selectors = SelectorsModule(JoinResult)
		}
	end
}