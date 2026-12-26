-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReactModule = require(script:FindFirstAncestor("EconomyCommonCoreScriptHooks").Parent.React)
local NetworkContextModule = require(script.Parent.NetworkContext)

return function()
	-- upvalues: ReactModule (copy), NetworkContextModule (copy)
	return ReactModule.useContext(NetworkContextModule)
end