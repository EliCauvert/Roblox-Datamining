-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ItemType = require(script:FindFirstAncestor("AvatarExperienceGifting").Parent.Gifting).Enums.ItemType

return function(ItemId)
	-- upvalues: ItemType (copy)
	return if ItemId == nil or ItemId == "" then nil else { itemType = ItemType.CollectibleItem, itemId = ItemId }
end