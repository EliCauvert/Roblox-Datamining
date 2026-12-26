-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalyticsModule = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalyticsModule.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalyticsModule.Constants.StoreEnums
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local GetSduiClientPageScopeFunction = SduiCoreSystemModule.getSduiClientPageScope
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local SduiMarketplaceItemImpressionsHandler = AvatarExperienceAnalyticsModule.getSduiMarketplaceItemImpressionsHandler()
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType
local Meta = setmetatable({}, { __mode = "k" })

return function(Key, p1, p2, AnalyticsData, p3, p4)
	-- upvalues: FindAnalyticsFieldInAncestorsFunction (copy), MarketplaceUnifiedItemType (copy), SduiMarketplaceItemImpressionsHandler (copy), SduiLogger (copy), SduiErrors (copy), FFlagSduiErrorPaths (copy), GetSduiClientPageScopeFunction (copy), Meta (copy), EdpStoreAnalyticsLogger (copy), StoreEnums (copy)
	if #p1 == 0 then return end
	local Data = { analyticsData = AnalyticsData }
	local ItemType = FindAnalyticsFieldInAncestorsFunction("itemType", Data)
	
	if if ItemType == nil then nil else MarketplaceUnifiedItemType[ItemType] then
		SduiMarketplaceItemImpressionsHandler(Key, p1, p2, AnalyticsData, p3, p4)
	end
	local ExperienceStoreProductType = FindAnalyticsFieldInAncestorsFunction("experienceStoreProductType", Data)
	
	if not ExperienceStoreProductType then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogExperienceStoreImpressions, {
			name = "SduiDevStoreSeeAllImpressionsHandler",
			message = "Missing experienceStoreProductType on collectionAnalyticsData"
		}, Key.appPage)
		
		return
	end
	local Text = tostring(ExperienceStoreProductType)
	local SduiClientPageScope = if FFlagSduiErrorPaths and Key.configKey then GetSduiClientPageScopeFunction(Key.configKey) else nil
	local DevStoreSectionsFired = if SduiClientPageScope then SduiClientPageScope.get("devStoreSectionsFired") else Meta[Key]
	
	if not DevStoreSectionsFired then
		DevStoreSectionsFired = {}
		
		if SduiClientPageScope then
			SduiClientPageScope.set("devStoreSectionsFired", DevStoreSectionsFired)
		else
			Meta[Key] = DevStoreSectionsFired
		end
	end
	if not DevStoreSectionsFired[Text] then
		DevStoreSectionsFired[Text] = true
		local EdpLocationType = FindAnalyticsFieldInAncestorsFunction("edpLocationType", Data)
		local UniverseId = FindAnalyticsFieldInAncestorsFunction("universeId", Data)
		EdpStoreAnalyticsLogger.logImpression({
			layoutOrder = 1,
			actionType = StoreEnums.ActionType.Impression,
			productType = ExperienceStoreProductType,
			locationType = EdpLocationType,
			universeId = if UniverseId == nil then nil else tonumber((tostring(UniverseId)))
		})
		EdpStoreAnalyticsLogger.logExperienceStoreExposure()
	end
end