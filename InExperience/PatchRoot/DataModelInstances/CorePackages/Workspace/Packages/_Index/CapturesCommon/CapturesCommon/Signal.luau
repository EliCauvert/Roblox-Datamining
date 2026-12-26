-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ImmutableModule = require(script.Parent.Immutable)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Config = { _listeners = {} }
	setmetatable(Config, Module)
	
	return Config
end

function Module:connect(Callback)
	-- upvalues: ImmutableModule (copy)
	local Data = { isConnected = true, callback = Callback }
	self._listeners = ImmutableModule.Append(self._listeners, Data)
	
	return {
		Disconnect = function()
			-- upvalues: Data (copy), self (copy), ImmutableModule (upval)
			warn(string.format("Connection:Disconnect() has been deprecated, use Connection:disconnect()\n%s]", debug.traceback()))
			Data.isConnected = false
			self._listeners = ImmutableModule.RemoveValueFromList(self._listeners, Data)
		end,
		disconnect = function()
			-- upvalues: Data (copy), self (copy), ImmutableModule (upval)
			Data.isConnected = false
			self._listeners = ImmutableModule.RemoveValueFromList(self._listeners, Data)
		end
	}
end

function Module.fire(p1, ...)
	for _, Listener in ipairs(p1._listeners) do
		if Listener.isConnected then
			Listener.callback(...)
		end
	end
end

function Module:Connect(...)
	warn(string.format("Signal:Connect() has been deprecated, use Signal:connect()\n%s]", debug.traceback()))
	
	return self:connect(...)
end

function Module:Fire(...)
	warn(string.format("Signal:Fire() has been deprecated, use Signal:fire()\n%s]", debug.traceback()))
	self:fire(...)
end

return Module