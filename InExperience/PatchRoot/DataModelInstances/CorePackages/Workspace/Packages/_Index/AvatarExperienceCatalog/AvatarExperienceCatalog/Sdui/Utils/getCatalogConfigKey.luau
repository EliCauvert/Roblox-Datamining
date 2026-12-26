-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ConstantsModule = require(AvatarExperienceCatalog.Sdui.Constants)
local NormalizeScreenSizeForWireFunction = require(Parent.AvatarExperienceCommon).Utils.normalizeScreenSizeForWire

return function(p1, p2): string
	-- upvalues: NormalizeScreenSizeForWireFunction (copy), ConstantsModule (copy)
	return `{ConstantsModule.CatalogSduiConfigKeyPrefix}-{p1}-{NormalizeScreenSizeForWireFunction(p2)}`
end