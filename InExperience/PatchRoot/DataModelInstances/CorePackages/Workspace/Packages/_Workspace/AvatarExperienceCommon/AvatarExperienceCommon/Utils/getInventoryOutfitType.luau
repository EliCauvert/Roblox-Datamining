-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local OutfitTypesModule = require(AvatarExperienceCommon.Enums.OutfitTypes)
local _ = require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)
local InventoryOutfitType = require(Parent.AvatarExperienceModel).Enums.InventoryOutfitType

return function(Animations, Enabled)
	-- upvalues: OutfitTypesModule (copy), InventoryOutfitType (copy)
	return if Animations == OutfitTypesModule.Avatar then if Enabled == false then InventoryOutfitType.Body else InventoryOutfitType.Avatar elseif Animations == OutfitTypesModule.DynamicHead then InventoryOutfitType.DynamicHead elseif Animations == OutfitTypesModule.Shoes then InventoryOutfitType.Shoes elseif Animations == OutfitTypesModule.Animations then InventoryOutfitType.Animations elseif Animations == OutfitTypesModule.Makeup then if Enabled == false then InventoryOutfitType.PurchasedMakeup else InventoryOutfitType.CreatedMakeup else nil
end