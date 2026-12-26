-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {}
Module.__index = Module

function Module.new(_reporter)
	-- upvalues: Module (copy)
	local Data = { _isEnabled = true, _reporter = _reporter }
	setmetatable(Data, Module)
	
	return Data
end

function Module:setEnabled(_isEnabled)
	self._isEnabled = _isEnabled
end

function Module:sendTelemetryEvent(p1, EventName, p2)
	local p3 = p2 or {}
	assert(type(p1) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(p3) == "table", "Expected additionalArgs to be a table")
	assert(self._isEnabled, "This reporting service is disabled")
	self._reporter:logRobloxTelemetryEvent({
		throttlingPercentage = 10000,
		eventName = EventName,
		backends = { "EventIngest" }
	}, { Enum.TelemetryStandardizedField.AddSessionInfo }, p3, p1)
end

return Module