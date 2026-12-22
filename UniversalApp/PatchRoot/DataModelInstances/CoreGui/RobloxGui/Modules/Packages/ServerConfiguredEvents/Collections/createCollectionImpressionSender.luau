local LogCollectionImpressionsModule = require(script.Parent.logCollectionImpressions)

return function(p1)
	-- upvalues: LogCollectionImpressionsModule (copy)
	local Analytics = p1.analytics
	local HasGameImpressionsOverrideFunction = p1.hasGameImpressionsOverride
	
	local function send(p2)
		-- upvalues: LogCollectionImpressionsModule (upval), p1 (copy), Analytics (copy), HasGameImpressionsOverrideFunction (copy)
		LogCollectionImpressionsModule(p2, {
			componentType = p1.componentType,
			sduiContext = p1.sduiContext(false),
			itemConfigs = p1.itemConfigs(false),
			itemImpressionsDatas = Analytics.itemImpressionsDatas,
			collectionAnalyticsContext = Analytics.collectionAnalyticsContext(false),
			collectionAnalyticsData = Analytics.collectionAnalyticsDataRef.current,
			startRow = p1.startRow(false),
			impressionEventName = p1.impressionEventName(false),
			skipItemImpressionsLog = p1.skipItemImpressionsLog(false),
			impressionsTag = Analytics.impressionsTag(false),
			sendGameImpressions = p1.sendGameImpressions,
			sendsEventTag = p1.sendsEventTag,
			hasGameImpressionsOverride = if HasGameImpressionsOverrideFunction then HasGameImpressionsOverrideFunction() else nil
		})
	end
	
	return function()
		-- upvalues: send (copy)
		return send
	end
end