-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local Module = {}
Module.__index = Module

function Module.new(_maxSize: number)
	-- upvalues: Module (copy)
	assert(_maxSize, "Cannot initialize CircularBuffer with nil")
	assert(_maxSize > 0, "Cannot initialize CircularBuffer to size < 1")
	local T = {}
	setmetatable(T, Module)
	T._data = {}
	T._backIndex = 0
	T._maxSize = _maxSize
	
	return T
end

function Module:reset()
	self._data = {}
	self._backIndex = 0
end

function Module:getSize(): number
	return #self._data
end

function Module:getMaxSize()
	return self._maxSize
end

function Module:setSize(_maxSize: number)
	assert(_maxSize, "Cannot set CircularBuffer with nil")
	assert(_maxSize > 0, "Cannot set CircularBuffer to size < 1")
	
	if _maxSize == self._maxSize then return end
	local IteratorResult = self:iterator()
	local Key = IteratorResult:next()
	local _data = {}
	local _backIndex = 0
	while Key and _backIndex < _maxSize do
		local NewBackIndex = _backIndex + 1
		_data[NewBackIndex] = { entry = Key }
		
		if _data[_backIndex] then
			_data[_backIndex]._next = _data[NewBackIndex]
		end
		_backIndex = NewBackIndex
		Key = IteratorResult:next()
	end
	self._data = _data
	self._backIndex = _backIndex
	self._maxSize = _maxSize
end

function Module:getFrontIndex(): number
	local NewBackIndex = self._backIndex + 1
	
	return if self._data[NewBackIndex] then NewBackIndex else 1
end

function Module:front()
	local FrontIndex = self:getFrontIndex()
	
	return if self._data[FrontIndex] then self._data[FrontIndex].entry else nil
end

function Module.back(p1)
	return if p1._data[p1._backIndex] then p1._data[p1._backIndex].entry else nil
end

function Module:iterator()
	return {
		data = self._data[self:getFrontIndex()],
		next = function(p1)
			local Data = p1.data
			
			if Data then
				p1.data = p1.data._next
			end
			return Data and Data.entry
		end
	}
end

function Module:getData()
	return self._data
end

if GetFFlagVoiceDebugConsoleV2Module() then
	function Module:clone()
		-- upvalues: Module (copy)
		local NewModule = Module.new(self._maxSize)
		local _data = {}
		
		for i, Entry in self._data do
			_data[i] = { entry = Entry.entry }
		end
		for i1, Entry1 in self._data do
			if Entry1._next then
				_data[i1]._next = _data[i1 % self._maxSize + 1]
			end
		end
		NewModule._data = _data
		NewModule._backIndex = self._backIndex
		
		return NewModule
	end
end
function Module:at(p1)
	assert(p1, "Cannot index CircularBuffer with nil")
	local NewFrontIndex = (self:getFrontIndex() + p1 - 2) % self._maxSize + 1
	
	return if self._data[NewFrontIndex] then self._data[NewFrontIndex].entry else nil
end

function Module:reverseAt(p1)
	local NewBackIndex = (self._backIndex - p1) % self._maxSize + 1
	
	return if self._data[NewBackIndex] then self._data[NewBackIndex].entry else nil
end

function Module:push_back(Entry)
	local BackIndex: number = self._backIndex
	local NewBackIndex = self._backIndex + 1
	
	if self._maxSize < NewBackIndex then
		NewBackIndex = 1
	end
	local Entry1 = self._data[NewBackIndex]
	self._data[NewBackIndex] = { entry = Entry }
	
	if BackIndex > 0 then
		self._data[BackIndex]._next = self._data[NewBackIndex]
		
		if Entry1 then
			Entry1._next = nil
		end
	end
	self._backIndex = NewBackIndex
	
	return Entry1 and Entry1.entry
end

return Module