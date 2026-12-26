-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Console = require(script.Parent.Parent.Parent.Parent.Shared).console
local Module = {}
Module.__index = Module

function Module.new(_instance)
	-- upvalues: Module (copy)
	return (setmetatable({
		_status = "Disabled",
		_isResuming = false,
		_suspendedEventQueue = {},
		_connections = {},
		_listeners = {},
		_instance = _instance
	}, Module))
end

function Module:connectEvent(p1, p2)
	self:_connect(p1, self._instance[p1], p2)
end

function Module:connectPropertyChange(Text, p1)
	local Success, Result = pcall(self._instance.GetPropertyChangedSignal, self._instance, Text)
	
	if not Success then
		error(string.format("Cannot get changed signal on property %q: %s", tostring(Text), Result), 0)
	end
	self:_connect("Change." .. Text, Result, p1)
end

function Module:_connect(p1, Signal, p2)
	if p2 == nil then
		if self._connections[p1] ~= nil then
			self._connections[p1]:Disconnect()
			self._connections[p1] = nil
		end
		self._listeners[p1] = nil
	else
		if self._connections[p1] == nil then
			self._connections[p1] = Signal:Connect(function(...)
				-- upvalues: self (copy), p1 (copy)
				if self._status == "Enabled" then
					self._listeners[p1](self._instance, ...)
					
					return
				end
				if self._status == "Suspended" then
					table.insert(self._suspendedEventQueue, { p1, select("#", ...), ... })
				end
			end)
		end
		self._listeners[p1] = p2
	end
end

function Module:suspend()
	self._status = "Suspended"
end

function Module:resume()
	-- upvalues: Console (copy)
	if self._isResuming then return end
	self._isResuming = true
	
	for _, Value in self._suspendedEventQueue do
		local Listener = self._listeners[Value[1]]
		local A: number = Value[2]
		
		if Listener ~= nil then
			local Success, Result = coroutine.resume(coroutine.create(Listener), self._instance, unpack(Value, 3, 2 + A))
			
			if not Success then
				Console.warn("%s", Result)
			end
		end
	end
	self._isResuming = false
	self._status = "Enabled"
	table.clear(self._suspendedEventQueue)
end

return Module