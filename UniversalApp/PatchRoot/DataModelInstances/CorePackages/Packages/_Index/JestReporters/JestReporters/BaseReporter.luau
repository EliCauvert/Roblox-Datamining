local Parent = script.Parent
local Parent1 = Parent.Parent
local Object = require(Parent1.LuauPolyfill).Object
local _ = require(Parent1.JestTestResult)
local RemoveFunction = require(Parent1.JestUtil).remove
local _ = require(Parent.types)
local Writeable = require(Parent1.RobloxShared).Writeable
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy), Object (copy), Writeable (copy)
	local self = setmetatable({}, Module)
	self._process = Object.assign({}, {
		env = {},
		stdout = Writeable.new(),
		stderr = Writeable.new()
	}, p1 or {})
	
	return self
end

function Module:log(p1)
	self._process.stderr:write(p1)
end

function Module:onRunStart(_, _)
	-- upvalues: RemoveFunction (copy)
	RemoveFunction(self._process.stderr)
end

function Module:onTestCaseResult(_, _) end

function Module:onTestResult(_, _, _) end

function Module:onTestStart(_) end

function Module:onRunComplete(_, _) end

function Module:_setError(_error)
	self._error = _error
end

function Module:getLastError()
	return self._error
end

return { default = Module }