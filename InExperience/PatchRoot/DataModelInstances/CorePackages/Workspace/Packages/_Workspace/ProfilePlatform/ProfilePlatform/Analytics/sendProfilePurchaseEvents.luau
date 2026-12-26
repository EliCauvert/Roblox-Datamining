-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local _ = require(Parent.AvatarExperienceModel)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SendUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventLog
local SendPassthroughUnifiedEventLogFunction = AvatarExperienceAnalyticsModule.sendPassthroughUnifiedEventLog
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceAnalyticsModule.Flags.FFlagAXUnifiedEventStrictPayloads
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local UnifiedEventEnums = AvatarExperienceAnalyticsModule.UnifiedEventEnums
local _ = UnifiedEventLogEnums.MarketplaceUnifiedAction
local UnifiedLoggingSurface = AvatarExperienceNavigationModule.Enums.UnifiedLoggingSurface

return function(Action, List, Community)
	-- upvalues: EnumsModule (copy), UnifiedLoggingSurface (copy), FFlagAXUnifiedEventStrictPayloads (copy), SendPassthroughUnifiedEventLogFunction (copy), UnifiedEventLogEnums (copy), UnifiedEventEnums (copy), SendUnifiedEventLogFunction (copy)
	local CommunityProfile = if Community == EnumsModule.ProfileTypes.Community then UnifiedLoggingSurface.COMMUNITY_PROFILE else UnifiedLoggingSurface.USER_PROFILE
	
	for _, Value in List do
		local IsItemTypeMatch = Value.itemType == EnumsModule.ItemTypes.Bundle
		
		if FFlagAXUnifiedEventStrictPayloads then
			SendPassthroughUnifiedEventLogFunction({
				action = Action,
				surface = CommunityProfile,
				itemId = Value.itemId,
				itemType = if IsItemTypeMatch then UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE else UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET,
				assetType = if IsItemTypeMatch then nil else UnifiedEventEnums.toAssetType(Value.itemSubType),
				bundleType = if IsItemTypeMatch then UnifiedEventEnums.toMarketplaceBundleType(Value.itemSubType) else nil,
				organicItemPrice = Value.priceInRobux
			})
		else
			SendUnifiedEventLogFunction({
				action = Action,
				surface = CommunityProfile,
				itemId = Value.itemId,
				itemType = if IsItemTypeMatch then UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE else UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET,
				assetType = if IsItemTypeMatch then nil else Value.itemSubType,
				bundleType = if IsItemTypeMatch then Value.itemSubType else nil,
				organicItemPrice = Value.priceInRobux
			})
		end
	end
end