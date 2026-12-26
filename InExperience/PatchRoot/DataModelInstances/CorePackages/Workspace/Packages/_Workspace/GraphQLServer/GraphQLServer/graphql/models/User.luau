-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UserConnectorModule = require(script.Parent.Parent.connectors.UserConnector)
local FindUserByIdFunction = UserConnectorModule.findUserById
local FindMeFunction = UserConnectorModule.findMe

return {
	default = {
		findUserById = function(_, p1)
			-- upvalues: FindUserByIdFunction (copy)
			return FindUserByIdFunction(p1)
		end,
		findMe = function(_)
			-- upvalues: FindMeFunction (copy)
			return FindMeFunction()
		end
	}
}