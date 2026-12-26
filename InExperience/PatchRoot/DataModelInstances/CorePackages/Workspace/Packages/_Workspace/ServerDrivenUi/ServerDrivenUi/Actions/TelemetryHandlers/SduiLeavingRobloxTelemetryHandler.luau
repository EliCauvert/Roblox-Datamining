-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SendOpenLeavingRobloxModalEventFunction = require(Parent.DiscoveryAnalytics).Events.sendOpenLeavingRobloxModalEvent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetActionTelemetryFieldValueFunction = SduiCoreSystemModule.getActionTelemetryFieldValue
local List = {
	"assignmentId",
	"assignmentType",
	"socialLinkType",
	"socialLinkDisplayType"
}

return function(p1, p2, p3)
	-- upvalues: List (copy), GetActionTelemetryFieldValueFunction (copy), SduiErrorType (copy), SendOpenLeavingRobloxModalEventFunction (copy)
	local List1 = {}
	
	for _, Value in List do
		if GetActionTelemetryFieldValueFunction(p1, p2, Value) == nil then
			table.insert(List1, Value)
		end
	end
	if #List1 > 0 then
		p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "LeavingRobloxTelemetryHandler",
			message = `Missing telemetry fields: {table.concat(List1, ", ")}`
		}, p3.appPage)
	end
	SendOpenLeavingRobloxModalEventFunction({
		assignment_id = tonumber(GetActionTelemetryFieldValueFunction(p1, p2, "assignmentId", 0)) or 0,
		assignment_type = GetActionTelemetryFieldValueFunction(p1, p2, "assignmentType", ""),
		social_link_type = GetActionTelemetryFieldValueFunction(p1, p2, "socialLinkType", ""),
		social_link_display_type = GetActionTelemetryFieldValueFunction(p1, p2, "socialLinkDisplayType", "")
	})
end