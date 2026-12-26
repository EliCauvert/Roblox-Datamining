-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SearchTypes = require(script:FindFirstAncestor("DiscoveryUtils").Parent.RobloxAppEnums).SearchTypes

return function(Auto): boolean
	-- upvalues: SearchTypes (copy)
	return Auto == SearchTypes.Games or Auto == SearchTypes.Players or Auto == SearchTypes.Auto or Auto == SearchTypes.TopResults
end