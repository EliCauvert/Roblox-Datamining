-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateMomentsShareLinkStoreModule = require(script.Parent.createMomentsShareLinkStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateMomentsShareLinkStoreModule (copy)
	return CreateMomentsShareLinkStoreModule()
end)