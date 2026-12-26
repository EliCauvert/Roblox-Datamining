-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local EnumsModule = require(ProfilePlatform.Common.Enums)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfileStoreShowLimitedResalePriceModule = require(ProfilePlatform.Flags.FFlagProfileStoreShowLimitedResalePrice)
local Count = 0

local function _(): string
	-- upvalues: Count (ref)
	Count += 1
	
	return (tostring(Count))
end

return {
	mock = function(p1, p2)
		-- upvalues: Count (ref), EnumsModule (copy)
		local T = {}
		local Text = tostring(p1)
		
		if not Text then
			Count += 1
			Text = tostring(Count)
		end
		T.id = Text
		T.assetType = "0"
		T.itemType = p2 or EnumsModule.ItemTypes.Asset
		T.name = ""
		
		return T
	end,
	fromAsset = function(p1)
		-- upvalues: FFlagSocialEnableProfileInspectAndBuy (copy), FFlagProfileStoreShowLimitedResalePriceModule (copy)
		local Data = {
			id = tostring(p1.id),
			assetType = tostring(p1.assetType or p1.bundleType),
			itemType = p1.itemType,
			name = p1.name,
			price = p1.price,
			lowestResalePrice = p1.lowestResalePrice,
			isOffSale = p1.isOffSale,
			favoriteCount = p1.favoriteCount
		}
		
		if FFlagSocialEnableProfileInspectAndBuy then
			Data.creatorName = p1.creatorName
			Data.creatorHasVerifiedBadge = p1.creatorHasVerifiedBadge
			Data.collectibleItemId = p1.collectibleItemId
			Data.owned = p1.owned
			Data.bundledItems = p1.bundledItems
			Data.taxonomyName = if p1.taxonomy and #p1.taxonomy > 0 then p1.taxonomy[1].taxonomyName else nil
		end
		if FFlagProfileStoreShowLimitedResalePriceModule then
			Data.hasResellers = p1.hasResellers
			Data.unitsAvailableForConsumption = p1.unitsAvailableForConsumption
			Data.itemRestrictions = p1.itemRestrictions
		end
		return Data
	end
}