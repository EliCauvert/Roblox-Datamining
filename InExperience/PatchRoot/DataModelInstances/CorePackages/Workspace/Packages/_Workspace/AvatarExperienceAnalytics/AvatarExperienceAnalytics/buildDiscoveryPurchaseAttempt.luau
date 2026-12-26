-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogEnumsModule = require(script.Parent.UnifiedEventLogEnums)
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local MutedErrorFunction = require(Parent.Loggers).mutedError
local SendAXCounterV2Module = require(script.Parent.sendAXCounterV2)
local _ = require(script.Parent.Generated.UnifiedEventTypes)
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagUserLibrary = require(Parent.SharedFlags).FFlagUserLibrary
local _ = require(Parent.UnifiedEventEnums)

return function(p1)
	-- upvalues: UnifiedLoggingSurface (copy), FFlagUserLibrary (copy), MutedErrorFunction (copy), SendAXCounterV2Module (copy), UnifiedEventLogEnumsModule (copy), FFlagAXUnifiedEventStrictPayloads (copy)
	local Surface = p1.surface
	
	if Surface ~= UnifiedLoggingSurface.DISCOVERY_HOMEPAGE and (Surface ~= UnifiedLoggingSurface.DISCOVERY_SEARCH_RESULTS and (not FFlagUserLibrary or Surface ~= UnifiedLoggingSurface.USER_LIBRARY)) or p1.hasWidgetAttribution then
		return nil
	elseif p1.itemId == nil then
		local Data = {
			reason = "missingItemId",
			surface = tostring(Surface),
			itemType = tostring(p1.itemType),
			assetType = tostring(p1.assetType),
			bundleType = tostring(p1.bundleType),
			hasItemPrice = tostring(p1.itemPrice ~= nil)
		}
		MutedErrorFunction("buildDiscoveryPurchaseAttempt: dropped discovery PURCHASE_ATTEMPT with no itemId", Data)
		SendAXCounterV2Module("DiscoveryPurchaseAttemptDropped", Data)
		
		return nil
	else
		return {
			action = UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
			itemId = if FFlagAXUnifiedEventStrictPayloads then tostring(p1.itemId) else p1.itemId,
			itemType = p1.itemType,
			surface = if FFlagAXUnifiedEventStrictPayloads then Surface or UnifiedLoggingSurface.UNDEFINED_SURFACE else Surface,
			organicItemPrice = p1.itemPrice,
			assetType = p1.assetType,
			bundleType = p1.bundleType,
			cartId = p1.cartId,
			category = p1.category
		}
	end
end