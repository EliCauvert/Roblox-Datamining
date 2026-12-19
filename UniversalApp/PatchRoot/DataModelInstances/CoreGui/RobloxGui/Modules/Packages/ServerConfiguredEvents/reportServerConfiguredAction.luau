local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiCollectionAnalyticsBuilderModule = require(ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local SendItemActionEventModule = require(ServerConfiguredEvents.SendItemActionEvent)
local SduiAnalytics = require(Parent.Host.createLogger)("SduiAnalytics")

return function(p1, p2, p3)
	-- upvalues: SduiCollectionAnalyticsBuilderModule (copy), SduiErrorsModule (copy), SduiAnalytics (copy), SendItemActionEventModule (copy)
	local CollectionData = if p3.getCollectionData then p3:getCollectionData() else nil
	local AndValidateItemAnalyticsData = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(p1, p3.analyticsData, p3.ancestorAnalyticsData, nil, p2.actionType, function(_)
		-- upvalues: CollectionData (copy), p1 (copy), SduiErrorsModule (upval), p2 (copy)
		if CollectionData ~= nil then
			p1.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.LogActionInvalidItemData, { name = p2.actionType })
		end
	end)
	
	if AndValidateItemAnalyticsData then
		local CollectionData1 = CollectionData or SduiCollectionAnalyticsBuilderModule.DUMMY_COLLECTION_DATA
		SendItemActionEventModule.sendFromServerDrivenUi(AndValidateItemAnalyticsData, AndValidateItemAnalyticsData.itemPosition, CollectionData1, p1.appPage, CollectionData1.collectionId, CollectionData1.contentType, CollectionData1.itemsPerRow, CollectionData1.collectionPosition, CollectionData1.totalNumberOfItems, nil, p2.actionType, p2.actionParams, CollectionData1.startRowNumber)
		
		return
	else
		SduiAnalytics.warning(`no item analytics data for action "{p1.actionType}"; nothing sent`, { actionType = p2.actionType })
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidItemAnalyticsData, {
			message = "itemAnalyticsData must exist",
			name = p2.actionType
		}, p1.appPage)
	end
end