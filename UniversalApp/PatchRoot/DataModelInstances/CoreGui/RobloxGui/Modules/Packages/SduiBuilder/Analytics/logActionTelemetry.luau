local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local GetSduiDefaultActionHandlerModule = require(SduiBuilder.getSduiDefaultActionHandler)
local GetSduiTelemetryHandlerNameRegistryModule = require(SduiBuilder.getSduiTelemetryHandlerNameRegistry)

return function(p1, p2, p3, p4, p5)
	-- upvalues: GetSduiTelemetryHandlerNameRegistryModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), GetSduiDefaultActionHandlerModule (copy)
	if p1 and p1 ~= "" then
		local GetResult: (any, any, any) -> () = GetSduiTelemetryHandlerNameRegistryModule().get(p1)
		
		if GetResult then
			GetResult(p3, p4, p5)
		else
			(p5.dependencies and p5.dependencies.logger or SduiLoggerModule).reportError(SduiErrorsModule.SduiErrorType.InvalidActionParams, {
				message = `Unknown telemetry handler name: {p1}`,
				name = p3.actionType
			}, p5.appPage)
		end
	elseif p2.telemetryHandler then
		p2.telemetryHandler(p3, p4, p5)
	end
	if not p2.skipDefaultActionReport and not p3.skipUnifiedLogging then
		if p4 == nil then
			(p5.dependencies and p5.dependencies.logger or SduiLoggerModule).reportError(SduiErrorsModule.SduiErrorType.NilAnalyticsContext, {
				message = `Could not reportUnifiedLoggingAction. Missing analyticsContext {p3.actionType}`,
				name = p3.actionType
			}, p5.appPage)
			
			return
		end
		local GetResult: (any, any, any) -> () = GetSduiDefaultActionHandlerModule().get()
		
		if GetResult then
			GetResult(p5, p3, p4)
		end
	end
end