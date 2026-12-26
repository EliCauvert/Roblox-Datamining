-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ConstantsModule = require(script.Parent.Constants)

return function(A: number)
	-- upvalues: ConstantsModule (copy)
	return if typeof(A) == "number" and not (A <= 0) then A / 1000 else ConstantsModule.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT
end