-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local VirtualEventsModule = require(Parent.VirtualEvents)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueFunction (copy), SduiErrorType (copy), VirtualEventsModule (copy)
	local EventId = GetActionTelemetryFieldValueFunction(p1, p2, "eventId")
	
	if EventId == nil then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "ShareEventIconClicked",
			message = "Missing eventId for ShareEventIconClicked telemetry"
		}, p3.appPage)
	else
		VirtualEventsModule.fireShareVirtualEventIconClicked({
			virtualEventId = tostring(EventId),
			universeId = tostring((GetActionTelemetryFieldValueFunction(p1, p2, "universeId", ""))),
			channel = tostring((GetActionTelemetryFieldValueFunction(p1, p2, "channel", "eventDetailsPage")))
		})
	end
end