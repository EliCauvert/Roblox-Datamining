-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local VirtualEventsModule = require(Parent.VirtualEvents)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local FindAnalyticsFieldInAncestorsFunction = SduiCoreSystemModule.findAnalyticsFieldInAncestors
local T = {}

return function(p1, List, p2, AnalyticsData, _)
	-- upvalues: T (copy), SduiLogger (copy), SduiErrors (copy), FindAnalyticsFieldInAncestorsFunction (copy), VirtualEventsModule (copy)
	if #List == 0 or #(p2 or T) == 0 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogVirtualEventImpressions, {
			name = "SduiVirtualEventImpressionsHandler",
			message = `No entries to log: impressionIndexes={#List}, itemAnalyticsDatas={#(p2 or T)}`
		}, p1.appPage)
		
		return
	end
	local Text = tostring(FindAnalyticsFieldInAncestorsFunction("channel", { analyticsData = AnalyticsData }, p1.appPage))
	local Count = 0
	
	for _, Value in List do
		local v1 = p2[Value]
		
		if v1 ~= nil then
			local EventId = v1.eventId
			
			if EventId ~= nil and EventId ~= "" then
				VirtualEventsModule.fireVirtualEventImpression({
					virtualEventId = tostring(EventId),
					universeId = tostring(v1.universeId or ""),
					channel = Text
				})
				Count += 1
			end
		end
	end
	if Count == 0 then
		SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToLogVirtualEventImpressions, {
			name = "SduiVirtualEventImpressionsHandler",
			message = "No valid items found for impression indexes"
		}, p1.appPage)
	end
end