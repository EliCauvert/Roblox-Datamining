local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiImpressionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiImpressionHandlerRegistry)
local SduiCollectionAnalyticsBuilderModule = require(ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local SendItemImpressionsModule = require(ServerConfiguredEvents.SendItemImpressions)

return function(p1, p2, p3, p4, p5, p6, p7, p8)
	-- upvalues: SduiErrorsModule (copy), SduiCollectionAnalyticsBuilderModule (copy), GetSduiImpressionHandlerRegistryModule (copy), SendItemImpressionsModule (copy)
	if not p4 then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.LogImpressionsMissingCollectionData, {}, p1.appPage)
	end
	local P3 = p4 or SduiCollectionAnalyticsBuilderModule.DUMMY_COLLECTION_DATA
	local GetResult = nil
	
	if p6 then
		GetResult = GetSduiImpressionHandlerRegistryModule().get(p6)
		
		if GetResult then
			if GetResult.handler then
				GetResult.handler(p1, p2, p3, P3, p5, p8)
			end
		else
			SendItemImpressionsModule.sendFromServerDrivenUi(p2, p3, P3, p1.appPage, P3.collectionId, P3.contentType, P3.itemsPerRow, P3.collectionPosition, p5, p6)
		end
	end
	if p7 == nil then
		if GetResult and GetResult.skipItemImpressionsLog then return end
	elseif p7 then return end
	SendItemImpressionsModule.sendFromServerDrivenUi(p2, p3, P3, p1.appPage, P3.collectionId, P3.contentType, P3.itemsPerRow, P3.collectionPosition, p5)
end