-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("UnifiedLogging").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local Data = {
	eventName = "sduiFeedImpressions",
	description = "Feed-level section impressions for SDUI feed containers (e.g. SduiVerticalFeed)",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("LuaAppFeedImpressionsHundredthsPercent", 10000),
	lastUpdated = { 26, 5, 11 }
}
local StrictInterfaceResult = TModule.strictInterface({
	pageContext = TModule.string,
	feedItemPositions = TModule.string,
	feedCollectionIds = TModule.string,
	feedComponentTypes = TModule.string
})

return function(List, List1, List2, EventContext)
	-- upvalues: DiscoveryEventErrorLogger (copy), StrictInterfaceResult (copy), TelemetryService (copy), Data (copy)
	if #List == 0 then return end
	if #List ~= #List1 or #List ~= #List2 then
		DiscoveryEventErrorLogger.reportError("SendSduiFeedImpressionsArrayLengthMismatch", `feedItemPositions ({#List}), feedCollectionIds ({#List1}), and feedComponentTypes ({#List2}) must have equal length`, {
			feedItemPositionsCount = #List,
			feedCollectionIdsCount = #List1,
			feedComponentTypesCount = #List2
		})
		
		return
	end
	local FeedInfo = {
		pageContext = EventContext,
		feedItemPositions = table.concat(List, ","),
		feedCollectionIds = table.concat(List1, ","),
		feedComponentTypes = table.concat(List2, ",")
	}
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(FeedInfo)
	
	if StrictInterfaceResultResult then
		TelemetryService:LogEvent(Data, {
			eventContext = EventContext,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = FeedInfo
		})
	else
		DiscoveryEventErrorLogger.reportError("SduiFeedImpressionsEventInvalidInterface", StrictInterfaceResultResult2)
	end
end