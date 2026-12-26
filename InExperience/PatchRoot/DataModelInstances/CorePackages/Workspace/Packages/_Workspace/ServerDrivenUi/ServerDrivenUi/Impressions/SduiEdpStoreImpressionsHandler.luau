-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalyticsModule = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalyticsModule.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalyticsModule.Constants.StoreEnums
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local SduiMarketplaceItemImpressionsHandler = require(Parent.AvatarExperienceAnalytics).getSduiMarketplaceItemImpressionsHandler()

return function(p1, List, p2, AnalyticsData, p3, p4)
	-- upvalues: SduiMarketplaceItemImpressionsHandler (copy), FindAnalyticsFieldInAncestorsFunction (copy), SduiLogger (copy), SduiErrors (copy), EdpStoreAnalyticsLogger (copy), StoreEnums (copy)
	if SduiMarketplaceItemImpressionsHandler(p1, List, p2, AnalyticsData, p3, p4) == 0 then return end
	local Data = { analyticsData = AnalyticsData }
	local ItemType = FindAnalyticsFieldInAncestorsFunction("itemType", Data)
	local EdpLocationType = FindAnalyticsFieldInAncestorsFunction("edpLocationType", Data)
	local UniverseId = FindAnalyticsFieldInAncestorsFunction("universeId", Data)
	local Number = if UniverseId == nil then nil else tonumber(UniverseId)
	
	if not ItemType then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogExperienceStoreImpressions, {
			name = "SduiEdpStoreImpressionsHandler",
			message = "Missing itemType on collectionAnalyticsData"
		}, p1.appPage)
		
		return
	end
	for _, Value in List do
		if p2[Value] ~= nil then
			EdpStoreAnalyticsLogger.logImpression({
				actionType = StoreEnums.ActionType.Impression,
				productType = ItemType,
				locationType = EdpLocationType,
				universeId = Number,
				layoutOrder = (p3 or 0) + Value
			})
		end
	end
	EdpStoreAnalyticsLogger.logExperienceStoreExposure()
end