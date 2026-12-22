local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

local function toLowerKeyedHeaders(Headers)
	local t = {}
	
	if typeof(Headers) == "table" then
		for i, header in Headers do
			t[string.lower((tostring(i)))] = tostring(header)
		end
	end
	return t
end

local function toTiming(Stats)
	if typeof(Stats) == "table" then
		local function _(p1)
			-- upvalues: Stats (copy)
			local Stat = Stats[p1]
			
			return if typeof(Stat) == "number" then Stat else nil
		end
		
		local WasRequestRetried = Stats.WasRequestRetried
		local DurationInQueue = Stats.DurationInQueue
		local DurationInQueue1 = if typeof(DurationInQueue) == "number" then DurationInQueue else nil
		local DurationNameLookup = Stats.DurationNameLookup
		local DurationNameLookup1 = if typeof(DurationNameLookup) == "number" then DurationNameLookup else nil
		local DurationConnect = Stats.DurationConnect
		local DurationConnect1 = if typeof(DurationConnect) == "number" then DurationConnect else nil
		local DurationSSLHandshake = Stats.DurationSSLHandshake
		local DurationSSLHandshake1 = if typeof(DurationSSLHandshake) == "number" then DurationSSLHandshake else nil
		local DurationMakeRequest = Stats.DurationMakeRequest
		local DurationMakeRequest1 = if typeof(DurationMakeRequest) == "number" then DurationMakeRequest else nil
		local DurationReceiveResponse = Stats.DurationReceiveResponse
		local DurationReceiveResponse1 = if typeof(DurationReceiveResponse) == "number" then DurationReceiveResponse else nil
		local RoundTripTime = Stats.RoundTripTime
		
		return {
			queueSec = DurationInQueue1,
			nameLookupSec = DurationNameLookup1,
			connectSec = DurationConnect1,
			tlsHandshakeSec = DurationSSLHandshake1,
			sendSec = DurationMakeRequest1,
			receiveSec = DurationReceiveResponse1,
			roundTripSec = if typeof(RoundTripTime) == "number" then RoundTripTime else nil,
			isRetried = if typeof(WasRequestRetried) == "boolean" then WasRequestRetried else nil
		}
	else
		return nil
	end
end

return function()
	-- upvalues: HostFlagsModule (copy), Parent (copy), toLowerKeyedHeaders (copy), toTiming (copy)
	return {
		request = function(p1, Callback)
			-- upvalues: HostFlagsModule (upval), Parent (upval), toLowerKeyedHeaders (upval), toTiming (upval)
			local Headers = p1.headers
			
			if HostFlagsModule().FFlagHttpClientMrRouterHeaders then
				Headers = require(Parent.HttpClient.mrRouterHeaders).injectMrRouterHeaders(Headers)
			end
			local Flag = false
			local OnMessageFunction = p1.onMessage
			local RequestInternalResult = game:GetService("HttpService"):RequestInternal({
				Url = p1.url,
				Method = p1.method,
				Headers = Headers,
				Body = p1.body,
				Priority = p1.priority,
				Timeout = p1.timeoutMs,
				OnMessage = if OnMessageFunction then function(p2)
					-- upvalues: Flag (ref), OnMessageFunction (copy)
					if not Flag then
						OnMessageFunction(p2)
					end
				end else nil
			})
			RequestInternalResult:Start(function(p2, p3)
				-- upvalues: Flag (ref), Callback (copy), toLowerKeyedHeaders (upval), toTiming (upval)
				if Flag then return end
				Flag = true
				local IsTable = typeof(p3) == "table"
				local HttpError = if IsTable and typeof(p3.HttpError) == "EnumItem" then p3.HttpError else nil
				local StatusMessage = if IsTable and typeof(p3.StatusMessage) == "string" then p3.StatusMessage else nil
				
				if p2 and IsTable then
					local Number: number = tonumber(p3.StatusCode) or 0
					Callback({
						ok = Number >= 200 and Number < 300,
						status = Number,
						body = if typeof(p3.Body) == "string" then p3.Body else "",
						headers = toLowerKeyedHeaders(p3.Headers),
						timing = toTiming(p3.Stats),
						httpError = HttpError,
						statusMessage = StatusMessage
					})
					
					return
				else
					Callback({
						ok = false,
						status = 0,
						body = StatusMessage or "RequestInternal failed",
						headers = {},
						timing = if IsTable then toTiming(p3.Stats) else nil,
						httpError = HttpError,
						statusMessage = StatusMessage
					})
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), RequestInternalResult (copy)
				if not Flag then
					Flag = true
					pcall(function()
						-- upvalues: RequestInternalResult (upval)
						RequestInternalResult:Cancel()
					end)
					
					return
				end
			end
		end
	}
end