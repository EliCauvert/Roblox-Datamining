-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent
local Signal = require(Parent.Parent.AppCommonLib).Signal
local _ = require(Parent.Types)
local Module = {}
Module.__index = Module

function Module.new(_value)
	-- upvalues: Signal (copy), Module (copy)
	return (setmetatable({ _value = _value, _changeSignal = Signal.new() }, Module))
end

function Module:get()
	return self._value
end

function Module:set(_value)
	if self._value ~= _value then
		self._value = _value
		self._changeSignal:fire(_value)
	end
end

function Module:signal()
	return self._changeSignal
end

function Module:connect(Callback: (any) -> (), Enabled)
	local ChangeSignalConnection = self._changeSignal:connect(Callback)
	
	if Enabled == true then
		Callback(self._value)
	end
	return ChangeSignalConnection
end

return Module