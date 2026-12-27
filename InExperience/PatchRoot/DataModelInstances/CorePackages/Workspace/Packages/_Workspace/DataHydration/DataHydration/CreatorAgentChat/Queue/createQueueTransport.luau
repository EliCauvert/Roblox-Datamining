local HttpService = game:GetService("HttpService")
local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local _ = require(script.Parent.Parent.types)
local _ = require(script.Parent.serverQueueStoreTypes)
local Effects = {}

local function readErrorReason(p1)
	-- upvalues: HttpService (copy)
	local Response = p1.response
	
	if p1.errorCode == nil or Response == nil then
		return nil
	end
	local ResponseBody = Response.responseBody
	
	if ResponseBody == nil or ResponseBody == "" then
		return nil
	end
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, if typeof(ResponseBody) == "buffer" then buffer.tostring(ResponseBody) else ResponseBody)
	
	if Success and typeof(Result) == "table" then
		local Error = Result.error
		local Data = if typeof(Error) == "table" then Error.data else nil
		local Reason = if typeof(Data) == "table" then Data.reason else nil
		
		return if typeof(Reason) == "string" then Reason else nil
	else
		return nil
	end
end

local function awaitHandle(p1, TimeoutSeconds, Callback, Callback2)
	-- upvalues: Effects (copy), readErrorReason (copy), SignalsModule (copy)
	local Flag = false
	local Callback1 = nil
	local t = {}
	
	local function _(p2)
		-- upvalues: Flag (ref), Callback1 (ref), Effects (upval), t (copy), Callback2 (copy)
		if Flag then return end
		Flag = true
		
		if Callback1 ~= nil then
			Callback1()
		end
		local Effect: () -> () = Effects[t]
		Effects[t] = nil
		
		if Effect ~= nil then
			Effect()
		end
		Callback2(p2)
	end
	
	local function check(StateResult): boolean
		-- upvalues: Flag (ref), Callback1 (ref), Effects (upval), t (copy), Callback2 (copy), readErrorReason (upval)
		if StateResult.status == "succeeded" then
			local config = { ok = true, result = StateResult.result }
			
			if not Flag then
				Flag = true
				
				if Callback1 ~= nil then
					Callback1()
				end
				local Effect: () -> () = Effects[t]
				Effects[t] = nil
				
				if Effect ~= nil then
					Effect()
				end
				Callback2(config)
			end
			return true
		else
			if StateResult.status ~= "failed" then
				return false
			end
			local config = {
				ok = false,
				errorCode = StateResult.errorCode,
				errorMessage = StateResult.error,
				errorReason = readErrorReason(StateResult)
			}
			
			if not Flag then
				Flag = true
				
				if Callback1 ~= nil then
					Callback1()
				end
				local Effect: () -> () = Effects[t]
				Effects[t] = nil
				
				if Effect ~= nil then
					Effect()
				end
				Callback2(config)
			end
			return true
		end
	end
	
	if check(p1.state(false)) then return end
	Callback1 = Callback(TimeoutSeconds, function()
		-- upvalues: Callback1 (ref), Flag (ref), Effects (upval), t (copy), Callback2 (copy)
		Callback1 = nil
		local config = { ok = false, errorMessage = "timeout" }
		
		if Flag then return end
		Flag = true
		
		if Callback1 ~= nil then
			Callback1()
		end
		local Effect: () -> () = Effects[t]
		Effects[t] = nil
		
		if Effect ~= nil then
			Effect()
		end
		Callback2(config)
	end)
	local Effect: () -> () = SignalsModule.createEffect(function(p2)
		-- upvalues: check (copy), p1 (copy)
		check(p1.state(p2))
	end)
	
	if Flag then
		Effect()
	else
		Effects[t] = Effect
	end
end

return function(p1, p2)
	-- upvalues: awaitHandle (copy)
	local TimeoutSeconds = p2.timeoutSeconds or 20
	local Delay = p2.delay or function(Delay, p3)
		local DelayedThread = task.delay(Delay, p3)
		
		return function()
			-- upvalues: DelayedThread (copy)
			pcall(task.cancel, DelayedThread)
		end
	end
	local config = { _roblox = { application = p2.application } }
	
	return {
		get = function(SinceVersion, Callback: (any) -> ())
			-- upvalues: p1 (copy), p2 (copy), config (copy), awaitHandle (upval), TimeoutSeconds (copy), Delay (copy)
			local Success, Result = pcall(p1.queueGet, {
				sessionId = p2.sessionId,
				sinceVersion = SinceVersion,
				_meta = config
			})
			
			if Success then
				awaitHandle(Result, TimeoutSeconds, Delay, Callback)
				
				return
			else
				Callback({ ok = false, errorMessage = tostring(Result) })
			end
		end,
		apply = function(Ops, Callback: (any) -> ())
			-- upvalues: p1 (copy), p2 (copy), config (copy), awaitHandle (upval), TimeoutSeconds (copy), Delay (copy)
			local Success, Result = pcall(p1.queueApply, { sessionId = p2.sessionId, ops = Ops, _meta = config })
			
			if Success then
				awaitHandle(Result, TimeoutSeconds, Delay, Callback)
				
				return
			else
				Callback({ ok = false, errorMessage = tostring(Result) })
			end
		end
	}
end