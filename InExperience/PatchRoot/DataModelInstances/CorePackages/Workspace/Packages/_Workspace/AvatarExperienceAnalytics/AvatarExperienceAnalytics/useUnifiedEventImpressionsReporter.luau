-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UnifiedEventLogEnumsModule = require(script.Parent.UnifiedEventLogEnums)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local UseAvatarRouteFunction = AvatarExperienceNavigationModule.AvatarRoute.Hooks.useAvatarRoute
local AvatarScreenProperties = AvatarExperienceNavigationModule.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigationModule.Enums.UnifiedLoggingSurface
local SendUnifiedEventLogForInstanceModule = require(script.Parent.sendUnifiedEventLogForInstance)
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local _ = require(Parent.AvatarExperienceModel)
local UseSelectorSignalFunction = AvatarExperienceCommonModule.Hooks.useSelectorSignal
local SelectSearchKeyword = AvatarExperienceCommonModule.State.Selectors.selectSearchKeyword
local UnifiedEventLoggingUtilsModule = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local MapAnalyticsMetadataFieldsModule = require(AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXUnifiedImpressionsOnThumbnail = AvatarExperienceFlagsModule.FFlagAXUnifiedImpressionsOnThumbnail
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)

local function selectAnalyticsMetadata(p1)
	return p1.AvatarExperience.AnalyticsMetadata
end

return function(p1)
	-- upvalues: UseAvatarRouteFunction (copy), UseSelectorSignalFunction (copy), SelectSearchKeyword (copy), selectAnalyticsMetadata (copy), ReactModule (copy), AvatarScreenProperties (copy), UnifiedEventLoggingUtilsModule (copy), UnifiedEventLogEnumsModule (copy), FFlagAXUnifiedImpressionsOnThumbnail (copy), UnifiedEventLogConstantsModule (copy), UnifiedLoggingSurface (copy), CryoModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), MapAnalyticsMetadataFieldsModule (copy), SendUnifiedEventLogForInstanceModule (copy)
	local UseAvatarRouteResult = UseAvatarRouteFunction()
	local UseSelectorSignalResult = UseSelectorSignalFunction(SelectSearchKeyword)
	local UseSelectorSignalResult1 = UseSelectorSignalFunction(selectAnalyticsMetadata)
	
	return ReactModule.useCallback(function(p2)
		-- upvalues: AvatarScreenProperties (upval), UseAvatarRouteResult (copy), UnifiedEventLoggingUtilsModule (upval), UnifiedEventLogEnumsModule (upval), FFlagAXUnifiedImpressionsOnThumbnail (upval), p1 (copy), UseSelectorSignalResult (copy), UnifiedEventLogConstantsModule (upval), UnifiedLoggingSurface (upval), CryoModule (upval), FFlagAXUnifiedEventStrictPayloads (upval), MapAnalyticsMetadataFieldsModule (upval), UseSelectorSignalResult1 (copy), SendUnifiedEventLogForInstanceModule (upval)
		local VisibleInstance = p2.visibleInstance
		local AvatarScreenProperty = AvatarScreenProperties[UseAvatarRouteResult.opaque.name]
		local Flag: boolean? = nil
		
		for i, Attribute in VisibleInstance:GetAttributes() do
			if UnifiedEventLoggingUtilsModule.isUnifiedLoggingAttribute(i) and UnifiedEventLoggingUtilsModule.getUnifiedLoggingFieldName(i) == "action" then
				if Attribute == UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_IMPRESSION then
					Flag = true
				end
				if Attribute == UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.PURCHASE_ATTEMPT or Attribute == UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.UI_ELEMENT_CLICK then return end
			end
		end
		if FFlagAXUnifiedImpressionsOnThumbnail then
			local AvatarScreenProperty1 = AvatarScreenProperties[p1 or UseAvatarRouteResult.opaque.name]
			local Data = {
				action = if Flag then UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_IMPRESSION else UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.ITEM_IMPRESSION,
				keyword = UseSelectorSignalResult(false)
			}
			
			if VisibleInstance:GetAttribute(UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "surface") == nil then
				Data.surface = if AvatarScreenProperty1 and AvatarScreenProperty1.analyticsData then AvatarScreenProperty1.analyticsData.unifiedLoggingSurface else nil
			end
			if (Data.surface or VisibleInstance:GetAttribute(UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "surface")) ~= UnifiedLoggingSurface.SEARCH_RESULTS then
				Data.keyword = nil
			end
			local JoinResult = CryoModule.Dictionary.join(if FFlagAXUnifiedEventStrictPayloads then MapAnalyticsMetadataFieldsModule(UseSelectorSignalResult1(false), true) else UseSelectorSignalResult1(false), { selectedItemIndex = CryoModule.None })
			SendUnifiedEventLogForInstanceModule(VisibleInstance, CryoModule.Dictionary.union(JoinResult, Data), {
				includeScreenSize = true,
				includeElementSizeAndPosition = true
			})
		elseif FFlagAXUnifiedEventStrictPayloads then
			SendUnifiedEventLogForInstanceModule(VisibleInstance, CryoModule.Dictionary.join(MapAnalyticsMetadataFieldsModule(UseSelectorSignalResult1(false), true), {
				action = if Flag then UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_IMPRESSION else UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.ITEM_IMPRESSION,
				surface = if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil,
				keyword = UseSelectorSignalResult(false)
			}), {
				includeScreenSize = true,
				includeElementSizeAndPosition = true
			})
		else
			SendUnifiedEventLogForInstanceModule(VisibleInstance, CryoModule.Dictionary.join(UseSelectorSignalResult1(false), {
				action = if Flag then UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_IMPRESSION else UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.ITEM_IMPRESSION,
				surface = if AvatarScreenProperty and AvatarScreenProperty.analyticsData then AvatarScreenProperty.analyticsData.unifiedLoggingSurface else nil,
				keyword = UseSelectorSignalResult(false)
			}), {
				includeScreenSize = true,
				includeElementSizeAndPosition = true
			})
		end
	end, {
		UseAvatarRouteResult,
		UseSelectorSignalResult,
		UseSelectorSignalResult1,
		if FFlagAXUnifiedImpressionsOnThumbnail then p1 else nil
	})
end