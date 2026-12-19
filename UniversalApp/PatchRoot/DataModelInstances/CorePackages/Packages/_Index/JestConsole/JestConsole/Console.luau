local Parent = script.Parent
local FormatFunction = require(Parent.helpers).format
local _ = require(Parent.Parent.RobloxShared)
local Module = {}
Module.__index = Module

function Module.new(Stdout, Stderr, p1)
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	local P2 = p1 or {}
	
	if typeof(Stdout.write) == "function" then
		P2.stdout = Stdout
		P2.stderr = Stderr
	end
	if P2.stderr == nil then
		P2.stderr = P2.stdout
	end
	if P2.stdout == nil or typeof(P2.stdout.write) ~= "function" then
		error("stdout must have a write method")
	end
	if P2.stderr == nil or typeof(P2.stderr.write) ~= "function" then
		error("stderr must have a write method")
	end
	self._stdout = P2.stdout
	self._stderr = P2.stderr
	
	return self
end

function Module._write(p1, p2, p3)
	(if p2 == "stdout" then p1._stdout else p1._stderr):write(p3)
end

function Module:log(...)
	-- upvalues: FormatFunction (copy)
	self:_write("stdout", FormatFunction(...))
end

function Module:error(...)
	-- upvalues: FormatFunction (copy)
	self:_write("stderr", FormatFunction(...))
end

return { default = Module }