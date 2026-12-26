-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local MutedErrorFunction = require(script:FindFirstAncestor("HttpClient").Parent.Loggers).mutedError
local _ = require(script.Parent.types)
local Set = { [408] = true, [503] = true, [504] = true }

local function backoffSeconds(Count: number, RetryJitterMinMs, RetryJitterMaxMs) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	return (RetryJitterMinMs + math.random() * (RetryJitterMaxMs - RetryJitterMinMs)) * math.pow(2, Count - 1) / 1000
end

local function shouldRetry(p1, RetryOnStatuses, RetryOnHttpErrors)
	if p1.wasTransportFailure and RetryOnHttpErrors == nil then
		return true, nil
	end
	if RetryOnHttpErrors ~= nil and p1.httpError ~= nil and p1.httpError ~= Enum.HttpError.OK and RetryOnHttpErrors[p1.httpError] then
		return true, nil
	end
	if RetryOnStatuses[p1.statusCode] then
		return true, nil
	end
	if p1.statusCode == 429 and p1.headers ~= nil then
		local Number: number? = tonumber(p1.headers["retry-after"])
		
		if Number ~= nil and Number <= 16 then
			return true, Number
		end
	end
	return false, nil
end

return function(p1, p2)
	-- upvalues: Set (copy), MutedErrorFunction (copy), shouldRetry (copy), backoffSeconds (copy)
	local p3 = p2 or {}
	local MaxRetryCount = p3.maxRetryCount or 4
	local RetryJitterMinMs = p3.retryJitterMinMs or 0
	local RetryJitterMaxMs = p3.retryJitterMaxMs or 4000
	local RetryOnStatuses = p3.retryOnStatuses or Set
	local RetryOnHttpErrors = p3.retryOnHttpErrors
	local RetryBudgetSec = p3.retryBudgetSec
	
	if MaxRetryCount < 0 then
		MutedErrorFunction(`withRetry: maxRetryCount must be >= 0, got {MaxRetryCount}; falling back to default`)
		MaxRetryCount = 4
	end
	if RetryJitterMaxMs <= RetryJitterMinMs then
		MutedErrorFunction(`withRetry: retryJitterMinMs ({RetryJitterMinMs}) must be < retryJitterMaxMs ({RetryJitterMaxMs}); falling back to default`)
		RetryJitterMinMs = 0
		RetryJitterMaxMs = 4000
	end
	if RetryBudgetSec ~= nil and RetryBudgetSec <= 0 then
		MutedErrorFunction(`withRetry: retryBudgetSec must be > 0, got {RetryBudgetSec}; ignoring the budget`)
		RetryBudgetSec = nil
	end
	return {
		request = function(Tbl, Callback)
			-- upvalues: p3 (copy), p1 (copy), shouldRetry (upval), RetryOnStatuses (copy), RetryOnHttpErrors (copy), MaxRetryCount (ref), RetryJitterMinMs (ref), RetryJitterMaxMs (ref), RetryBudgetSec (ref), backoffSeconds (upval)
			local Count = 0
			local ClockTime = os.clock()
			local Flag = false
			local Flag1 = false
			local RequestResult = nil
			local DelayedThread = nil
			local _ = nil
			local OnMessageFunction = Tbl.onMessage
			
			local function handleMessage(p4)
				-- upvalues: Flag1 (ref), OnMessageFunction (copy)
				Flag1 = true
				OnMessageFunction(p4)
			end
			
			local function v20()
				-- upvalues: Flag (ref), Tbl (copy), OnMessageFunction (copy), handleMessage (copy), Count (ref), p3 (upval), RequestResult (ref), p1 (upval), Flag1 (ref), Callback (copy), shouldRetry (upval), RetryOnStatuses (upval), RetryOnHttpErrors (upval), MaxRetryCount (upval), RetryJitterMinMs (upval), RetryJitterMaxMs (upval), RetryBudgetSec (upval), ClockTime (copy), DelayedThread (ref), v20 (ref), backoffSeconds (upval)
				if Flag then return end
				local Copy = Tbl
				
				if OnMessageFunction ~= nil then
					Copy = table.clone(Tbl)
					Copy.onMessage = handleMessage
				end
				if Count > 0 then
					local Copy1 = if Tbl.headers then table.clone(Tbl.headers) else {}
					Copy1["X-Retry-Attempt"] = tostring(Count)
					
					if Copy == Tbl then
						Copy = table.clone(Tbl)
					end
					Copy.headers = Copy1
					
					if p3.onRetry ~= nil then
						p3.onRetry(Count)
					end
				end
				RequestResult = p1.request(Copy, function(p4, p5)
					-- upvalues: RequestResult (upval), Flag (upval), Flag1 (upval), Callback (upval), shouldRetry (upval), RetryOnStatuses (upval), RetryOnHttpErrors (upval), Count (upval), MaxRetryCount (upval), RetryJitterMinMs (upval), RetryJitterMaxMs (upval), RetryBudgetSec (upval), ClockTime (upval), DelayedThread (upval), v20 (upval), backoffSeconds (upval)
					RequestResult = nil
					
					if Flag then return end
					if Flag1 then
						Callback(p4, p5)
						
						return
					end
					local v1 = nil
					
					if p4 then
						local ShouldRetry, ShouldRetry2 = shouldRetry(p5, RetryOnStatuses, RetryOnHttpErrors)
						
						if ShouldRetry and Count < MaxRetryCount then
							v1 = ShouldRetry2
						else
							Callback(true, p5)
							
							return
						end
					elseif RetryOnHttpErrors ~= nil or MaxRetryCount <= Count then
						Callback(false, p5)
						
						return
					end
					Count += 1
					local Delay = v1
					
					if not Delay then
						local RetryJitterMinMs1 = RetryJitterMinMs
						Delay = backoffSeconds(Count, RetryJitterMinMs1, RetryJitterMaxMs)
					end
					if RetryBudgetSec ~= nil and ClockTime ~= nil and RetryBudgetSec <= os.clock() - ClockTime + Delay then
						Callback(p4, p5)
					else
						DelayedThread = task.delay(Delay, function()
							-- upvalues: DelayedThread (upval), v20 (upval)
							DelayedThread = nil
							v20()
						end)
					end
				end)
			end
			
			v20()
			
			return function()
				-- upvalues: Flag (ref), DelayedThread (ref), RequestResult (ref)
				if Flag then return end
				Flag = true
				
				if DelayedThread ~= nil then
					task.cancel(DelayedThread)
					DelayedThread = nil
				end
				if RequestResult ~= nil then
					RequestResult()
					RequestResult = nil
				end
			end
		end
	}
end