local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local InstanceofFunction = LuauPolyfillModule.instanceof
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.JestReporters)
local _ = require(Parent.JestTestResult)
local _ = require(script.Parent.types)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self._reporters = {}
	
	return self
end

function Module:register(p1)
	table.insert(self._reporters, p1)
end

function Module:unregister(p1)
	-- upvalues: Array (copy), InstanceofFunction (copy)
	self._reporters = Array.filter(self._reporters, function(p2): boolean
		-- upvalues: InstanceofFunction (upval), p1 (copy)
		return not InstanceofFunction(p2, p1)
	end)
end

function Module.onTestFileResult(p1, p2, p3, p4)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p1 (copy), PromiseModule (upval), p2 (copy), p3 (copy), p4 (copy)
		for _, reporter in p1._reporters do
			if reporter.onTestFileResult ~= nil then
				PromiseModule.resolve(reporter.onTestFileResult(reporter, p2, p3, p4)):expect()
			elseif reporter.onTestResult ~= nil then
				PromiseModule.resolve(reporter.onTestResult(reporter, p2, p3, p4)):expect()
			end
		end
		p3.coverage = nil
		p3.console = nil
	end)
end

function Module.onTestFileStart(p5, p6)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p5 (copy), PromiseModule (upval), p6 (copy)
		for _, reporter in p5._reporters do
			if reporter.onTestFileStart ~= nil then
				PromiseModule.resolve(reporter.onTestFileStart(reporter, p6)):expect()
			elseif reporter.onTestStart ~= nil then
				PromiseModule.resolve(reporter.onTestStart(reporter, p6)):expect()
			end
		end
	end)
end

function Module.onRunStart(p7, p8, p9)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p7 (copy), PromiseModule (upval), p8 (copy), p9 (copy)
		for _, reporter in p7._reporters do
			if reporter.onRunStart ~= nil then
				PromiseModule.resolve(reporter:onRunStart(p8, p9)):expect()
			end
		end
	end)
end

function Module.onTestCaseResult(p10, p11, p12)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p10 (copy), PromiseModule (upval), p11 (copy), p12 (copy)
		for _, reporter in p10._reporters do
			if reporter.onTestCaseResult ~= nil then
				PromiseModule.resolve(reporter.onTestCaseResult(reporter, p11, p12)):expect()
			end
		end
	end)
end

function Module.onRunComplete(p13, p14, p15)
	-- upvalues: PromiseModule (copy)
	return PromiseModule.resolve():andThen(function()
		-- upvalues: p13 (copy), PromiseModule (upval), p14 (copy), p15 (copy)
		for _, reporter in p13._reporters do
			if reporter.onRunComplete ~= nil then
				PromiseModule.resolve(reporter:onRunComplete(p14, p15)):expect()
			end
		end
	end)
end

function Module.getErrors(p16)
	-- upvalues: Array (copy)
	local LastErrors = {}
	
	for _, reporter in p16._reporters do
		local LastError = if reporter.getLastError == nil then nil else reporter:getLastError()
		
		if LastError ~= nil then
			table.insert(LastErrors, LastError)
		end
	end
	return (Array.from(LastErrors))
end

function Module:hasErrors(): boolean
	return #self:getErrors() ~= 0
end

return { default = Module }