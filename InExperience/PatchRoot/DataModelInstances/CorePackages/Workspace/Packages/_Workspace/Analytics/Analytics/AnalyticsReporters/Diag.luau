-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local UserInputService = game:GetService("UserInputService")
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

function Module:reportCounter(CounterName: string, Amount)
	-- upvalues: UserInputService (copy)
	assert(type(CounterName) == "string", "Expected counterName to be a string")
	assert(type(Amount) == "number", "Expected amount to be a number")
	assert(self._isEnabled, "This reporting service is disabled")
	local None = Enum.Platform.None
	pcall(function()
		-- upvalues: None (ref), UserInputService (upval)
		None = UserInputService:GetPlatform()
	end)
	
	if None == Enum.Platform.XBoxOne then
		CounterName = "Xbox-" .. tostring(CounterName)
	end
	self._reporter:ReportCounter(CounterName, Amount)
end

function Module:reportCounterSimple(CounterName, Amount)
	if self._isEnabled then
		self._reporter:ReportCounter(CounterName, Amount)
	end
end

function Module:reportStats(Category, p1)
	assert(type(Category) == "string", "Expected category to be a string")
	assert(type(p1) == "number", "Expected value to be a number")
	assert(self._isEnabled, "This reporting service is disabled")
	self._reporter:ReportStats(Category, p1)
end

return Module