-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)

local function findItemById(List, Id, ItemType)
	if Id == nil or ItemType == nil then
		return nil
	end
	for _, Value in List do
		for _, Item in Value.items do
			if Item.id == Id and Item.itemType == ItemType then
				return Item
			end
		end
	end
	return nil
end

local function findBonusItemById(List, Id, ItemType)
	if Id == nil or ItemType == nil then
		return nil
	end
	local BonusItemDetails = nil
	local BonusItemDetails1 = nil
	for _, Value in List do
		local FeaturedRobuxPackage = Value.featuredRobuxPackage
		
		if FeaturedRobuxPackage ~= nil then
			BonusItemDetails = FeaturedRobuxPackage.bonusItemDetails
			
			if BonusItemDetails ~= nil and BonusItemDetails.id == Id and BonusItemDetails.itemType == ItemType then
				return BonusItemDetails
			end
		end
		local RobuxPackages = Value.robuxPackages
		
		if RobuxPackages ~= nil then
			for _, RobuxPackage in RobuxPackages do
				BonusItemDetails1 = RobuxPackage.bonusItemDetails
				
				if BonusItemDetails1 ~= nil and BonusItemDetails1.id == Id and BonusItemDetails1.itemType == ItemType then
					return BonusItemDetails1
				end
			end
		end
	end
	return nil
end

return {
	findItemById = findItemById,
	findBonusItemById = findBonusItemById,
	resolveItemForSelection = function(p1, Id, ItemType)
		-- upvalues: findItemById (copy), findBonusItemById (copy)
		local ItemById = findItemById(p1, Id, ItemType)
		
		return if ItemById == nil then findBonusItemById(p1, Id, ItemType) else ItemById
	end,
	isRobuxBonusOnlySelection = function(p1, Id, ItemType): boolean
		-- upvalues: findItemById (copy), findBonusItemById (copy)
		return Id ~= nil and ItemType ~= nil and (findItemById(p1, Id, ItemType) == nil and findBonusItemById(p1, Id, ItemType) ~= nil)
	end
}