-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local IsIosAuthServiceEnabledModule = require(script:FindFirstAncestor("AuthCommon").Utils.isIosAuthServiceEnabled)

return function(p1)
	-- upvalues: IsIosAuthServiceEnabledModule (copy)
	return p1 and IsIosAuthServiceEnabledModule()
end