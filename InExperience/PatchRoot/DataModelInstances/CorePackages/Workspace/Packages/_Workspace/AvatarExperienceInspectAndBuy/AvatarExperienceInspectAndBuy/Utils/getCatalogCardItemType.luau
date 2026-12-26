-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AXCommonModule = require(script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent.AXCommon)
local ItemRestrictions = AXCommonModule.Enums.ItemRestrictions
local CatalogItemCardItemTypeEnum = AXCommonModule.Components.CatalogItemCard.CatalogItemCardItemTypeEnum

return function(p1)
	-- upvalues: ItemRestrictions (copy), CatalogItemCardItemTypeEnum (copy)
	return if p1 then if p1[ItemRestrictions.Limited] then CatalogItemCardItemTypeEnum.Limited elseif p1[ItemRestrictions.Collectible] or p1[ItemRestrictions.LimitedUnique] then CatalogItemCardItemTypeEnum.Collectible else nil else nil
end