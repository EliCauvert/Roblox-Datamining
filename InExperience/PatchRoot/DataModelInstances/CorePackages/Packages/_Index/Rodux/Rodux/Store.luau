-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local RunService = game:GetService("RunService")
local SignalModule = require(script.Parent.Signal)
local NoYieldModule = require(script.Parent.NoYield)
local _, Result = xpcall(function()
	return game:DefineFastFlag("RoduxWeakFlushConnection", false)
end, function(): boolean
	return true
end)
local Methods = {
	reportReducerError = function(_, _, p1)
		error(string.format("Received error: %s\n\n%s", p1.message, p1.thrownValue))
	end,
	reportUpdateError = function(_, _, _, p1)
		error(string.format("Received error: %s\n\n%s", p1.message, p1.thrownValue))
	end
}

local function tracebackReporter(Err)
	return debug.traceback((tostring(Err)))
end

local T = {}
local Module = {
	_flushEvent = RunService.Heartbeat,
	_weakFlushConnection = Result
}
Module.__index = Module

function Module.new(_reducer, _state, p1, p2, _devtools)
	-- upvalues: Methods (copy), SignalModule (copy), tracebackReporter (copy), Module (copy)
	assert(typeof(_reducer) == "function", "Bad argument #1 to Store.new, expected function.")
	assert(p1 == nil or typeof(p1) == "table", "Bad argument #3 to Store.new, expected nil or table.")
	assert(_devtools == nil or typeof(_devtools) == "table" and _devtools.__className == "Devtools", "Bad argument #5 to Store.new, expected nil or Devtools object.")
	
	if p1 ~= nil then
		for i = 1, #p1 do
			assert(typeof(p1[i]) == "function", ("Expected the middleware ('%s') at index %d to be a function."):format(tostring(p1[i]), i))
		end
	end
	local Store = {
		_source = string.match(debug.traceback(), "^.-\n(.-)\n"),
		_errorReporter = p2 or Methods,
		_isDispatching = false,
		_lastState = nil
	}
	Store.changed = SignalModule.new(Store)
	Store._reducer = _reducer
	
	function Store._flushHandler(p3)
		-- upvalues: Store (copy)
		Store.changed:fire(p3, Store._lastState)
	end
	
	if _devtools then
		Store._devtools = _devtools
		_devtools:_hookIntoStore(Store)
	end
	local InitInfo = { type = "@@INIT" }
	Store._actionLog = { InitInfo }
	local Success, Result = xpcall(function()
		-- upvalues: Store (copy), _state (copy), InitInfo (copy)
		Store._state = Store._reducer(_state, InitInfo)
	end, tracebackReporter)
	
	if not Success then
		Store._errorReporter.reportReducerError(_state, InitInfo, {
			message = "Caught error in reducer with init",
			thrownValue = Result
		})
		Store._state = _state
	end
	Store._lastState = Store._state
	Store._mutatedSinceFlush = false
	Store._connections = {}
	setmetatable(Store, Module)
	
	if Module._weakFlushConnection then
		local Meta = setmetatable({ store = Store }, { __mode = "v" })
		local Connection = nil
		Connection = Store._flushEvent:Connect(function()
			-- upvalues: Meta (copy), Connection (ref)
			local Store = Meta.store
			
			if Store == nil then
				Connection:Disconnect()
			else
				Store:flush()
			end
		end)
		table.insert(Store._connections, Connection)
	else
		local Connections = Store._connections
		local FlushEventConnection = Store._flushEvent:Connect(function()
			-- upvalues: Store (copy)
			Store:flush()
		end)
		table.insert(Connections, FlushEventConnection)
	end
	if p1 then
		local DispatchFunction = Store.dispatch
		
		local function v16(...)
			-- upvalues: DispatchFunction (copy), Store (copy)
			return DispatchFunction(Store, ...)
		end
		
		for i = #p1, 1, -1 do
			v16 = p1[i](v16, Store)
		end
		function Store:dispatch(...)
			-- upvalues: v16 (ref)
			return v16(...)
		end
	end
	return Store
end

function Module:getState()
	if self._isDispatching then
		error(("You may not call store:getState() while the reducer is executing. The reducer (%s) has already received the state as an argument. Pass it down from the top reducer instead of reading it from the store."):format((tostring(self._reducer))))
	end
	return self._state
end

function Module:dispatch(p3)
	-- upvalues: Module (copy), T (copy)
	if typeof(p3) ~= "table" then
		error(("Actions must be tables. Use custom middleware for %q actions."):format((typeof(p3))), 2)
	end
	if p3.type == nil then
		error("Actions may not have an undefined 'type' property. " .. "Have you misspelled a constant? \n" .. tostring(p3), 2)
	end
	if self._isDispatching then
		error("Reducers may not dispatch actions.")
	end
	local Success, Result = pcall(function()
		-- upvalues: self (copy), p3 (copy), Module (upval), T (upval)
		self._isDispatching = true
		self._state = self._reducer(self._state, p3)
		self._mutatedSinceFlush = true
		
		if Module._weakFlushConnection and self._connections ~= nil then
			T[self] = true
		end
	end)
	self._isDispatching = false
	
	if not Success then
		self._errorReporter.reportReducerError(self._state, p3, {
			message = "Caught error in reducer",
			thrownValue = Result
		})
	end
	if #self._actionLog == 3 then
		table.remove(self._actionLog, 1)
	end
	table.insert(self._actionLog, p3)
end

function Module:destruct()
	-- upvalues: T (copy)
	for _, Connection in ipairs(self._connections) do
		Connection:Disconnect()
	end
	self._connections = nil
	T[self] = nil
end

function Module:flush()
	-- upvalues: T (copy), NoYieldModule (copy), tracebackReporter (copy)
	if not self._mutatedSinceFlush then return end
	self._mutatedSinceFlush = false
	T[self] = nil
	local State = self._state
	local Success, Result = xpcall(function()
		-- upvalues: NoYieldModule (upval), self (copy), State (copy)
		NoYieldModule(self._flushHandler, State)
	end, tracebackReporter)
	
	if not Success then
		self._errorReporter.reportUpdateError(self._lastState, State, self._actionLog, {
			message = "Caught error flushing store updates",
			thrownValue = Result
		})
	end
	self._lastState = State
end

return Module