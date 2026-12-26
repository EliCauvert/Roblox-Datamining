-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentsGetMomentsStoreModule = require(script:FindFirstAncestor("Moments").Parent.DataHydration.MomentsGetMomentsStore)

return function(p1, p2)
	-- upvalues: MomentsGetMomentsStoreModule (copy)
	return MomentsGetMomentsStoreModule(false).getMomentsByIds(p1, p2)
end