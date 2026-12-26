-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local HttpService = game:GetService("HttpService")
local FFlagRoCaptchaTraceModule = require(script.Parent.FFlagRoCaptchaTrace)
local Set = { chunk = true, summary = true }

local function defaultIsPlayer(Player: Player)
	return typeof(Player) == "Instance" and Player:IsA("Player")
end

local function defaultGetUserId(Player)
	return Player.UserId
end

local function defaultGenerateGuid()
	-- upvalues: HttpService (copy)
	return HttpService:GenerateGUID(false)
end

local function defaultWarn(p1)
	warn(p1)
end

local function isSuccess(A: number): boolean --[[ Line: 89 | Recovered 2 calls inlined by the compiler ]]
	return A ~= nil and (A >= 200 and A < 300)
end

local function isRetryable(A: number): boolean --[[ Line: 94 | Recovered 1 call inlined by the compiler ]]
	return A == nil or (A == 429 or A >= 500)
end

local function describeFailure(p1, p2): string
	if p2 then
		return "timeout"
	elseif p1 then
		return string.format("HTTP %d", p1)
	else
		return "no response"
	end
end

local function isInteger(A: number): boolean
	return type(A) == "number" and (A > -math.huge and A < math.huge) and A % 1 == 0
end

local function validateChunk(p1)
	-- upvalues: Set (copy)
	if type(p1) ~= "table" then
		return nil, "bad_chunk"
	end
	local Kind = p1.kind
	
	if type(Kind) ~= "string" or not Set[Kind] then
		return nil, "bad_chunk"
	end
	local Index: number = p1.index
	
	if type(Index) == "number" and (type(Index) == "number" and (Index > -math.huge and (Index < math.huge and Index % 1 == 0)) and not (Index < 0) and not (Index > 40)) then
		local Format = p1.format
		
		if type(Format) ~= "string" or Format == "" then
			return nil, "bad_chunk"
		end
		local Version: number = p1.version
		
		if type(Version) == "number" and (type(Version) == "number" and (Version > -math.huge and (Version < math.huge and Version % 1 == 0))) then
			local Payload = p1.payload
			
			if type(Payload) ~= "string" or Payload == "" then
				return nil, "bad_chunk"
			elseif #Payload > 16384 then
				return nil, "too_large"
			elseif utf8.len(Payload) == nil then
				return nil, "bad_chunk"
			else
				return {
					kind = Kind,
					index = Index,
					format = Format,
					version = Version,
					payload = Payload
				}, nil
			end
		else
			return nil, "bad_chunk"
		end
	else
		return nil, "bad_chunk"
	end
end

return {
	mount = function(p1)
		-- upvalues: FFlagRoCaptchaTraceModule (copy), defaultGenerateGuid (copy), defaultWarn (copy), defaultIsPlayer (copy), defaultGetUserId (copy), validateChunk (copy), HttpService (copy), isSuccess (copy), isRetryable (copy)
		if FFlagRoCaptchaTraceModule then
			local GenerateGuid = p1.generateGuid or defaultGenerateGuid
			local Delay = p1.delay or task.delay
			local Cancel = p1.cancel or task.cancel
			local Wait = p1.wait or task.wait
			local Warn1 = p1.warn or defaultWarn
			local IsPlayer = p1.isPlayer or defaultIsPlayer
			local GetUserId = p1.getUserId or defaultGetUserId
			local T = {}
			local Count = 0
			
			local function hold(p2)
				-- upvalues: Count (ref)
				p2.holds += 1
				Count += 1
			end
			
			local function release(p2)
				-- upvalues: Count (ref)
				p2.holds -= 1
				Count -= 1
			end
			
			local function sleep(p2)
				-- upvalues: Delay (copy)
				local CurrentThread = coroutine.running()
				Delay(p2, function()
					-- upvalues: CurrentThread (copy)
					task.spawn(CurrentThread)
				end)
				coroutine.yield()
			end
			
			local function postOnce(p2, Json)
				-- upvalues: Count (ref), p1 (copy), Delay (copy), Cancel (copy)
				local Flag = false
				local v1 = nil
				local Flag1 = false
				local CurrentThread = coroutine.running()
				
				local function finish(p3, p4)
					-- upvalues: Flag (ref), v1 (ref), Flag1 (ref), CurrentThread (copy)
					if Flag then return end
					Flag = true
					v1 = p3
					Flag1 = p4
					
					if coroutine.status(CurrentThread) == "suspended" then
						task.spawn(CurrentThread)
					end
				end
				
				p2.holds += 1
				Count += 1
				task.spawn(function()
					-- upvalues: p1 (upval), Json (copy), p2 (copy), Count (upval), Flag (ref), v1 (ref), Flag1 (ref), CurrentThread (copy)
					local Success, Result = pcall(p1.postTrace, p1.traceUrl, Json)
					p2.holds -= 1
					Count -= 1
					local Result1 = if Success then Result else nil
					
					if Flag then return end
					Flag = true
					v1 = Result1
					Flag1 = false
					
					if coroutine.status(CurrentThread) == "suspended" then
						task.spawn(CurrentThread)
					end
				end)
				
				if not Flag then
					local DelayResult = Delay(10, function()
						-- upvalues: Flag (ref), v1 (ref), Flag1 (ref), CurrentThread (copy)
						if Flag then return end
						Flag = true
						v1 = nil
						Flag1 = true
						
						if coroutine.status(CurrentThread) == "suspended" then
							task.spawn(CurrentThread)
						end
					end)
					coroutine.yield()
					
					if DelayResult and coroutine.status(DelayResult) == "suspended" then
						Cancel(DelayResult)
					end
				end
				return v1, Flag1
			end
			
			local function startSession(Key, ChallengeId)
				-- upvalues: T (copy), GetUserId (copy), GenerateGuid (copy)
				if T[Key] == nil then
					T[Key] = {
						uploadCount = 0,
						attemptCount = 0,
						holds = 0,
						ending = false,
						challengeId = ChallengeId,
						userId = GetUserId(Key),
						recordingId = GenerateGuid()
					}
				end
			end
			
			local function endSession(p2)
				-- upvalues: T (copy), Delay (copy)
				local Entry = T[p2]
				
				if Entry and not Entry.ending then
					Entry.ending = true
					Delay(30, function()
						-- upvalues: T (upval), p2 (copy), Entry (copy)
						if T[p2] == Entry then
							T[p2] = nil
						end
					end)
				end
			end
			
			local function onInvoke(p2, p3)
				-- upvalues: IsPlayer (copy), T (copy), validateChunk (upval), HttpService (upval), p1 (copy), Count (ref), postOnce (copy), Delay (copy), Warn1 (copy), isSuccess (upval), isRetryable (upval)
				if not IsPlayer(p2) then
					return { ok = false, reason = "no_session" }
				end
				local Entry = T[p2]
				
				if not Entry then
					return { ok = false, reason = "no_session" }
				end
				local ValidateChunkResult, ValidateChunkResult2 = validateChunk(p3)
				
				if not ValidateChunkResult then
					return { ok = false, reason = ValidateChunkResult2 }
				end
				if Entry.holds > 0 then
					return { ok = false, reason = "busy" }
				end
				if Entry.uploadCount >= 41 or Entry.attemptCount >= 82 then
					return { ok = false, reason = "rate_limited" }
				end
				local CountPayload = #ValidateChunkResult.payload
				local Json = HttpService:JSONEncode({
					challengeId = Entry.challengeId,
					userId = Entry.userId,
					recordingId = Entry.recordingId,
					jobId = p1.getJobId(),
					placeId = p1.getPlaceId(),
					kind = ValidateChunkResult.kind,
					index = ValidateChunkResult.index,
					format = ValidateChunkResult.format,
					version = ValidateChunkResult.version,
					payload = ValidateChunkResult.payload
				})
				Entry.holds += 1
				Count += 1
				local Count1 = 0
				local Reason = "http_error"
				local PostOnceResult = nil
				local PostOnceResult2 = nil
				repeat
					Count1 += 1
					Entry.attemptCount += 1
					PostOnceResult, PostOnceResult2 = postOnce(Entry, Json)
					local A: number = if Entry.ending then 1 else 2
					if isSuccess(PostOnceResult) or not (isRetryable(PostOnceResult) and not (A <= Count1)) then break end
					if Entry.attemptCount >= 82 then
						Reason = "rate_limited"
						break
					end
					local CurrentThread = coroutine.running()
					Delay(2 + math.random() * 0.5, function()
						-- upvalues: CurrentThread (copy)
						task.spawn(CurrentThread)
					end)
					coroutine.yield()
				until Entry.ending
				Entry.holds -= 1
				Count -= 1
				
				if isSuccess(PostOnceResult) then
					Entry.uploadCount += 1
					
					return { ok = true }
				else
					Warn1((string.format("[RoCaptcha] trace failed: reason=%s last=%s attempts=%d bytes=%d", Reason, if PostOnceResult2 then "timeout" elseif PostOnceResult then string.format("HTTP %d", PostOnceResult) else "no response", Count1, CountPayload)))
					
					return { ok = false, reason = Reason }
				end
			end
			
			p1.bindToClose(function()
				-- upvalues: Count (ref), Wait (copy)
				while Count > 0 do
					Wait()
				end
			end)
			local RoCaptchaTrace = Instance.new("BindableFunction")
			RoCaptchaTrace.Name = "RoCaptchaTrace"
			RoCaptchaTrace.OnInvoke = onInvoke
			RoCaptchaTrace.Parent = p1.ServerStorage
			
			return { startSession = startSession, endSession = endSession }
		else
			return nil
		end
	end
}