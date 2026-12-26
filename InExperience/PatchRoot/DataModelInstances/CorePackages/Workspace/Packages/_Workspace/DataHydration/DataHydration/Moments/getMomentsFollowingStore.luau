-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateMomentsFollowingStoreModule = require(script.Parent.createMomentsFollowingStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateMomentsFollowingStoreModule (copy)
	return CreateMomentsFollowingStoreModule()
end)