-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CreateFakeSignalModule = require(script.Parent.createFakeSignal)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({
		VideoAnimationEnabled = false,
		AudioAnimationEnabled = false,
		_signals = {}
	}, Module))
end

function Module:GetPropertyChangedSignal(p1)
	-- upvalues: CreateFakeSignalModule (copy)
	if not self._signals[p1] then
		self._signals[p1] = CreateFakeSignalModule()
	end
	return self._signals[p1]
end

function Module:set(Key, p1)
	if self[Key] == p1 then return end
	self[Key] = p1
	local Signal = self._signals[Key]
	
	if Signal then
		Signal:Fire()
	end
end

function Module:getListenerCount(p1)
	local Signal = self._signals[p1]
	
	return if Signal then Signal:getListenerCount() else 0
end

return Module