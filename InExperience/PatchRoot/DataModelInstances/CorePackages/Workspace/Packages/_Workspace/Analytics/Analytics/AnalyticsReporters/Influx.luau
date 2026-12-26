-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Module = {}
Module.__index = Module

function Module.new(_reporter)
	-- upvalues: Module (copy)
	local ValueType = type(_reporter)
	assert(ValueType == "table" or ValueType == "userdata", "Unexpected value for reportingService")
	local Data = { _isEnabled = true, _reporter = _reporter }
	setmetatable(Data, Module)
	
	return Data
end

function Module:setEnabled(_isEnabled)
	assert(type(_isEnabled) == "boolean", "Expected isEnabled to be a boolean")
	self._isEnabled = _isEnabled
end

function Module:reportSeries(SeriesName, p1, ThrottlingPercentage: number)
	local p2 = p1 or {}
	assert(type(SeriesName) == "string", "Expected seriesName to be a string")
	assert(type(p2) == "table", "Expected additionalArgs to be a table")
	assert(type(ThrottlingPercentage) == "number", "Expected throttlingPercent to be a number")
	assert(ThrottlingPercentage >= 0 and ThrottlingPercentage <= 10000, "throttlingPercent must be between 0 - 10,000")
	assert(self._isEnabled, "This reporting service is disabled")
	self._reporter:ReportInfluxSeries(SeriesName, p2, ThrottlingPercentage)
end

return Module