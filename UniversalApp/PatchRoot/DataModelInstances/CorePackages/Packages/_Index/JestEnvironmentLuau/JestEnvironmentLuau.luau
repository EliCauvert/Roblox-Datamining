local Parent = script.Parent
local PromiseModule = require(Parent.Promise)
local JestFakeTimersModule = require(Parent.JestFakeTimers)
local _ = require(Parent.JestTypes)
local _ = require(Parent.JestMock)
local JestEnvironmentLuauModule = {}
JestEnvironmentLuauModule.__index = JestEnvironmentLuauModule

function JestEnvironmentLuauModule.new(p1)
	-- upvalues: JestEnvironmentLuauModule (copy), JestFakeTimersModule (copy)
	local self = setmetatable({}, JestEnvironmentLuauModule)
	self.context = {}
	
	if p1.testEnvironmentOptions then
		for i, testEnvironmentOption in p1.testEnvironmentOptions do
			self.context[i] = testEnvironmentOption
		end
	end
	local Context = self.context
	self.global = Context
	Context.global = Context
	self.fakeTimers = JestFakeTimersModule.new()
	
	return self
end

function JestEnvironmentLuauModule:getVmContext()
	return self.context
end

function JestEnvironmentLuauModule:setup()
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve()
end

function JestEnvironmentLuauModule.teardown(p2)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p2 (copy)
		if p2.fakeTimers ~= nil then
			p2.fakeTimers:dispose()
		end
		p2.context = {}
		p2.fakeTimers = nil
	end)
end

return JestEnvironmentLuauModule