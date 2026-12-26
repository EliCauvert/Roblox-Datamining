-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Signal = require(script.Parent.Parent.AppCommonLib).Signal
local Module = {}
Module.__index = Module

local function defaultCompareFn(p1, p2): boolean
	return p1 == p2
end

function Module.new(_value, p1)
	-- upvalues: defaultCompareFn (copy), Signal (copy), Module (copy)
	return (setmetatable({
		_isEqual = if p1 then p1 else defaultCompareFn,
		_value = _value,
		_changeSignal = Signal.new()
	}, Module))
end

function Module:get()
	return self._value
end

function Module:set(_value)
	if not self._isEqual(self._value, _value) then
		self._value = _value
		self._changeSignal:fire(_value)
	end
end

function Module:connect(Callback: (any) -> (), Enabled)
	local ChangeSignalConnection = self._changeSignal:connect(Callback)
	
	if Enabled == true then
		Callback(self._value)
	end
	return ChangeSignalConnection
end

function Module:__tostring(): string
	return "ObservableValue(" .. tostring(self._value) .. ")"
end

return Module