-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local AvatarExperienceModelModule = require(AvatarExperienceInspectAndBuy.Parent.AvatarExperienceModel)
local _ = require(AvatarExperienceInspectAndBuy.Types)
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum

return function(p1)
	-- upvalues: ItemTypeEnum (copy)
	return if p1.itemType == ItemTypeEnum.Bundle then "rbxthumb://type=BundleThumbnail&id=" .. p1.id .. "&w=420&h=420" elseif p1.itemType == ItemTypeEnum.Asset then "rbxthumb://type=Asset&id=" .. p1.id .. "&w=420&h=420" else nil
end