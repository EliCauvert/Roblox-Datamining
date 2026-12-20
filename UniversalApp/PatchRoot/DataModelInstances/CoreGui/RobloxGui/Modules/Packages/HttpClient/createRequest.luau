local Parent = script:FindFirstAncestor("HttpClient").Parent
local ResourcesModule = require(Parent.Resources)
local SignalsModule = require(Parent.Signals)
local CodecsModule = require(script.Parent.codecs)
local HttpClient = require(Parent.Host.createLogger)("HttpClient")
local CreateSignalFunction = SignalsModule.createSignal
local CreateResourceFunction = ResourcesModule.createResource

local function _(p1, p2)
	local Success, Result, Result3, Result4 = pcall(p1, p2)
	
	if Success then
		return Result, Result3, Result4
	else
		return nil, `decode error: {tostring(Result)}`, nil
	end
end

return function(p1)
	-- upvalues: CodecsModule (copy), CreateSignalFunction (copy), CreateResourceFunction (copy), HttpClient (copy)
	local AnalyticsFunction = p1.analytics
	local Encode = p1.encode or CodecsModule.encodeJson
	local Signal, Signal2 = CreateSignalFunction({ status = "pending" })
	local Headers = { Accept = "application/json" }
	
	if p1.headers then
		for i, header in p1.headers do
			Headers[i] = header
		end
	end
	return {
		state = Signal,
		dispose = CreateResourceFunction(function(Callback)
			-- upvalues: p1 (copy), Signal2 (copy), AnalyticsFunction (copy), HttpClient (upval), Encode (copy), Headers (copy)
			local Flag = false
			local NowResult = p1.now()
			
			local function settleFailed(Response)
				-- upvalues: Flag (ref), p1 (upval), NowResult (copy), Signal2 (upval), AnalyticsFunction (upval)
				if not Flag then
					Flag = true
					local ScaledNowResult = (p1.now() - NowResult) * 1000
					Signal2({
						status = "failed",
						error = `transport error: {Response.message}`,
						httpError = Response.httpError
					})
					AnalyticsFunction(p1.analyticsKey, p1.method, p1.url, nil, ScaledNowResult, "failed")
					
					return
				end
			end
			
			local function settleResponse(Response)
				-- upvalues: Flag (ref), p1 (upval), NowResult (copy), HttpClient (upval), Signal2 (upval), AnalyticsFunction (upval)
				if Flag then return end
				Flag = true
				local ScaledNowResult = (p1.now() - NowResult) * 1000
				
				if p1.statusCodeActions ~= nil then
					local StatusCodeAction = p1.statusCodeActions[Response.statusCode]
					
					if StatusCodeAction ~= nil then
						for _, value in StatusCodeAction do
							local Success1, Result1 = pcall(value, Response)
							
							if not Success1 then
								HttpClient.warning(`{p1.analyticsKey} status code action threw: {tostring(Result1)}`, { analyticsKey = p1.analyticsKey })
							end
						end
					end
				end
				local Success, Result, Result3, Result4 = pcall(p1.decode, Response)
				local Result2 = nil
				local ErrorCode = nil
				local DecodeName = nil
				
				if Success then
					Result2 = Result
					DecodeName = Result3
					ErrorCode = Result4
				else
					Result2 = nil
					DecodeName = `decode error: {tostring(Result)}`
					ErrorCode = nil
				end
				local Succeeded: string = if DecodeName == nil then "succeeded" else "failed"
				
				if DecodeName == nil then
					Signal2({
						status = "succeeded",
						result = Result2,
						response = Response
					})
				else
					Signal2({
						status = "failed",
						error = DecodeName,
						errorCode = ErrorCode,
						response = Response
					})
				end
				AnalyticsFunction(p1.analyticsKey, p1.method, p1.url, Response, ScaledNowResult, Succeeded)
			end
			
			local Success, Result = pcall(function()
				-- upvalues: p1 (upval), Encode (upval), Headers (upval), Flag (ref), settleResponse (copy), settleFailed (copy), Callback (copy)
				local Body = nil
				
				if p1.body ~= nil then
					local EncodeResult2
					Body, EncodeResult2 = Encode(p1.body)
					Headers["Content-Type"] = Headers["Content-Type"] or EncodeResult2
				end
				local RequestResult = p1.networkTransport.request({
					url = p1.url,
					method = p1.method,
					headers = Headers,
					body = Body,
					priority = p1.priority,
					timeoutMs = p1.timeoutMs,
					onMessage = if p1.onMessage then function(p2)
						-- upvalues: Flag (upval), p1 (upval)
						if not Flag then
							p1.onMessage(p2)
						end
					end else nil
				}, function(p2, Response)
					-- upvalues: settleResponse (upval), settleFailed (upval)
					if p2 then
						settleResponse(Response)
						
						return
					else
						settleFailed(Response)
					end
				end)
				Callback(function()
					-- upvalues: Flag (upval), RequestResult (copy)
					if not Flag then
						Flag = true
						RequestResult()
						
						return
					end
				end)
			end)
			
			if not Success then
				settleFailed({ message = tostring(Result) })
			end
		end)
	}
end