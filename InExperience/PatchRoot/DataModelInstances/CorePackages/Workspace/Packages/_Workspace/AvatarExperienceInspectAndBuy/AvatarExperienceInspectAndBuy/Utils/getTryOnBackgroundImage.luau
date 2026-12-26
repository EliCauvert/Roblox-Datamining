-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommonModule = require(Parent.AXCommon)
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local _ = require(AvatarExperienceInspectAndBuy.Types)
local GetItemThumbnailUrlModule = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum
local AvatarBackground = AXCommonModule.Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground

return function(p1)
	-- upvalues: ItemTypeEnum (copy), AvatarBackground (copy), GetItemThumbnailUrlModule (copy)
	if p1 == nil or p1.itemType ~= ItemTypeEnum.Asset or p1.itemSubType ~= AvatarBackground then
		return nil
	else
		return GetItemThumbnailUrlModule({ itemType = p1.itemType, id = p1.itemId })
	end
end