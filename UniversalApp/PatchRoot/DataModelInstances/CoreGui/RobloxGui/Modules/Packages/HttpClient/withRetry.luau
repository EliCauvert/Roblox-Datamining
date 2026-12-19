local RuntimeHostModule = require(script:FindFirstAncestor("HttpClient").Parent.Host.RuntimeHost)
local HttpClientErrorsModule = require(script.Parent.Generated.HttpClientErrors)
local config = { [408] = true, [503] = true, [504] = true }

local function _(p1: number, p2, p3)
	return (p2 + math.random() * (p3 - p2)) * math.pow(2, p1 - 1) / 1000
end

local _ = function(HttpError, p1): boolean
	return HttpError ~= nil and (HttpError ~= Enum.HttpError.OK and p1[HttpError] == true)
end

local _ = function(p1, p2, p3)
	if p3 ~= nil then
		local HttpError = p1.httpError
		
		if HttpError ~= nil and (HttpError ~= Enum.HttpError.OK and p3[HttpError] == true) then
			return true, nil
		end
	end
	if p2[p1.statusCode] then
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

local _ = function(p1, p2): boolean
	if p2 == nil then
		return true
	else
		local HttpError = p1.httpError
		
		return HttpError ~= nil and (HttpError ~= Enum.HttpError.OK and p2[HttpError] == true)
	end
end

return function(p1, p2, p3)
	-- upvalues: RuntimeHostModule (copy), config (copy), HttpClientErrorsModule (copy)
	local P12 = p3 or RuntimeHostModule.getRuntimeHost()
	local P11 = p2 or {}
	local MaxRetryCount = P11.maxRetryCount or 4
	local RetryJitterMinMs = P11.retryJitterMinMs or 0
	local RetryJitterMaxMs = P11.retryJitterMaxMs or 4000
	local RetryOnStatuses = P11.retryOnStatuses or config
	local RetryOnHttpErrors = P11.retryOnHttpErrors
	local RetryBudgetSec = P11.retryBudgetSec
	local DeadlineSec = P11.deadlineSec
	
	if MaxRetryCount < 0 then
		HttpClientErrorsModule.report("retryConfig", `withRetry: maxRetryCount must be >= 0, got {MaxRetryCount}; falling back to default`, { source = "withRetry" })
		MaxRetryCount = 4
	end
	if RetryJitterMaxMs <= RetryJitterMinMs then
		HttpClientErrorsModule.report("retryConfig", `withRetry: retryJitterMinMs ({RetryJitterMinMs}) must be < retryJitterMaxMs ({RetryJitterMaxMs}); falling back to default`, { source = "withRetry" })
		RetryJitterMinMs = 0
		RetryJitterMaxMs = 4000
	end
	if RetryBudgetSec ~= nil and RetryBudgetSec <= 0 then
		HttpClientErrorsModule.report("retryConfig", `withRetry: retryBudgetSec must be > 0, got {RetryBudgetSec}; ignoring the budget`, { source = "withRetry" })
		RetryBudgetSec = nil
	end
	if DeadlineSec ~= nil and DeadlineSec <= 0 then
		HttpClientErrorsModule.report("retryConfig", `withRetry: deadlineSec must be > 0, got {DeadlineSec}; ignoring the deadline`, { source = "withRetry" })
		DeadlineSec = nil
	end
	return {
		request = function(Tbl, Callback2)
			-- upvalues: P12 (copy), P11 (copy), p1 (copy), RetryJitterMinMs (ref), RetryJitterMaxMs (ref), RetryBudgetSec (ref), RetryOnStatuses (copy), RetryOnHttpErrors (copy), MaxRetryCount (ref), DeadlineSec (ref)
			local Count = 0
			local NowResult = P12.clock.now()
			local Flag = false
			local Callback: (() -> ())? = nil
			local Callback3: (() -> ())? = nil
			local Callback1: (() -> ())? = nil
			local _ = nil
			local Flag1 = false
			local OnMessageFunction = Tbl.onMessage
			
			local function _()
				-- upvalues: Callback1 (ref)
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
			end
			
			local Flag2 = false
			
			local _ = function(p4, p5)
				-- upvalues: Flag2 (ref), Callback1 (ref), Callback2 (copy)
				Flag2 = true
				
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
				Callback2(p4, p5)
			end
			
			local function handleMessage(p4)
				-- upvalues: Flag1 (ref), Callback1 (ref), OnMessageFunction (copy)
				if not Flag1 then
					Flag1 = true
					
					if Callback1 ~= nil then
						Callback1()
						Callback1 = nil
					end
				end
				OnMessageFunction(p4)
			end
			
			local function v28()
				-- upvalues: Flag (ref), Tbl (copy), OnMessageFunction (copy), handleMessage (copy), Count (ref), P11 (upval), p1 (upval), Callback (ref), Flag1 (ref), Flag2 (ref), Callback1 (ref), Callback2 (copy), RetryJitterMinMs (upval), RetryJitterMaxMs (upval), RetryBudgetSec (upval), P12 (upval), NowResult (copy), Callback3 (ref), v28 (ref), RetryOnStatuses (upval), RetryOnHttpErrors (upval), MaxRetryCount (upval)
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
					
					if P11.onRetry ~= nil then
						P11.onRetry(Count)
					end
				end
				local Flag3 = false
				local RequestResult = p1.request(Copy, function(p4, p5)
					-- upvalues: Flag3 (ref), Callback (upval), Flag (upval), Flag1 (upval), Flag2 (upval), Callback1 (upval), Callback2 (upval), Count (upval), RetryJitterMinMs (upval), RetryJitterMaxMs (upval), RetryBudgetSec (upval), P12 (upval), NowResult (upval), Callback3 (upval), v28 (upval), RetryOnStatuses (upval), RetryOnHttpErrors (upval), MaxRetryCount (upval)
					Flag3 = true
					Callback = nil
					
					if Flag then return end
					if Flag1 then
						Flag2 = true
						
						if Callback1 ~= nil then
							Callback1()
							Callback1 = nil
						end
						Callback2(p4, p5)
						
						return
					else
						local function retryLater(RandomValueRatio)
							-- upvalues: Count (upval), RetryJitterMinMs (upval), RetryJitterMaxMs (upval), RetryBudgetSec (upval), P12 (upval), NowResult (upval), p4 (copy), p5 (copy), Flag2 (upval), Callback1 (upval), Callback2 (upval), Callback3 (upval), v28 (upval), Flag (upval)
							Count += 1
							local RandomValueRatio1 = RandomValueRatio
							
							if not RandomValueRatio1 then
								local RetryJitterMinMs1 = RetryJitterMinMs
								RandomValueRatio1 = (RetryJitterMinMs1 + math.random() * (RetryJitterMaxMs - RetryJitterMinMs1)) * math.pow(2, Count - 1) / 1000
							end
							if RetryBudgetSec == nil or RetryBudgetSec > P12.clock.now() - NowResult + RandomValueRatio1 then
								Callback3 = P12.clock.delay(RandomValueRatio1, function()
									-- upvalues: Callback3 (upval), v28 (upval), Flag (upval), Flag2 (upval), Callback1 (upval), Callback2 (upval)
									Callback3 = nil
									local Success, Result = pcall(function(): string
										-- upvalues: v28 (upval)
										v28()
										
										return ""
									end)
									
									if not Success and not Flag and not Flag2 then
										Flag = true
										local config = { message = `retry attempt failed: {tostring(Result)}` }
										Flag2 = true
										
										if Callback1 ~= nil then
											Callback1()
											Callback1 = nil
										end
										Callback2(false, config)
									end
								end)
								
								return
							end
							Flag2 = true
							
							if Callback1 ~= nil then
								Callback1()
								Callback1 = nil
							end
							Callback2(p4, p5)
						end
						local Flag4 = nil
						local v1 = nil
						
						if p4 then
							repeat
								if RetryOnHttpErrors ~= nil then
									local HttpError = p5.httpError
									
									if HttpError ~= nil and (HttpError ~= Enum.HttpError.OK and RetryOnHttpErrors[HttpError] == true) then
										Flag4 = true
										v1 = nil
										break
									end
								end
								if RetryOnStatuses[p5.statusCode] then
									Flag4 = true
									v1 = nil
									break
								end
								if p5.statusCode == 429 and p5.headers ~= nil then
									local Number: number? = tonumber(p5.headers["retry-after"])
									
									if Number ~= nil and Number <= 16 then
										Flag4 = true
										v1 = Number
										break
									end
								end
								Flag4 = false
								v1 = nil
							until true
							if Flag4 and Count < MaxRetryCount then
								retryLater(v1)
								
								return
							end
							Flag2 = true
							
							if Callback1 ~= nil then
								Callback1()
								Callback1 = nil
							end
							Callback2(true, p5)
							
							return
						else
							if Count < MaxRetryCount then
								local v2 = nil
								if RetryOnHttpErrors == nil then
									v2 = true
								else
									local HttpError = p5.httpError
									v2 = HttpError ~= nil and (HttpError ~= Enum.HttpError.OK and RetryOnHttpErrors[HttpError] == true)
								end
								if v2 then
									retryLater(nil)
									
									return
								end
							end
							Flag2 = true
							
							if Callback1 ~= nil then
								Callback1()
								Callback1 = nil
							end
							Callback2(false, p5)
						end
					end
				end)
				
				if not Flag3 then
					Callback = RequestResult
				end
			end
			
			local _ = function()
				-- upvalues: Flag (ref), Callback3 (ref), Callback (ref)
				Flag = true
				
				if Callback3 ~= nil then
					Callback3()
					Callback3 = nil
				end
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end
			
			if DeadlineSec ~= nil then
				local DeadlineSec1 = DeadlineSec
				Callback1 = P12.clock.delay(DeadlineSec1, function()
					-- upvalues: Callback1 (ref), Flag (ref), Flag1 (ref), Callback3 (ref), Callback (ref), DeadlineSec1 (copy), Callback2 (copy)
					Callback1 = nil
					
					if Flag or Flag1 then return end
					Flag = true
					
					if Callback3 ~= nil then
						Callback3()
						Callback3 = nil
					end
					if Callback ~= nil then
						Callback()
						Callback = nil
					end
					Callback2(false, {
						message = `request exceeded its {DeadlineSec1}s deadline`
					})
				end)
			end
			v28()
			
			return function()
				-- upvalues: Flag (ref), Callback1 (ref), Callback3 (ref), Callback (ref)
				if Flag then return end
				if Callback1 ~= nil then
					Callback1()
					Callback1 = nil
				end
				Flag = true
				
				if Callback3 ~= nil then
					Callback3()
					Callback3 = nil
				end
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end
		end
	}
end