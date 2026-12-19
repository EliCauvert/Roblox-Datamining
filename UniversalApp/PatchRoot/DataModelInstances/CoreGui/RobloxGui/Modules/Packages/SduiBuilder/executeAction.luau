local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local LogActionTelemetryModule = require(SduiBuilder.Analytics.logActionTelemetry)
local GetSduiActionHandlerRegistryModule = require(SduiBuilder.getSduiActionHandlerRegistry)
local CreateSduiErrorLoggerModule = require(SduiBuilder.createSduiErrorLogger)
local SduiContextRouteInfoModule = require(SduiBuilder.sduiContextRouteInfo)

return function(p1, p2, p3, p4)
	-- upvalues: GetSduiActionHandlerRegistryModule (copy), CreateSduiErrorLoggerModule (copy), SduiContextRouteInfoModule (copy), LogActionTelemetryModule (copy)
	if not p1 then return end
	local GetResult = GetSduiActionHandlerRegistryModule().get(p1.actionType)
	
	if not GetResult then return end
	local Copy = table.clone(p3.dependencies)
	Copy.logger = CreateSduiErrorLoggerModule(p3.dependencies.logger, nil, p1.actionType)
	local DeriveResult = SduiContextRouteInfoModule.derive(p3, { dependencies = table.freeze(Copy) })
	LogActionTelemetryModule(p1.telemetryHandler, GetResult, p1, p2, DeriveResult)
	
	if GetResult.handler then
		GetResult.handler(p1, p2, DeriveResult, p4)
	end
end