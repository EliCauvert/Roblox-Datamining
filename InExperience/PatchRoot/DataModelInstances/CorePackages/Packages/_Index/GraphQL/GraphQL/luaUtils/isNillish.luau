-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local NullModule = require(script.Parent.null)

return {
	isNillish = function(NullModule1): boolean
		-- upvalues: NullModule (copy)
		return NullModule1 == nil or NullModule1 == NullModule
	end,
	isNotNillish = function(NullModule1): boolean
		-- upvalues: NullModule (copy)
		return NullModule1 ~= nil and NullModule1 ~= NullModule
	end
}