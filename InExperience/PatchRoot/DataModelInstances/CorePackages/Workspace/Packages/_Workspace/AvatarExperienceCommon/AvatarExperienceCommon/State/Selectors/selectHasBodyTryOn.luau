-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SelectTryOnBodyIdsModule = require(script.Parent.selectTryOnBodyIds)

return function(p1): boolean
	-- upvalues: SelectTryOnBodyIdsModule (copy)
	return #SelectTryOnBodyIdsModule(p1) > 0 or p1.AvatarExperience.AvatarScene.OutfitTryOn ~= nil and p1.AvatarExperience.AvatarScene.OutfitTryOn.LookId ~= nil
end