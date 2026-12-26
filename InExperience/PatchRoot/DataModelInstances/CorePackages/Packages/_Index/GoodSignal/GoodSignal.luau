-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Thread = nil

local function acquireRunnerThreadAndCallEventHandler(Callback: (any) -> (), ...)
	-- upvalues: Thread (ref)
	local Thread1 = Thread
	Thread = nil
	Callback(...)
	Thread = Thread1
end

local function runEventHandlerInFreeThread()
	-- upvalues: acquireRunnerThreadAndCallEventHandler (copy)
	while true do
		acquireRunnerThreadAndCallEventHandler(coroutine.yield())
	end
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(_signal, _fn)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		_connected = true,
		_next = false,
		_signal = _signal,
		_fn = _fn
	}, Module1))
end

function Module1:Disconnect()
	self._connected = false
	
	if self._signal._handlerListHead == self then
		self._signal._handlerListHead = self._next
		
		return
	end
	local HandlerListHead1 = self._signal._handlerListHead
	while HandlerListHead1 and HandlerListHead1._next ~= self do
		HandlerListHead1 = HandlerListHead1._next
	end
	if HandlerListHead1 then
		HandlerListHead1._next = self._next
	end
end

setmetatable(Module1, {
	__index = function(_, p1)
		error(("Attempt to get Connection::%s (not a valid member)"):format((tostring(p1))), 2)
	end,
	__newindex = function(_, p1)
		error(("Attempt to set Connection::%s (not a valid member)"):format((tostring(p1))), 2)
	end
})
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _handlerListHead = false }, Module))
end

function Module:Connect(Fn)
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new(self, Fn)
	
	if self._handlerListHead then
		NewModule._next = self._handlerListHead
		self._handlerListHead = NewModule
		
		return NewModule
	else
		self._handlerListHead = NewModule
		
		return NewModule
	end
end

function Module:DisconnectAll()
	self._handlerListHead = false
end

function Module:Fire(...)
	-- upvalues: Thread (ref), runEventHandlerInFreeThread (copy)
	local HandlerListHead = self._handlerListHead
	while HandlerListHead do
		if HandlerListHead._connected then
			if not Thread then
				Thread = coroutine.create(runEventHandlerInFreeThread)
				coroutine.resume(Thread)
			end
			task.spawn(Thread, HandlerListHead._fn, ...)
		end
		HandlerListHead = HandlerListHead._next
	end
end

function Module:Wait()
	local CurrentThread = coroutine.running()
	local Connection = nil
	Connection = self:Connect(function(...)
		-- upvalues: Connection (ref), CurrentThread (copy)
		Connection:Disconnect()
		task.spawn(CurrentThread, ...)
	end)
	
	return coroutine.yield()
end

function Module:Once(Callback)
	local Connection = nil
	Connection = self:Connect(function(...)
		-- upvalues: Connection (ref), Callback (copy)
		if Connection._connected then
			Connection:Disconnect()
		end
		Callback(...)
	end)
	
	return Connection
end

setmetatable(Module, {
	__index = function(_, p1)
		error(("Attempt to get Signal::%s (not a valid member)"):format((tostring(p1))), 2)
	end,
	__newindex = function(_, p1)
		error(("Attempt to set Signal::%s (not a valid member)"):format((tostring(p1))), 2)
	end
})

return Module