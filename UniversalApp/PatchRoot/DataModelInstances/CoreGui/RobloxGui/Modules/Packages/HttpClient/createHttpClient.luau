local GetRuntimeHostFunction = require(script:FindFirstAncestor("HttpClient").Parent.Host.RuntimeHost).getRuntimeHost
local CodecsModule = require(script.Parent.codecs)
local CreateRequestModule = require(script.Parent.createRequest)
local AsPromiseModule = require(script.Parent.asPromise)
local ReachabilityModule = require(script.Parent.Reachability)
local WithCsrfRetryModule = require(script.Parent.withCsrfRetry)
local WithRetryModule = require(script.Parent.withRetry)

local function v6(p1, p2, p3, p4, p5, p6)
	require(script.Parent.HttpClientAnalytics).defaultAnalytics(p1, p2, p3, p4, p5, p6)
end

local function _(p1)
	-- upvalues: ReachabilityModule (copy)
	local Transport = p1.transport
	
	return {
		request = function(p2, Callback)
			-- upvalues: Transport (copy), ReachabilityModule (upval), p1 (copy)
			local Body = p2.body
			
			if typeof(Body) == "buffer" then
				Body = buffer.tostring(Body)
			end
			return Transport.request({
				method = p2.method,
				url = p2.url,
				headers = p2.headers,
				body = Body,
				onMessage = p2.onMessage,
				priority = p2.priority,
				timeoutMs = p2.timeoutMs
			}, function(p3)
				-- upvalues: Callback (copy), ReachabilityModule (upval), p1 (upval)
				if not p3.ok and p3.status == 0 then
					Callback(false, {
						message = if p3.body == "" then "request failed" else p3.body,
						httpError = p3.httpError
					})
					
					return
				end
				ReachabilityModule.notify(p1)
				local Headers = {}
				
				for i, header in p3.headers do
					Headers[string.lower(i)] = header
				end
				Callback(true, {
					statusCode = p3.status,
					headers = Headers,
					responseBody = p3.body,
					timing = p3.timing,
					httpError = p3.httpError,
					statusMessage = p3.statusMessage
				})
			end)
		end
	}
end

local function asBuffer(ResponseBody)
	return if typeof(ResponseBody) == "buffer" then ResponseBody else buffer.fromstring(ResponseBody or "")
end

local _ = function(p2)
	-- upvalues: CodecsModule (copy), asBuffer (copy)
	return function(p3)
		-- upvalues: CodecsModule (upval), p2 (copy), asBuffer (upval)
		if not CodecsModule.isSuccess(p3.statusCode) then
			local JsonEnvelopeFailureResult, JsonEnvelopeFailureResult2 = CodecsModule.jsonEnvelopeFailure(p3)
			
			return nil, JsonEnvelopeFailureResult or `http {p3.statusCode}`, JsonEnvelopeFailureResult2 or p3.statusCode
		elseif CodecsModule.isJsonResponse(p3) then
			return nil, `http {p3.statusCode}: response is JSON, not Protobuf`, p3.statusCode
		else
			return p2(asBuffer(p3.responseBody)), nil, nil
		end
	end
end

return function(p2)
	-- upvalues: GetRuntimeHostFunction (copy), WithCsrfRetryModule (copy), ReachabilityModule (copy), WithRetryModule (copy), CodecsModule (copy), asBuffer (copy), CreateRequestModule (copy), v6 (copy), AsPromiseModule (copy)
	local P12 = p2 or {}
	local Host = P12.host or GetRuntimeHostFunction()
	local Transport = Host.transport
	local WithCsrfRetryModuleResult = WithCsrfRetryModule({
		request = function(p3, Callback)
			-- upvalues: Transport (copy), ReachabilityModule (upval), Host (copy)
			local Body = p3.body
			
			if typeof(Body) == "buffer" then
				Body = buffer.tostring(Body)
			end
			return Transport.request({
				method = p3.method,
				url = p3.url,
				headers = p3.headers,
				body = Body,
				onMessage = p3.onMessage,
				priority = p3.priority,
				timeoutMs = p3.timeoutMs
			}, function(p4)
				-- upvalues: Callback (copy), ReachabilityModule (upval), Host (upval)
				if not p4.ok and p4.status == 0 then
					Callback(false, {
						message = if p4.body == "" then "request failed" else p4.body,
						httpError = p4.httpError
					})
					
					return
				end
				ReachabilityModule.notify(Host)
				local Headers = {}
				
				for i, header in p4.headers do
					Headers[string.lower(i)] = header
				end
				Callback(true, {
					statusCode = p4.status,
					headers = Headers,
					responseBody = p4.body,
					timing = p4.timing,
					httpError = p4.httpError,
					statusMessage = p4.statusMessage
				})
			end)
		end
	})
	local WithRetryModuleResult = WithRetryModule(WithCsrfRetryModuleResult, nil, Host)
	local StatusCodeActions = P12.statusCodeActions
	
	local function _(p4)
		-- upvalues: WithRetryModule (upval), WithCsrfRetryModuleResult (copy), Host (copy), WithRetryModuleResult (copy)
		local Network = p4.network
		
		return if typeof(p4.retry) == "table" then WithRetryModule(Network or WithCsrfRetryModuleResult, p4.retry, Host) elseif Network == nil then if p4.retry == false then WithCsrfRetryModuleResult else WithRetryModuleResult else Network
	end
	
	local _ = function(List)
		-- upvalues: StatusCodeActions (copy)
		if StatusCodeActions == nil then
			return List
		end
		local Copy = table.clone(StatusCodeActions)
		
		if List ~= nil then
			for i, value in List do
				Copy[i] = value
			end
		end
		return Copy
	end
	
	return {
		fetch = function(p4)
			-- upvalues: CodecsModule (upval), asBuffer (upval), CreateRequestModule (upval), WithRetryModule (upval), WithCsrfRetryModuleResult (copy), Host (copy), WithRetryModuleResult (copy), v6 (upval), StatusCodeActions (copy)
			local XProtobuf = if (p4.requestEncoding or "json") == "protobuf" then CodecsModule.encodeRaw("application/x-protobuf") else nil
			
			if (p4.responseEncoding or "json") == "protobuf" then
				local DecodeFunction = p4.decode
				
				local function DecodeJsonResult(p5)
					-- upvalues: CodecsModule (upval), DecodeFunction (copy), asBuffer (upval)
					if not CodecsModule.isSuccess(p5.statusCode) then
						local JsonEnvelopeFailureResult, JsonEnvelopeFailureResult2 = CodecsModule.jsonEnvelopeFailure(p5)
						
						return nil, JsonEnvelopeFailureResult or `http {p5.statusCode}`, JsonEnvelopeFailureResult2 or p5.statusCode
					elseif CodecsModule.isJsonResponse(p5) then
						return nil, `http {p5.statusCode}: response is JSON, not Protobuf`, p5.statusCode
					else
						return DecodeFunction(asBuffer(p5.responseBody)), nil, nil
					end
				end
			else
				local DecodeJsonResult: (any) -> any = CodecsModule.decodeJson(p4.decode)
			end
			local Network = p4.network
			local config = {
				networkTransport = if typeof(p4.retry) == "table" then WithRetryModule(Network or WithCsrfRetryModuleResult, p4.retry, Host) elseif Network == nil then if p4.retry == false then WithCsrfRetryModuleResult else WithRetryModuleResult else Network,
				method = p4.method,
				url = p4.url,
				body = p4.body,
				headers = p4.headers,
				encode = XProtobuf,
				decode = DecodeJsonResult,
				analyticsKey = p4.analyticsKey,
				analytics = p4.analytics or v6
			}
			local StatusCodeActions1 = p4.statusCodeActions
			local StatusCodeActions2 = nil
			
			if StatusCodeActions == nil then
				StatusCodeActions2 = StatusCodeActions1
			else
				local Copy = table.clone(StatusCodeActions)
				
				if StatusCodeActions1 ~= nil then
					for i, value in StatusCodeActions1 do
						Copy[i] = value
					end
				end
				StatusCodeActions2 = Copy
			end
			config.statusCodeActions = StatusCodeActions2
			config.now = Host.clock.now
			config.onMessage = p4.onMessage
			config.priority = p4.priority
			config.timeoutMs = p4.timeoutMs
			
			return CreateRequestModule(config)
		end,
		asPromise = AsPromiseModule,
		withRetry = function(p5, p6)
			-- upvalues: WithRetryModule (upval), Host (copy)
			return WithRetryModule(p5, p6, Host)
		end,
		network = WithCsrfRetryModuleResult
	}
end