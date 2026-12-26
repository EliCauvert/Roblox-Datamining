-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CreateGetConnectionsByEntityIdModule = require(script.networkRequests.createGetConnectionsByEntityId)

return {
	config = function(p1)
		-- upvalues: CreateGetConnectionsByEntityIdModule (copy)
		return {
			GetConnectionsByEntityId = CreateGetConnectionsByEntityIdModule(p1)
		}
	end,
	Types = require(script.types),
	["jest.config"] = script["jest.config"]
}