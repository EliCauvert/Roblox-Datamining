-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ImmutableModule = require(script:FindFirstAncestor("MomentsCommon").Utils.Immutable)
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

return Module