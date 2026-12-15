local EventStreamReporterModule = {}
EventStreamReporterModule.__index = EventStreamReporterModule

function EventStreamReporterModule.new(_reporter)
	-- upvalues: EventStreamReporterModule (copy)
	local config = { _isEnabled = true, _reporter = _reporter }
	setmetatable(config, EventStreamReporterModule)
	
	return config
end

function EventStreamReporterModule:setEnabled(_isEnabled)
	self._isEnabled = _isEnabled
end

function EventStreamReporterModule:sendTelemetryEvent(p1, EventName, p2)
	local P6 = p2 or {}
	assert(type(p1) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(P6) == "table", "Expected additionalArgs to be a table")
	assert(self._isEnabled, "This reporting service is disabled")
	self._reporter:logRobloxTelemetryEvent({
		throttlingPercentage = 10000,
		eventName = EventName,
		backends = { "EventIngest" }
	}, { Enum.TelemetryStandardizedField.AddSessionInfo }, P6, p1)
end

return EventStreamReporterModule