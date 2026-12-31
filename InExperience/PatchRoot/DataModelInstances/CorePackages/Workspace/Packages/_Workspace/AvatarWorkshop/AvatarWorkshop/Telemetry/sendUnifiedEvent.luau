local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarExperienceAnalyticsModule = require(AvatarWorkshop.Parent.AvatarExperienceAnalytics)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local MarketplaceUnifiedSurface = AvatarExperienceAnalyticsModule.UnifiedEventEnums.MarketplaceUnifiedSurface
local UnifiedLoggingSectionEnums = AvatarExperienceAnalyticsModule.Enums.UnifiedLoggingSectionEnums
local UNKNOWN = AvatarExperienceAnalyticsModule.Store.UnifiedEventPageStore.UNKNOWN

return function(ElementName, Input)
	-- upvalues: FFlagAvatarWorkshopUnifiedEventsModule (copy), SessionService (copy), AvatarExperienceAnalyticsModule (copy), UnifiedEventLogEnums (copy), MarketplaceUnifiedSurface (copy), UnifiedLoggingSectionEnums (copy), HttpService (copy), UNKNOWN (copy)
	if FFlagAvatarWorkshopUnifiedEventsModule then
		local Level2aSessionTag = SessionService:GetSessionTag("level2a")
		AvatarExperienceAnalyticsModule.sendUnifiedEventLog({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = MarketplaceUnifiedSurface.IN_EXPERIENCE_AVATAR_SWITCHER,
			section = UnifiedLoggingSectionEnums.AVATAR_WORKSHOP,
			elementName = ElementName,
			elementMetadata = if Input then HttpService:JSONEncode(Input) else nil,
			elementSessionTag = if Level2aSessionTag == nil or Level2aSessionTag == "" then UNKNOWN else Level2aSessionTag
		})
		
		return
	end
end