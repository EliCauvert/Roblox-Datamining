local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self._writeFn = if p1 == nil or typeof(p1.write) ~= "function" then print else p1.write
	self.isTTY = false
	
	return self
end

function Module:write(p1)
	self._writeFn(p1)
end

return { Writeable = Module }