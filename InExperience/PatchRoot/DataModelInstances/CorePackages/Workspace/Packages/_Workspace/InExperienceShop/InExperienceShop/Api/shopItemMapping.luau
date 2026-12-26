-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local _ = require(InExperienceShop.Types)
local FormatUpdatedDateModule = require(InExperienceShop.Utils.formatUpdatedDate)

local function toShopItemName(Player) --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	return Player.DisplayName or Player.Name
end

return {
	makeRequestKey = function(p1, p2): string
		return tostring(p1) .. ":" .. tostring(p2)
	end,
	toShopItemThumbnail = function(p1): string
		return if p1 == nil then "" else "rbxassetid://" .. tostring(p1)
	end,
	toShopItemCreator = function(p1)
		return if p1 == nil then nil else {
			name = p1.Name,
			hasVerifiedBadge = p1.HasVerifiedBadge == true
		}
	end,
	toShopItem = function(Player, ItemType, p1)
		-- upvalues: FormatUpdatedDateModule (copy), toShopItemName (copy)
		local IconImageAssetId = Player.IconImageAssetId
		local Creator = Player.Creator
		
		return {
			isOwned = false,
			id = if ItemType == "Product" then tostring(Player.ProductId) else tostring(p1),
			name = toShopItemName(Player),
			thumbnail = if IconImageAssetId == nil then "" else "rbxassetid://" .. tostring(IconImageAssetId),
			price = Player.PriceInRobux,
			userBasePriceInRobux = Player.UserBasePriceInRobux or Player.BasePriceInRobux,
			description = Player.Description,
			updated = FormatUpdatedDateModule(Player.Updated),
			itemType = ItemType,
			creator = if Creator == nil then nil else {
				name = Creator.Name,
				hasVerifiedBadge = Creator.HasVerifiedBadge == true
			}
		}
	end
}