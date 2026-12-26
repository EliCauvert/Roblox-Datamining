-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("AppChat").Parent.Signals)
local CreateShareLinkV2StoreModule = require(script.createShareLinkV2Store)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateShareLinkV2StoreModule (copy)
	return CreateShareLinkV2StoreModule()
end)