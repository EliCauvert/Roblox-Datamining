return require(script:FindFirstAncestor("SduiBuilder").Parent.Data.hostScopedRegistry)("SduiBuilder.actionHandlerRegistry", function(p1, _)
	if not p1.handler and p1.lazyHandler then
		p1.handler = p1.lazyHandler()
	end
	if not p1.telemetryHandler and p1.lazyTelemetryHandler then
		p1.telemetryHandler = p1.lazyTelemetryHandler()
	end
	return p1
end)