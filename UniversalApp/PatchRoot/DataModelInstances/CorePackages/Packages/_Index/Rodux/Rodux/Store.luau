local RunService = game:GetService("RunService")
local SignalModule = require(script.Parent.Signal)
local NoYieldModule = require(script.Parent.NoYield)
local _, Result = xpcall(function()
	return game:DefineFastFlag("RoduxWeakFlushConnection", false)
end, function(): boolean
	return true
end)
local config = {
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

local t = {}
local Store = {
	_flushEvent = RunService.Heartbeat,
	_weakFlushConnection = Result
}
Store.__index = Store

function Store.new(_reducer, _state, p1, p2, _devtools)
	-- upvalues: config (copy), SignalModule (copy), tracebackReporter (copy), Store (copy)
	assert(typeof(_reducer) == "function", "Bad argument #1 to Store.new, expected function.")
	assert(p1 == nil or typeof(p1) == "table", "Bad argument #3 to Store.new, expected nil or table.")
	assert(_devtools == nil or typeof(_devtools) == "table" and _devtools.__className == "Devtools", "Bad argument #5 to Store.new, expected nil or Devtools object.")
	
	if p1 ~= nil then
		for i = 1, #p1 do
			assert(typeof(p1[i]) == "function", ("Expected the middleware ('%s') at index %d to be a function."):format(tostring(p1[i]), i))
		end
	end
	local Store1 = {
		_source = string.match(debug.traceback(), "^.-\n(.-)\n"),
		_errorReporter = p2 or config,
		_isDispatching = false,
		_lastState = nil
	}
	Store1.changed = SignalModule.new(Store1)
	Store1._reducer = _reducer
	
	function Store1._flushHandler(p3)
		-- upvalues: Store1 (copy)
		Store1.changed:fire(p3, Store1._lastState)
	end
	
	if _devtools then
		Store1._devtools = _devtools
		_devtools:_hookIntoStore(Store1)
	end
	local config1 = { type = "@@INIT" }
	Store1._actionLog = { config1 }
	local Success, Result = xpcall(function()
		-- upvalues: Store1 (copy), _state (copy), config1 (copy)
		Store1._state = Store1._reducer(_state, config1)
	end, tracebackReporter)
	
	if not Success then
		Store1._errorReporter.reportReducerError(_state, config1, {
			message = "Caught error in reducer with init",
			thrownValue = Result
		})
		Store1._state = _state
	end
	Store1._lastState = Store1._state
	Store1._mutatedSinceFlush = false
	Store1._connections = {}
	setmetatable(Store1, Store)
	
	if Store._weakFlushConnection then
		local self = setmetatable({ store = Store1 }, { __mode = "v" })
		local Connection = nil
		Connection = Store1._flushEvent:Connect(function()
			-- upvalues: self (copy), Connection (ref)
			local Store = self.store
			
			if Store == nil then
				Connection:Disconnect()
				
				return
			else
				Store:flush()
			end
		end)
		table.insert(Store1._connections, Connection)
	else
		table.insert(Store1._connections, (Store1._flushEvent:Connect(function()
			-- upvalues: Store1 (copy)
			Store1:flush()
		end)))
	end
	if p1 then
		local DispatchFunction = Store1.dispatch
		
		local function v14(...)
			-- upvalues: DispatchFunction (copy), Store1 (copy)
			return DispatchFunction(Store1, ...)
		end
		
		for i1 = #p1, 1, -1 do
			v14 = p1[i1](v14, Store1)
		end
		function Store1:dispatch(...)
			-- upvalues: v14 (ref)
			return v14(...)
		end
	end
	return Store1
end

function Store:getState()
	if self._isDispatching then
		error(("You may not call store:getState() while the reducer is executing. The reducer (%s) has already received the state as an argument. Pass it down from the top reducer instead of reading it from the store."):format((tostring(self._reducer))))
	end
	return self._state
end

function Store:dispatch(p3)
	-- upvalues: Store (copy), t (copy)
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
		-- upvalues: self (copy), p3 (copy), Store (upval), t (upval)
		self._isDispatching = true
		self._state = self._reducer(self._state, p3)
		self._mutatedSinceFlush = true
		
		if Store._weakFlushConnection and self._connections ~= nil then
			t[self] = true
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

function Store:destruct()
	-- upvalues: t (copy)
	for _, connection in ipairs(self._connections) do
		connection:Disconnect()
	end
	self._connections = nil
	t[self] = nil
end

function Store:flush()
	-- upvalues: t (copy), NoYieldModule (copy), tracebackReporter (copy)
	if not self._mutatedSinceFlush then return end
	self._mutatedSinceFlush = false
	t[self] = nil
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

return Store