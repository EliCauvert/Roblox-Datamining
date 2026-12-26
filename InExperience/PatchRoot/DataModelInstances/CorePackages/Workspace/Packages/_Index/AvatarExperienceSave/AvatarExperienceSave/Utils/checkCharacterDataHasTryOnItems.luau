-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local TutilsModule = require(AvatarExperienceSave.Parent.tutils)
local _ = require(AvatarExperienceSave.Context.AvatarSaveContext)

return function(p1): boolean
	-- upvalues: TutilsModule (copy)
	return TutilsModule.fieldCount(p1.tryOn.OutfitTryOn and p1.tryOn.OutfitTryOn.TryOnItems or {}) > 0
end