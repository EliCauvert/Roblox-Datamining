-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local function pack(...)
	return select("#", ...), { ... }
end

local function wpcallPacked(Callback, ...)
	-- upvalues: pack (copy)
	local PackResult, PackResult2 = pack(...)
	local PackResult1, PackResult2_1 = pack(xpcall(function()
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		return Callback(unpack(PackResult2, 1, PackResult))
	end, debug.traceback))
	
	return PackResult1, PackResult2_1
end

local function createAdvancer(p1, p2, p3)
	-- upvalues: wpcallPacked (copy)
	return function(...)
		-- upvalues: wpcallPacked (upval), p1 (copy), p2 (copy), p3 (copy)
		local v1, v2 = wpcallPacked(p1, ...)
		
		if v2[1] then
			p2(unpack(v2, 2, v1))
		else
			p3(unpack(v2, 2, v1))
		end
	end
end

local function isEmpty(QueuedReject): boolean --[[ Line: 61 | Recovered 1 call inlined by the compiler ]]
	return next(QueuedReject) == nil
end

local Module = {}
Module.__index = Module
Module.Status = {
	Started = "Started",
	Resolved = "Resolved",
	Rejected = "Rejected"
}

function Module.new(p1)
	-- upvalues: Module (copy), wpcallPacked (copy)
	local Data = {
		_type = "Promise",
		_values = nil,
		_valuesLength = -1,
		_unhandledRejection = false,
		_source = debug.traceback(),
		_status = Module.Status.Started,
		_queuedResolve = {},
		_queuedReject = {}
	}
	setmetatable(Data, Module)
	
	local function reject(...)
		-- upvalues: Data (copy)
		Data:_reject(...)
	end
	
	local _, WpcallPackedResult2 = wpcallPacked(p1, function(...)
		-- upvalues: Data (copy)
		Data:_resolve(...)
	end, reject)
	local WpcallPackedResultEntry = WpcallPackedResult2[2]
	
	if not WpcallPackedResult2[1] and Data._status == Module.Status.Started then
		reject(WpcallPackedResultEntry)
	end
	return Data
end

function Module.resolve(p1)
	-- upvalues: Module (copy)
	return Module.new(function(Callback: (any) -> ())
		-- upvalues: p1 (copy)
		Callback(p1)
	end)
end

function Module.reject(p1)
	-- upvalues: Module (copy)
	return Module.new(function(_, Callback: (any) -> ())
		-- upvalues: p1 (copy)
		Callback(p1)
	end)
end

function Module.all(...)
	-- upvalues: Module (copy)
	local Promises = { ... }
	
	if type(Promises[1]) == "table" and Promises[1]._type ~= "Promise" then
		Promises = Promises[1]
	end
	return Module.new(function(Callback: (any) -> (), Callback1)
		-- upvalues: Promises (ref), Module (upval)
		local Flag = false
		local T = {}
		local Count = 0
		local Count1 = 0
		
		for _ in pairs(Promises) do
			Count1 += 1
		end
		local function promiseCompleted(Key, p1) --[[ Line: 184 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag (ref), T (copy), Count (ref), Count1 (ref), Callback (copy)
			if Flag then return end
			T[Key] = p1
			Count += 1
			
			if Count == Count1 then
				Callback(T)
				Flag = true
			end
		end
		
		if Count1 == 0 then
			Callback(T)
			Flag = true
			
			return
		end
		for i, Promis in pairs(Promises) do
			if Promis._status == Module.Status.Started then
				Promis:andThen(function(Result)
					-- upvalues: i (copy), Flag (ref), T (copy), Count (ref), Count1 (ref), Callback (copy)
					if Flag then return end
					T[i] = Result
					Count += 1
					
					if Count == Count1 then
						Callback(T)
						Flag = true
					end
				end):catch(function(Err)
					-- upvalues: Flag (ref), Callback1 (copy)
					Flag = true
					Callback1(Err)
				end)
			elseif Promis._status == Module.Status.Resolved then
				local Unpacked = unpack(Promis._values)
				promiseCompleted(i, Unpacked)
			else
				Promis:catch(function(_)
					-- upvalues: Flag (ref), Callback1 (copy), Promis (copy)
					Flag = true
					Callback1(unpack(Promis._values))
				end)
			end
		end
	end)
end

function Module:is(): boolean
	return type(self) == "table" and self._type == "Promise"
end

function Module.promisify(p1)
	-- upvalues: Module (copy)
	return function(...)
		-- upvalues: Module (upval), p1 (copy)
		local List = { ... }
		local Selected = select("#", ...)
		
		return Module.new(function(Callback, Callback1)
			-- upvalues: p1 (upval), List (copy), Selected (copy)
			spawn(function()
				-- upvalues: p1 (upval), List (upval), Selected (upval), Callback (copy), Callback1 (copy)
				local Success, Result = pcall(p1, unpack(List, 1, Selected))
				
				if Success then
					Callback(Result)
				else
					Callback1(Result)
				end
			end)
		end)
	end
end

function Module:getStatus()
	return self._status
end

function Module:andThen(p1, p2)
	-- upvalues: Module (copy), wpcallPacked (copy)
	self._unhandledRejection = false
	
	return Module.new(function(Callback2, Callback3)
		-- upvalues: p1 (copy), wpcallPacked (upval), p2 (copy), self (copy), Module (upval)
		local Callback: (any) -> () = if p1 then function(...)
			-- upvalues: wpcallPacked (upval), p1 (copy), Callback2 (copy), Callback3 (copy)
			local v1, v2 = wpcallPacked(p1, ...)
			
			if v2[1] then
				Callback2(unpack(v2, 2, v1))
			else
				Callback3(unpack(v2, 2, v1))
			end
		end else Callback2
		local Callback1: (any) -> () = if p2 then function(...)
			-- upvalues: wpcallPacked (upval), p2 (copy), Callback2 (copy), Callback3 (copy)
			local v1, v2 = wpcallPacked(p2, ...)
			
			if v2[1] then
				Callback2(unpack(v2, 2, v1))
			else
				Callback3(unpack(v2, 2, v1))
			end
		end else Callback3
		
		if self._status == Module.Status.Started then
			table.insert(self._queuedResolve, Callback)
			table.insert(self._queuedReject, Callback1)
			
			return
		end
		if self._status == Module.Status.Resolved then
			Callback(unpack(self._values, 1, self._valuesLength))
			
			return
		end
		if self._status == Module.Status.Rejected then
			Callback1(unpack(self._values, 1, self._valuesLength))
		end
	end)
end

function Module:catch(p1)
	return self:andThen(nil, p1)
end

function Module:await()
	-- upvalues: Module (copy)
	self._unhandledRejection = false
	
	if self._status == Module.Status.Started then
		local List = nil
		local Selected = nil
		local BindableEvent = Instance.new("BindableEvent")
		self:andThen(function(...)
			-- upvalues: List (ref), Selected (ref), BindableEvent (copy)
			List = { ... }
			Selected = select("#", ...)
			BindableEvent:Fire(true)
		end, function(...)
			-- upvalues: List (ref), Selected (ref), BindableEvent (copy)
			List = { ... }
			Selected = select("#", ...)
			BindableEvent:Fire(false)
		end)
		local WaitResult = BindableEvent.Event:Wait()
		BindableEvent:Destroy()
		
		return WaitResult, unpack(List, 1, Selected)
	elseif self._status == Module.Status.Resolved then
		return true, unpack(self._values, 1, self._valuesLength)
	elseif self._status ~= Module.Status.Rejected then
		return
	end
	return false, unpack(self._values, 1, self._valuesLength)
end

function Module:_resolve(...)
	-- upvalues: Module (copy)
	if self._status ~= Module.Status.Started then return end
	local Selected: number = select("#", ...)
	
	if Module.is((...)) then
		if Selected > 1 then
			warn((("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s"):format(self._source)))
		end;
		(...):andThen(function(...)
			-- upvalues: self (copy)
			self:_resolve(...)
		end, function(...)
			-- upvalues: self (copy)
			self:_reject(...)
		end)
	else
		self._status = Module.Status.Resolved
		self._values = { ... }
		self._valuesLength = Selected
		
		for _, Value in ipairs(self._queuedResolve) do
			Value(...)
		end
	end
end

function Module:_reject(...)
	-- upvalues: Module (copy), isEmpty (copy)
	if self._status ~= Module.Status.Started then return end
	self._status = Module.Status.Rejected
	self._values = { ... }
	self._valuesLength = select("#", ...)
	
	if isEmpty(self._queuedReject) then
		self._unhandledRejection = true
		local Text = tostring((...))
		spawn(function()
			-- upvalues: self (copy), Text (copy)
			if self._unhandledRejection then
				warn((("Unhandled promise rejection:\n\n%s\n\n%s"):format(Text, self._source)))
			end
		end)
		
		return
	end
	for _, Value in ipairs(self._queuedReject) do
		Value(...)
	end
end

return Module