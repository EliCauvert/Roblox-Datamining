-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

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

function Module:trackEvent(Category, Action, Label, p1: number)
	assert(type(Category) == "string", "Expected category to be a string")
	assert(type(Action) == "string", "Expected action to be a string")
	
	if Label then
		assert(type(Label) == "string", "Expected label to be a string")
	end
	if p1 then
		assert(type(p1) == "number", "Expected value to be a number")
		assert(p1 >= 0, "Expected value must not be a negative value")
	end
	assert(self._isEnabled, "This reporting service is disabled")
	self._reporter:TrackEvent(Category, Action, Label, p1)
end

return Module