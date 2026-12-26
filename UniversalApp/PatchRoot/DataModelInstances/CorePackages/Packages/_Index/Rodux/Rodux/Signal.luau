-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Dev = _G.__DEV__
local _, Result = xpcall(function()
	return game:DefineFastFlag("RoduxRemoveConnectTraceback", false)
end, function(): boolean
	return true
end)

local function immutableAppend(Listeners, ...)
	local T = {}
	local CountListeners = #Listeners
	
	for i = 1, CountListeners do
		T[i] = Listeners[i]
	end
	for i = 1, select("#", ...) do
		T[CountListeners + i] = select(i, ...)
	end
	return T
end

local function immutableRemoveValue(Listeners, p1)
	local List = {}
	
	for i = 1, #Listeners do
		if Listeners[i] ~= p1 then
			table.insert(List, Listeners[i])
		end
	end
	return List
end

local Module = {}
Module.__index = Module

function Module.new(_store)
	-- upvalues: Module (copy)
	local Data = { _listeners = {}, _store = _store }
	setmetatable(Data, Module)
	
	return Data
end

function Module:connect(Callback)
	-- upvalues: Result (copy), Dev (copy), immutableAppend (copy), immutableRemoveValue (copy)
	if typeof(Callback) ~= "function" then
		error("Expected the listener to be a function.")
	end
	if self._store and self._store._isDispatching then
		error("You may not call store.changed:connect() while the reducer is executing. If you would like to be notified after the store has been updated, subscribe from a component and invoke store:getState() in the callback to access the latest state. ")
	end
	local Data = {
		disconnected = false,
		connectTraceback = nil,
		disconnectTraceback = nil,
		callback = Callback
	}
	
	if not Result or Dev then
		Data.connectTraceback = debug.traceback()
	end
	self._listeners = immutableAppend(self._listeners, Data)
	
	return {
		disconnect = function()
			-- upvalues: Data (copy), self (copy), Result (upval), Dev (upval), immutableRemoveValue (upval)
			if Data.disconnected then
				error(("Listener connected at: \n%s\nwas already disconnected at: \n%s\n"):format(tostring(Data.connectTraceback), (tostring(Data.disconnectTraceback))))
			end
			if self._store and self._store._isDispatching then
				error("You may not unsubscribe from a store listener while the reducer is executing.")
			end
			if not Result or Dev then
				Data.disconnectTraceback = debug.traceback()
			end
			Data.disconnected = true
			self._listeners = immutableRemoveValue(self._listeners, Data)
		end
	}
end

function Module.fire(p2, ...)
	for _, Listener in ipairs(p2._listeners) do
		if not Listener.disconnected then
			Listener.callback(...)
		end
	end
end

return Module