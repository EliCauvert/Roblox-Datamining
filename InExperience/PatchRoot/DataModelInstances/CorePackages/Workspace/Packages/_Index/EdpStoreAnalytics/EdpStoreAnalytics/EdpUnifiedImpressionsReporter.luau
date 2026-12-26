-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local EdpStoreAnalytics = script:FindFirstAncestor("EdpStoreAnalytics")
local Parent = EdpStoreAnalytics.Parent
local CryoModule = require(Parent.Cryo)
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local SendUnifiedEventLogForInstanceFunction = AvatarExperienceAnalyticsModule.sendUnifiedEventLogForInstance
local ConstantsModule = require(EdpStoreAnalytics.Constants)

return function(Edp)
	-- upvalues: SendUnifiedEventLogForInstanceFunction (copy), CryoModule (copy), UnifiedEventLogEnums (copy), ConstantsModule (copy), UnifiedLoggingSurface (copy)
	return function(p1)
		-- upvalues: SendUnifiedEventLogForInstanceFunction (upval), CryoModule (upval), UnifiedEventLogEnums (upval), Edp (copy), ConstantsModule (upval), UnifiedLoggingSurface (upval)
		local VisibleInstance = p1.visibleInstance
		local Attributes = VisibleInstance:GetAttributes() or {}
		SendUnifiedEventLogForInstanceFunction(VisibleInstance, CryoModule.Dictionary.join(Attributes, {
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION,
			surface = if Edp == ConstantsModule.StoreEnums.LocationType.Edp then UnifiedLoggingSurface.EDP_PREVIEW else UnifiedLoggingSurface.EDP_STORE
		}), {
			includeScreenSize = true,
			includeElementSizeAndPosition = true
		})
	end
end