local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	local IsWatchMode = p1.isWatchMode
	self.state = { interrupted = false }
	self._isWatchMode = IsWatchMode
	
	return self
end

function Module:setState(List)
	for i, value in List do
		self.state[i] = value
	end
end

function Module:isInterrupted()
	return self.state.interrupted
end

function Module:isWatchMode()
	return self._isWatchMode
end

return { default = Module }