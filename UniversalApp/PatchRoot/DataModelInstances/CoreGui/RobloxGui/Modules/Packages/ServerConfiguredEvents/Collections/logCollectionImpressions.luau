local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers

return function(List, p1)
	-- upvalues: Parent (copy), GetSduiParseHelpersFunction (copy), SduiErrorsModule (copy)
	local ReportServerConfiguredImpressionsModule: (any, any, any, any, any, any, any, any) -> () = require(Parent.ServerConfiguredEvents.reportServerConfiguredImpressions)
	local SduiContext = p1.sduiContext
	local ItemConfigs = p1.itemConfigs
	local CollectionAnalyticsData = p1.collectionAnalyticsData
	local SendGameImpressionsFunction: (any, any, any, any, any, any, any, any) -> () = p1.sendGameImpressions
	
	if ItemConfigs ~= nil and #ItemConfigs ~= 0 then
		local IsGame: boolean = CollectionAnalyticsData ~= nil and CollectionAnalyticsData.contentType == "Game"
		
		if SendGameImpressionsFunction == nil then
			ReportServerConfiguredImpressionsModule(SduiContext, List, p1.itemImpressionsDatas, CollectionAnalyticsData, p1.startRow, p1.impressionEventName, p1.skipItemImpressionsLog, if p1.sendsEventTag then p1.impressionsTag else nil)
			
			return
		end
		if (p1.impressionEventName or not IsGame) and not p1.hasGameImpressionsOverride then
			ReportServerConfiguredImpressionsModule(SduiContext, List, p1.itemImpressionsDatas, CollectionAnalyticsData, p1.startRow, p1.impressionEventName, p1.skipItemImpressionsLog, p1.impressionsTag)
			
			return
		end
		if IsGame then
			SendGameImpressionsFunction(List, p1.itemImpressionsDatas, ItemConfigs, p1.collectionAnalyticsContext, CollectionAnalyticsData, p1.startRow, SduiContext, p1.impressionsTag)
		end
		ReportServerConfiguredImpressionsModule(SduiContext, List, p1.itemImpressionsDatas, CollectionAnalyticsData, p1.startRow)
		
		return
	elseif List and #List > 0 then
		SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogImpressions, {
			componentType = p1.componentType,
			name = p1.impressionsTag,
			message = `Failed to log impressions. No configs. indexes: {table.concat(List, ",")} analytics: {if p1.collectionAnalyticsContext then GetSduiParseHelpersFunction().stringifyValue(p1.collectionAnalyticsContext.analyticsData) else nil}`
		}, SduiContext.appPage)
	end
end