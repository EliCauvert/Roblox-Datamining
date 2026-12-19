return require(script:FindFirstAncestor("SduiBuilder").Parent.Data.hostScopedRegistry)("SduiBuilder.telemetryHandlerNameRegistry", function(p1, _)
	if not p1.handler and p1.lazyHandler then
		p1.handler = p1.lazyHandler()
	end
	return p1.handler
end)