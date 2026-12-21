local Parent = script:FindFirstAncestor("HttpClient").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local CreateHttpClientModule = require(Parent.HttpClient.createHttpClient)
local HttpClientTelemetryModule = require(Parent.HttpClient.Generated.HttpClientTelemetry)
local ObserveReachableModule = require(Parent.HttpClient.observeReachable)
local InjectMrRouterHeadersFunction = require(Parent.HttpClient.mrRouterHeaders).injectMrRouterHeaders
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function json(Status: number, Input, p1)
	return {
		ok = Status >= 200 and Status < 300,
		status = Status,
		body = game:GetService("HttpService"):JSONEncode(Input),
		headers = p1 or {}
	}
end

local function setup(StatusCodeActions)
	-- upvalues: Callback (copy), json (copy), CreateHttpClientModule (copy)
	local CallbackResult = Callback()
	local List = {}
	local List1 = {}
	CallbackResult.respond(function(p1)
		-- upvalues: List (copy), List1 (copy), json (upval)
		table.insert(List, p1)
		local Entry = List1[1]
		
		if Entry then
			table.remove(List1, 1)
			
			return Entry
		else
			return (json(200, {}))
		end
	end)
	
	return CallbackResult, CreateHttpClientModule({
		host = CallbackResult,
		statusCodeActions = StatusCodeActions
	}), List, List1
end

local function identity(p1)
	return p1
end

local function reportedErrors(p1)
	local Arguments = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

DescribeFunction("createHttpClient", function()
	-- upvalues: ItFunction (copy), Callback (copy), json (copy), CreateHttpClientModule (copy), identity (copy), ExpectFunction (copy)
	ItFunction("sends through the runtime host's transport when no host is passed", function()
		-- upvalues: Callback (upval), json (upval), CreateHttpClientModule (upval), identity (upval), ExpectFunction (upval)
		local List = {}
		Callback().respond(function(p2)
			-- upvalues: List (copy), json (upval)
			table.insert(List, p2.url)
			
			return (json(200, {}))
		end)
		CreateHttpClientModule().fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity
		})
		ExpectFunction(List).toEqual({ "u" })
	end)
end)
DescribeFunction("fetch request building", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), identity (copy), json (copy)
	ItFunction("settles as failed, and sends nothing, when the body cannot be encoded", function()
		-- upvalues: setup (upval), ExpectFunction (upval), identity (upval)
		local _, SetupResult2, SetupResult3 = setup()
		local FetchResult = nil
		local Body = {}
		Body.self = Body
		ExpectFunction(function()
			-- upvalues: FetchResult (ref), SetupResult2 (copy), Body (copy), identity (upval)
			FetchResult = SetupResult2.fetch({
				method = "POST",
				url = "https://apis.roblox.com/x",
				analyticsKey = "x",
				body = Body,
				decode = identity
			})
		end).never.toThrow()
		ExpectFunction(FetchResult).never.toBeNil()
		ExpectFunction(FetchResult.state().status).toBe("failed")
		ExpectFunction(#SetupResult3).toBe(0)
	end)
	ItFunction("JSON-encodes the body, defaults Accept and lets caller headers win", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			body = { count = 1 },
			headers = { Accept = "text/plain", ["X-Custom"] = "1" },
			decode = identity
		})
		ExpectFunction(SetupResult3[1].method).toBe("POST")
		ExpectFunction(SetupResult3[1].url).toBe("https://apis.roblox.com/x")
		ExpectFunction(SetupResult3[1].body).toBe("{\"count\":1}")
		ExpectFunction(SetupResult3[1].headers).toEqual({
			Accept = "text/plain",
			["X-Custom"] = "1",
			["Content-Type"] = "application/json"
		})
	end)
	ItFunction("sends protobuf bodies verbatim and hands the decoder a buffer", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, { ok = true, status = 200, body = "pong", headers = {} })
		local FetchResult = SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/pb",
			analyticsKey = "pb",
			body = "ping",
			requestEncoding = "protobuf",
			responseEncoding = "protobuf",
			decode = function(Buf): string
				return buffer.tostring(Buf)
			end
		})
		ExpectFunction(SetupResult3[1].body).toBe("ping")
		ExpectFunction((SetupResult3[1].headers or {})["Content-Type"]).toBe("application/x-protobuf")
		ExpectFunction(FetchResult.state(false).result).toBe("pong")
	end)
	ItFunction("reads the JSON error envelopes of a failed Protobuf request", function()
		-- upvalues: setup (upval), json (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(400, { errors = { { code = 3, message = "bad name" } } })))
		table.insert(SetupResult4, (json(503, { code = 14, message = "unavailable" })))
		
		local function send()
			-- upvalues: SetupResult2 (copy)
			return SetupResult2.fetch({
				method = "POST",
				url = "https://apis.roblox.com/pb",
				analyticsKey = "pb",
				body = "ping",
				retry = false,
				requestEncoding = "protobuf",
				responseEncoding = "protobuf",
				decode = function(Buf): string
					return buffer.tostring(Buf)
				end
			}).state(false)
		end
		
		local SendResult = send()
		ExpectFunction(SendResult.status).toBe("failed")
		ExpectFunction(SendResult.error).toBe("api error 3: bad name")
		ExpectFunction(SendResult.errorCode).toBe(3)
		local SendResult1 = send()
		ExpectFunction(SendResult1.error).toBe("api error 14: unavailable")
		ExpectFunction(SendResult1.errorCode).toBe(14)
	end)
	ItFunction("keeps http N for a failed Protobuf request without a JSON envelope", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, {
			ok = false,
			status = 500,
			body = "\0\1binary",
			headers = {}
		})
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "pb",
			retry = false,
			responseEncoding = "protobuf",
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.error).toBe("http 500")
		ExpectFunction(StateResult.errorCode).toBe(500)
	end)
	ItFunction("fails a 2xx JSON body of a Protobuf request, never feeding it to the Protobuf decoder", function()
		-- upvalues: setup (upval), json (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		local Flag = false
		table.insert(SetupResult4, (json(200, { name = "Ada" }, { ["Content-Type"] = "application/json" })))
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "pb",
			retry = false,
			responseEncoding = "protobuf",
			decode = function(_)
				-- upvalues: Flag (ref)
				Flag = true
				
				return nil
			end
		}).state(false)
		ExpectFunction(StateResult.status).toBe("failed")
		ExpectFunction(StateResult.error).toBe("http 200: response is JSON, not Protobuf")
		ExpectFunction(StateResult.errorCode).toBe(200)
		ExpectFunction(Flag).toBe(false)
	end)
	ItFunction("keeps http N for a failed Protobuf request whose JSON body is not an error envelope", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(502, { foo = 1 }, { ["Content-Type"] = "application/json" })))
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "pb",
			retry = false,
			responseEncoding = "protobuf",
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.error).toBe("http 502")
		ExpectFunction(StateResult.errorCode).toBe(502)
	end)
	ItFunction("still decodes a 2xx application/x-protobuf body", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, {
			ok = true,
			status = 200,
			body = "pong",
			headers = { ["Content-Type"] = "application/x-protobuf" }
		})
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "pb",
			retry = false,
			responseEncoding = "protobuf",
			decode = function(Buf): string
				return buffer.tostring(Buf)
			end
		}).state(false)
		ExpectFunction(StateResult.status).toBe("succeeded")
		ExpectFunction(StateResult.result).toBe("pong")
	end)
end)
DescribeFunction("fetch decoding", function()
	-- upvalues: ItFunction (copy), setup (copy), json (copy), ExpectFunction (copy), identity (copy)
	ItFunction("succeeds with the decoded result", function()
		-- upvalues: setup (upval), json (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(200, { name = "Ada" })))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = function(p2)
				return p2.name
			end
		})
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
		ExpectFunction(FetchResult.state(false).result).toBe("Ada")
	end)
	ItFunction("fails a 2xx response whose non-empty body is not JSON", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, {
			ok = true,
			status = 200,
			body = "<html>proxy error</html>",
			headers = {}
		})
		ExpectFunction(SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		}).state(false).status).toBe("failed")
	end)
	ItFunction("fails with the gRPC envelope code and message, even on a 200", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(200, { code = 7, message = "denied" })))
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.status).toBe("failed")
		ExpectFunction(StateResult.error).toBe("api error 7: denied")
		ExpectFunction(StateResult.errorCode).toBe(7)
	end)
	ItFunction("reads the roblox-web envelope code and message", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(400, { errors = { { code = 3, message = "bad name" } } })))
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.error).toBe("api error 3: bad name")
		ExpectFunction(StateResult.errorCode).toBe(3)
	end)
	ItFunction("falls back to the HTTP status for non-envelope failures", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, { ok = false, status = 500, body = "boom", headers = {} })
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.error).toBe("http 500: boom")
		ExpectFunction(StateResult.errorCode).toBe(500)
	end)
	ItFunction("treats a 304 with no body as success, decoding nil", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, { ok = false, status = 304, body = "", headers = {} })
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.status).toBe("succeeded")
		ExpectFunction(StateResult.result).toBeNil()
	end)
	ItFunction("falls back to the HTTP status for a failure without either envelope", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, { ok = false, status = 500, body = "boom", headers = {} })
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.error).toBe("http 500: boom")
		ExpectFunction(StateResult.errorCode).toBe(500)
	end)
	ItFunction("reports a transport failure (status 0) as a transport error without a response", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, { ok = false, status = 0, body = "offline", headers = {} })
		local StateResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		}).state(false)
		ExpectFunction(StateResult.status).toBe("failed")
		ExpectFunction(StateResult.error).toBe("transport error: offline")
		ExpectFunction(StateResult.response).toBeNil()
	end)
end)
DescribeFunction("retry", function()
	-- upvalues: identity (copy), ItFunction (copy), setup (copy), json (copy), ExpectFunction (copy)
	local function _(p2, Retry)
		-- upvalues: identity (upval)
		return p2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = Retry,
			decode = identity
		})
	end
	
	ItFunction("retries 503 after a backoff on the host clock, stamping X-Retry-Attempt", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		table.insert(SetupResult4, (json(200, { ok = true })))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = nil,
			decode = identity
		})
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(FetchResult.state(false).status).toBe("pending")
		SetupResult.advance(10)
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction((SetupResult3[2].headers or {})["X-Retry-Attempt"]).toBe("1")
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
	end)
	ItFunction("retries only the listed transport error kinds and keeps the kind on the failed state", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Retry = {
			retryOnHttpErrors = { [Enum.HttpError.ConnectFail] = true }
		}
		local config = {
			ok = false,
			status = 0,
			body = "TimedOut",
			headers = {},
			httpError = Enum.HttpError.TimedOut
		}
		local config1 = { ok = false, status = 0, body = "offline", headers = {} }
		table.insert(SetupResult4, {
			ok = false,
			status = 0,
			body = "ConnectFail",
			headers = {},
			httpError = Enum.HttpError.ConnectFail
		})
		table.insert(SetupResult4, config)
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = Retry,
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(#SetupResult3).toBe(2)
		local StateResult = FetchResult.state(false)
		ExpectFunction(StateResult.status).toBe("failed")
		ExpectFunction(StateResult.error).toBe("transport error: TimedOut")
		ExpectFunction(StateResult.httpError).toBe(Enum.HttpError.TimedOut)
		table.insert(SetupResult4, config1)
		local FetchResult1 = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = Retry,
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(#SetupResult3).toBe(3)
		ExpectFunction(FetchResult1.state(false).status).toBe("failed")
		ExpectFunction(FetchResult1.state(false).httpError).toBeNil()
	end)
	ItFunction("retries a response that has a status and a listed error kind, and falls back to the status rules for others", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval), json (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Retry = {
			retryOnHttpErrors = { [Enum.HttpError.ConnectFail] = true }
		}
		local config = {
			ok = false,
			status = 400,
			body = "{}",
			headers = {},
			httpError = Enum.HttpError.TimedOut
		}
		local config1 = {
			ok = false,
			status = 503,
			body = "{}",
			headers = {},
			httpError = Enum.HttpError.OK
		}
		table.insert(SetupResult4, {
			ok = false,
			status = 400,
			body = "{}",
			headers = {},
			httpError = Enum.HttpError.ConnectFail
		})
		table.insert(SetupResult4, config)
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = Retry,
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction(FetchResult.state(false).status).toBe("failed")
		table.insert(SetupResult4, config1)
		table.insert(SetupResult4, (json(200, {})))
		local FetchResult1 = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = Retry,
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(#SetupResult3).toBe(4)
		ExpectFunction(FetchResult1.state(false).status).toBe("succeeded")
	end)
	ItFunction("sends priority and timeoutMs to the host transport on every attempt", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			priority = 2,
			timeoutMs = 1500,
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
		ExpectFunction(#SetupResult3).toBe(2)
		
		for _, value in SetupResult3 do
			ExpectFunction(value.priority).toBe(2)
			ExpectFunction(value.timeoutMs).toBe(1500)
		end
	end)
	ItFunction("fails at the deadline, cancelling the attempt in flight and any pending backoff", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval), json (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		local Transport = SetupResult.transport
		local RequestFunction = Transport.request
		local Count = 0
		
		function Transport.request(p2, p3)
			-- upvalues: RequestFunction (copy), Count (ref)
			local RequestResult = RequestFunction(p2, p3)
			
			return function()
				-- upvalues: Count (upval), RequestResult (copy)
				Count += 1
				RequestResult()
			end
		end
		
		local HoldResult: () -> () = SetupResult.hold()
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = { deadlineSec = 30 },
			decode = identity
		})
		SetupResult.advance(30)
		ExpectFunction(Count).toBe(1)
		local StateResult = FetchResult.state(false)
		ExpectFunction(StateResult.status).toBe("failed")
		ExpectFunction(StateResult.error).toBe("transport error: request exceeded its 30s deadline")
		ExpectFunction(StateResult.httpError).toBeNil()
		HoldResult()
		ExpectFunction(FetchResult.state(false).error).toBe("transport error: request exceeded its 30s deadline")
		
		for _ = 1, 3 do
			table.insert(SetupResult4, (json(503, {})))
		end
		local FetchResult1 = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = {
				deadlineSec = 5,
				retryJitterMinMs = 10000,
				retryJitterMaxMs = 10001
			},
			decode = identity
		})
		SetupResult.advance(5)
		ExpectFunction(FetchResult1.state(false).status).toBe("failed")
		ExpectFunction(#SetupResult3).toBe(2)
		SetupResult.advance(100)
		ExpectFunction(#SetupResult3).toBe(2)
	end)
	ItFunction("spares a streamed response from the deadline once its first chunk arrives", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.respondChunks(function()
			return { "a" }
		end)
		local HoldResult: () -> () = SetupResult.hold()
		local List = {}
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity,
			retry = { deadlineSec = 1 },
			onMessage = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		SetupResult.advance(5)
		ExpectFunction(FetchResult.state(false).status).toBe("pending")
		HoldResult()
		ExpectFunction(List).toEqual({ "a" })
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
	end)
	ItFunction("streams chunks to onMessage, and a 503 after a chunk ends the retry chain", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.respond(function(p2)
			-- upvalues: SetupResult3 (copy), json (upval)
			table.insert(SetupResult3, p2)
			
			return (json(503, {}))
		end)
		SetupResult.respondChunks(function()
			return { "a", "b" }
		end)
		local List = {}
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity,
			onMessage = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		SetupResult.advance(1000)
		ExpectFunction(List).toEqual({ "a", "b" })
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(FetchResult.state(false).errorCode).toBe(503)
	end)
	ItFunction("gives up after maxRetryCount and surfaces the last status", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		
		for _ = 1, 5 do
			table.insert(SetupResult4, (json(503, {})))
		end
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = { maxRetryCount = 2 },
			decode = identity
		})
		SetupResult.advance(1000)
		ExpectFunction(#SetupResult3).toBe(3)
		ExpectFunction(FetchResult.state(false).status).toBe("failed")
		ExpectFunction(FetchResult.state(false).errorCode).toBe(503)
	end)
	ItFunction("reports a misconfigured retry option to the host and falls back to the default", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		table.insert(SetupResult4, (json(200, {})))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = { maxRetryCount = -1 },
			decode = identity
		})
		SetupResult.advance(10)
		ExpectFunction(#SetupResult.takeReportedErrors()).toBe(1)
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
	end)
	ItFunction("honors a capped Retry-After on 429 and does not retry past the cap", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(429, {}, { ["retry-after"] = "3" })))
		local _ = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = nil,
			decode = identity
		})
		SetupResult.advance(2)
		ExpectFunction(#SetupResult3).toBe(1)
		SetupResult.advance(1)
		ExpectFunction(#SetupResult3).toBe(2)
		local _, SetupResult2_1, SetupResult3_1, SetupResult4_1 = setup()
		table.insert(SetupResult4_1, (json(429, {}, { ["Retry-After"] = "60" })))
		local _ = SetupResult2_1.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = nil,
			decode = identity
		})
		ExpectFunction(#SetupResult3_1).toBe(1)
	end)
	ItFunction("does not schedule an attempt whose backoff crosses retryBudgetSec", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(429, {}, { ["retry-after"] = "10" })))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = { retryBudgetSec = 5 },
			decode = identity
		})
		SetupResult.advance(100)
		ExpectFunction(#SetupResult3).toBe(1)
		ExpectFunction(FetchResult.state(false).status).toBe("failed")
	end)
	ItFunction("never retries when retry = false", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		local _ = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		})
		SetupResult.advance(100)
		ExpectFunction(#SetupResult3).toBe(1)
	end)
	ItFunction("settles as failed when a delayed attempt throws", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		local FetchResult = SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = {
				onRetry = function()
					error("onRetry failed")
				end
			},
			decode = identity
		})
		ExpectFunction(FetchResult.state(false).status).toBe("pending")
		SetupResult.advance(10)
		ExpectFunction(FetchResult.state(false).status).toBe("failed")
		local Error1 = FetchResult.state(false).error
		ExpectFunction((string.find(Error1, "transport error: retry attempt failed: ", 1, true))).toBe(1)
		ExpectFunction((string.find(Error1, "onRetry failed", 1, true))).never.toBeNil()
	end)
	ItFunction("stops retrying when the handle is disposed during backoff", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(503, {})))
		SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = nil,
			decode = identity
		}).dispose()
		SetupResult.advance(100)
		ExpectFunction(#SetupResult3).toBe(1)
	end)
end)
DescribeFunction("csrf retry", function()
	-- upvalues: identity (copy), ItFunction (copy), setup (copy), json (copy), ExpectFunction (copy)
	local function _(p2, p3)
		-- upvalues: identity (upval)
		return p2.fetch({
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			method = p3 or "POST",
			decode = identity
		})
	end
	
	ItFunction("resends a POST once with the token from a 403", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(403, {}, { ["x-csrf-token"] = "abc" })))
		local FetchResult = SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			decode = identity
		})
		ExpectFunction(#SetupResult3).toBe(2)
		local Headers = SetupResult3[2].headers
		ExpectFunction(Headers and Headers["x-csrf-token"]).toBe("abc")
		ExpectFunction(FetchResult.state(false).status).toBe("succeeded")
	end)
	ItFunction("resends a second 403 never: the retry happens once", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(403, {}, { ["x-csrf-token"] = "abc" })))
		table.insert(SetupResult4, (json(403, {}, { ["x-csrf-token"] = "def" })))
		local FetchResult = SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			decode = identity
		})
		ExpectFunction(#SetupResult3).toBe(2)
		ExpectFunction(FetchResult.state(false).errorCode).toBe(403)
	end)
	ItFunction("does not resend a 403 whose body already streamed a chunk to onMessage", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(403, {}, { ["x-csrf-token"] = "abc" })))
		SetupResult.respondChunks(function(p2)
			-- upvalues: SetupResult3 (copy)
			table.insert(SetupResult3, p2)
			
			return { "error-bytes" }
		end)
		local List = {}
		local FetchResult = SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			decode = identity,
			onMessage = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		ExpectFunction(List).toEqual({ "error-bytes" })
		ExpectFunction(FetchResult.state(false).errorCode).toBe(403)
	end)
	ItFunction("leaves a GET, and a 403 with no token, as they are", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		table.insert(SetupResult4, (json(403, {}, { ["x-csrf-token"] = "abc" })))
		local _ = SetupResult2.fetch({
			method = "GET",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			decode = identity
		})
		ExpectFunction(#SetupResult3).toBe(1)
		table.insert(SetupResult4, (json(403, {})))
		local _ = SetupResult2.fetch({
			method = "POST",
			url = "https://apis.roblox.com/x",
			analyticsKey = "x",
			retry = false,
			decode = identity
		})
		ExpectFunction(#SetupResult3).toBe(2)
	end)
end)
DescribeFunction("csrf retry over a transport that answers before it returns, or throws", function()
	-- upvalues: ItFunction (copy), Parent (copy), ExpectFunction (copy)
	local config = { statusCode = 403, headers = { ["x-csrf-token"] = "abc" } }
	local config1 = {
		url = "https://apis.roblox.com/x",
		method = "POST",
		headers = {}
	}
	ItFunction("keeps the resend's handle when the first answer came before its request returned", function()
		-- upvalues: Parent (upval), config (copy), config1 (copy), ExpectFunction (upval)
		local List = {}
		local Count = 0
		require(Parent.HttpClient.withCsrfRetry)({
			request = function(_, Callback: (any, any) -> ())
				-- upvalues: Count (ref), config (upval), List (copy)
				Count += 1
				
				if Count == 1 then
					Callback(true, config)
					
					return function()
						-- upvalues: List (upval)
						table.insert(List, "first")
					end
				else
					return function()
						-- upvalues: List (upval)
						table.insert(List, "resend")
					end
				end
			end
		}).request(config1, function() end)()
		ExpectFunction(List).toEqual({ "resend" })
	end)
	ItFunction("keeps no handle for a request that answered before it returned", function()
		-- upvalues: Parent (upval), config1 (copy), ExpectFunction (upval)
		local Count = 0
		require(Parent.HttpClient.withCsrfRetry)({
			request = function(_, Callback: (any, any) -> ())
				-- upvalues: Count (ref)
				Callback(true, { statusCode = 200, headers = {} })
				
				return function()
					-- upvalues: Count (upval)
					Count += 1
				end
			end
		}).request(config1, function() end)()
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("rethrows an error its caller's callback throws when the resend answered before it returned", function()
		-- upvalues: Parent (upval), config (copy), ExpectFunction (upval), config1 (copy)
		local Count = 0
		local v1 = require(Parent.HttpClient.withCsrfRetry)({
			request = function(_, Callback: (any, any) -> ())
				-- upvalues: Count (ref), config (upval)
				Count += 1
				
				if Count == 1 then
					Callback(true, config)
					
					return function() end
				else
					Callback(true, { statusCode = 200, headers = {} })
					
					return function() end
				end
			end
		})
		ExpectFunction(function()
			-- upvalues: v1 (copy), config1 (upval)
			v1.request(config1, function()
				error("callback bug", 0)
			end)
		end).toThrow("callback bug")
	end)
	ItFunction("answers a failure when the resend's transport throws, so the request is never left pending", function()
		-- upvalues: Parent (upval), config (copy), config1 (copy), ExpectFunction (upval)
		local Count = 0
		local List = {}
		require(Parent.HttpClient.withCsrfRetry)({
			request = function(_, Callback: (any, any) -> ())
				-- upvalues: Count (ref), config (upval)
				Count += 1
				
				if Count ~= 1 then
					error("transport down")
					
					return
				end
				Callback(true, config)
				
				return function() end
			end
		}).request(config1, function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end)
		ExpectFunction(List).toEqual({ false })
	end)
end)
DescribeFunction("retry over a transport that answers before it returns", function()
	-- upvalues: ItFunction (copy), setup (copy), Parent (copy), ExpectFunction (copy)
	ItFunction("keeps no handle for an attempt that answered, so a cancel during the backoff cancels nothing", function()
		-- upvalues: setup (upval), Parent (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Count = 0
		require(Parent.HttpClient.withRetry)({
			request = function(_, Callback: (any, any) -> ())
				-- upvalues: Count (ref)
				Callback(true, { statusCode = 503, headers = {} })
				
				return function()
					-- upvalues: Count (upval)
					Count += 1
				end
			end
		}, nil, SetupResult).request({ url = "u", method = "GET" }, function() end)()
		ExpectFunction(Count).toBe(0)
	end)
end)
DescribeFunction("status code actions", function()
	-- upvalues: ItFunction (copy), setup (copy), json (copy), identity (copy), ExpectFunction (copy), reportedErrors (copy)
	ItFunction("runs client and per-call actions, with per-call winning per code", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local List = {}
		local _, SetupResult2, _, SetupResult4 = setup({
			[401] = {
				function()
					-- upvalues: List (copy)
					table.insert(List, "client401")
				end
			},
			[403] = {
				function()
					-- upvalues: List (copy)
					table.insert(List, "client403")
				end
			}
		})
		table.insert(SetupResult4, (json(401, {})))
		table.insert(SetupResult4, (json(403, {})))
		local StatusCodeActions = {
			[401] = {
				function(_)
					-- upvalues: List (copy)
					table.insert(List, "call401")
				end
			}
		}
		SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			statusCodeActions = StatusCodeActions,
			decode = identity
		})
		SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			statusCodeActions = StatusCodeActions,
			decode = identity
		})
		ExpectFunction(List).toEqual({ "call401", "client403" })
	end)
	ItFunction("isolates a throwing action: later actions run and the error is logged (lua-apps warn), not reported to the host", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval), reportedErrors (upval)
		local Flag = false
		local SetupResult, SetupResult2, _, SetupResult4 = setup({
			[500] = {
				function()
					error("action failed")
				end,
				function()
					-- upvalues: Flag (ref)
					Flag = true
				end
			}
		})
		table.insert(SetupResult4, (json(500, {})))
		SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		})
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(#reportedErrors(SetupResult)).toBe(0)
	end)
end)
DescribeFunction("asPromise", function()
	-- upvalues: ItFunction (copy), setup (copy), json (copy), ExpectFunction (copy), identity (copy), GcProbeModule (copy), WaitUntilModule (copy)
	ItFunction("resolves with the result", function()
		-- upvalues: setup (upval), json (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(200, { count = 5 })))
		local v1, v2 = SetupResult2.asPromise(SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = function(p2)
				return p2.count
			end
		})):await()
		ExpectFunction(v1).toBe(true)
		ExpectFunction(v2).toBe(5)
	end)
	ItFunction("rejects with responseCode, errorMessage and response", function()
		-- upvalues: setup (upval), json (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(404, { code = 5, message = "missing" })))
		local v1, v2 = SetupResult2.asPromise(SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = identity
		})):await()
		ExpectFunction(v1).toBe(false)
		ExpectFunction(v2.responseCode).toBe(5)
		ExpectFunction(v2.errorMessage).toBe("api error 5: missing")
		ExpectFunction(v2.response.statusCode).toBe(404)
	end)
	ItFunction("rejects a transport failure with its engine error kind", function()
		-- upvalues: setup (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, {
			ok = false,
			status = 0,
			body = "DnsResolve",
			headers = {},
			httpError = Enum.HttpError.DnsResolve
		})
		local v1, v2 = SetupResult2.asPromise(SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			retry = false,
			decode = identity
		})):await()
		ExpectFunction(v1).toBe(false)
		ExpectFunction(v2.errorMessage).toBe("transport error: DnsResolve")
		ExpectFunction(v2.httpError).toBe(Enum.HttpError.DnsResolve)
		ExpectFunction(v2.response).toBeNil()
	end)
	ItFunction("settles a request whose handle and promise nothing else references, after a garbage collection", function()
		-- upvalues: setup (upval), json (upval), GcProbeModule (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		table.insert(SetupResult4, (json(200, { count = 7 })))
		local HoldResult: () -> () = SetupResult.hold()
		local v1 = nil
		SetupResult2.asPromise(SetupResult2.fetch({
			method = "GET",
			url = "u",
			analyticsKey = "k",
			decode = function(p2)
				return p2.count
			end
		})):andThen(function(Result)
			-- upvalues: v1 (ref)
			v1 = Result
		end)
		GcProbeModule.collect()
		HoldResult()
		WaitUntilModule(function(): boolean
			-- upvalues: v1 (ref)
			return v1 ~= nil
		end, "the request's promise settles")
		ExpectFunction(v1).toBe(7)
	end)
end)
DescribeFunction("analytics", function()
	-- upvalues: DefaultHostFlagsModule (copy), JestGlobalsModule (copy), Parent (copy), Callback (copy), identity (copy), ItFunction (copy), json (copy), ExpectFunction (copy), HttpClientTelemetryModule (copy)
	local function run(FIntLuaHttpClientPayloadSizeEventHundredthsPercent, p2)
		-- upvalues: DefaultHostFlagsModule (upval), JestGlobalsModule (upval), Parent (upval), Callback (upval), identity (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntLuaHttpClientRequestTimerEventHundredthsPercent = FIntLuaHttpClientPayloadSizeEventHundredthsPercent
		DefaultHostFlagsModuleResult.FIntLuaHttpClientRequestStatusEventHundredthsPercent = FIntLuaHttpClientPayloadSizeEventHundredthsPercent
		DefaultHostFlagsModuleResult.FIntLuaHttpClientPayloadSizeEventHundredthsPercent = FIntLuaHttpClientPayloadSizeEventHundredthsPercent
		local Host = nil
		JestGlobalsModule.jest.isolateModules(function()
			-- upvalues: Parent (upval), Host (ref), Callback (upval), DefaultHostFlagsModuleResult (copy), p2 (copy), identity (upval)
			local CreateHttpClientModule = require(Parent.HttpClient.createHttpClient)
			Host = Callback({ flags = DefaultHostFlagsModuleResult }, require(Parent.Host.RuntimeHost))
			Host.respond(function()
				-- upvalues: p2 (upval)
				return p2
			end)
			CreateHttpClientModule({ host = Host }).fetch({
				method = "GET",
				url = "u",
				analyticsKey = "k",
				retry = false,
				decode = identity
			})
		end)
		
		return table.clone(Host.recorded.telemetry)
	end
	
	local function summary(List)
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, {
				method = value.method,
				eventName = value.config.eventName,
				data = value.data,
				value = value.value
			})
		end
		return List1
	end
	
	ItFunction("sends lua-apps' timer, status counter and payload stat per request when sampled", function()
		-- upvalues: run (copy), json (upval), ExpectFunction (upval), summary (copy), HttpClientTelemetryModule (upval)
		local RunResult = run(10000, (json(200, { count = 1 })))
		ExpectFunction(RunResult[1].config.throttlingPercentage).toBe(10000)
		ExpectFunction((summary(RunResult))).toEqual({
			{
				method = "LogEvent",
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestTimer,
				data = {
					customFields = {
						analyticsKey = "k",
						method = "GET",
						durationMs = 0,
						status = "succeeded"
					},
					standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
				}
			},
			{
				method = "LogCounter",
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestStatus,
				data = {
					customFields = {
						analyticsKey = "k",
						method = "GET",
						status = "succeeded",
						statusCode = 200
					}
				}
			},
			{
				method = "LogStat",
				value = 11,
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_PayloadSize,
				data = { customFields = { analyticsKey = "k" } }
			}
		})
	end)
	ItFunction("logs only the timer, throttled by the host analytics, at sample rate 0", function()
		-- upvalues: run (copy), json (upval), ExpectFunction (upval), summary (copy), HttpClientTelemetryModule (upval)
		local RunResult = run(0, (json(200, {})))
		ExpectFunction((summary(RunResult))).toEqual({
			{
				method = "LogEvent",
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestTimer,
				data = {
					customFields = {
						analyticsKey = "k",
						method = "GET",
						durationMs = 0,
						status = "succeeded"
					},
					standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
				}
			}
		})
		ExpectFunction(RunResult[1].config.throttlingPercentage).toBe(0)
	end)
	ItFunction("adds the response timing to the timer in ms", function()
		-- upvalues: json (upval), run (copy), ExpectFunction (upval)
		local JsonResult = json(200, {})
		JsonResult.timing = {
			queueSec = 0.5,
			nameLookupSec = 0.25,
			connectSec = 0.125,
			tlsHandshakeSec = 0.0625,
			sendSec = 0.03125,
			receiveSec = 0.015625,
			roundTripSec = 1,
			isRetried = true
		}
		ExpectFunction((assert(assert(run(0, JsonResult)[1].data, "event has data").customFields, "event has customFields"))).toEqual({
			analyticsKey = "k",
			method = "GET",
			durationMs = 0,
			status = "succeeded",
			DurationInQueue = 500,
			DurationNameLookup = 250,
			DurationConnect = 125,
			DurationSSLHandshake = 62.5,
			DurationMakeRequest = 31.25,
			DurationReceiveResponse = 15.625,
			RoundTripTime = 1000,
			WasRequestRetried = 1
		})
	end)
	ItFunction("reports statusCode unknown and no payload size without a response", function()
		-- upvalues: run (copy), ExpectFunction (upval), summary (copy), HttpClientTelemetryModule (upval)
		ExpectFunction((summary((run(10000, { ok = false, status = 0, body = "offline", headers = {} }))))).toEqual({
			{
				method = "LogEvent",
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestTimer,
				data = {
					customFields = {
						analyticsKey = "k",
						method = "GET",
						durationMs = 0,
						status = "failed"
					},
					standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
				}
			},
			{
				method = "LogCounter",
				eventName = HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestStatus,
				data = {
					customFields = {
						analyticsKey = "k",
						method = "GET",
						status = "failed",
						statusCode = "unknown"
					}
				}
			}
		})
	end)
	ItFunction("sends the transport's HttpError by name on the status counter", function()
		-- upvalues: run (copy), summary (copy), ExpectFunction (upval), HttpClientTelemetryModule (upval)
		local SummaryResultEntry = summary((run(10000, {
			ok = true,
			status = 200,
			body = "{}",
			headers = {},
			httpError = Enum.HttpError.TimedOut
		})))[2]
		ExpectFunction(SummaryResultEntry.eventName).toBe(HttpClientTelemetryModule.eventNames.LuaHttpClient_RequestStatus)
		ExpectFunction(assert(SummaryResultEntry.data, "status has data").customFields).toEqual({
			analyticsKey = "k",
			method = "GET",
			status = "succeeded",
			statusCode = 200,
			httpError = "TimedOut"
		})
	end)
end)
DescribeFunction("observeReachable", function()
	-- upvalues: ItFunction (copy), setup (copy), ObserveReachableModule (copy), json (copy), identity (copy), ExpectFunction (copy), Callback (copy)
	ItFunction("tells listeners on every response with a status, whatever the code, and not on a transport failure", function()
		-- upvalues: setup (upval), ObserveReachableModule (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local Count = 0
		local ObserveReachableModuleResult: () -> () = ObserveReachableModule(function()
			-- upvalues: Count (ref)
			Count += 1
		end, SetupResult)
		SetupResult4[1] = json(200, {})
		SetupResult4[2] = json(500, {})
		SetupResult4[3] = { ok = false, status = 0, body = "offline", headers = {} }
		
		for _ = 1, 3 do
			SetupResult2.fetch({
				method = "GET",
				url = "https://x.test/a",
				analyticsKey = "k",
				retry = false,
				decode = identity
			})
		end
		ExpectFunction(Count).toBe(2)
		ObserveReachableModuleResult()
		SetupResult2.fetch({
			method = "GET",
			url = "https://x.test/a",
			analyticsKey = "k",
			retry = false,
			decode = identity
		})
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("settles the request when a listener throws, and still tells the other listeners", function()
		-- upvalues: setup (upval), ObserveReachableModule (upval), json (upval), identity (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local Count = 0
		ObserveReachableModule(function()
			error("listener failed")
		end, SetupResult)
		ObserveReachableModule(function()
			-- upvalues: Count (ref)
			Count += 1
		end, SetupResult)
		SetupResult4[1] = json(200, {})
		ExpectFunction(SetupResult2.fetch({
			method = "GET",
			url = "https://x.test/a",
			analyticsKey = "k",
			retry = false,
			decode = identity
		}).state(false).status).toBe("succeeded")
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("keeps each host's listeners apart", function()
		-- upvalues: setup (upval), Callback (upval), ObserveReachableModule (upval), identity (upval), ExpectFunction (upval)
		local _, SetupResult2 = setup()
		local CallbackResult = Callback()
		local Count = 0
		ObserveReachableModule(function()
			-- upvalues: Count (ref)
			Count += 1
		end, CallbackResult)
		SetupResult2.fetch({
			method = "GET",
			url = "https://x.test/a",
			analyticsKey = "k",
			retry = false,
			decode = identity
		})
		ExpectFunction(Count).toBe(0)
	end)
end)
DescribeFunction("injectMrRouterHeaders", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), InjectMrRouterHeadersFunction (copy), DefaultHostFlagsModule (copy)
	local Text = "^00%-" .. string.rep("%x", 32) .. "%-" .. string.rep("%x", 16) .. "%-01$"
	ItFunction("returns the same headers when no MrRouter environment is set", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), InjectMrRouterHeadersFunction (upval)
		Callback()
		local config = { Accept = "a" }
		ExpectFunction(InjectMrRouterHeadersFunction(config)).toBe(config)
		ExpectFunction(InjectMrRouterHeadersFunction(nil)).toBeNil()
	end)
	ItFunction("adds a traceparent and merges mrrouter-env into tracestate in place, without mutating the input", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), InjectMrRouterHeadersFunction (upval), ExpectFunction (upval), Text (copy)
		local config = {
			Accept = "a",
			Tracestate = "vendor=a, mrrouter-env=mr-old, other=b"
		}
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FStringMrRouterEnvName = "mr-new"
		Callback({ flags = DefaultHostFlagsModuleResult })
		local InjectMrRouterHeadersResult = InjectMrRouterHeadersFunction(config)
		local InjectMrRouterHeadersResult1 = InjectMrRouterHeadersFunction({ Traceparent = "kept" })
		ExpectFunction(InjectMrRouterHeadersResult).never.toBe(config)
		ExpectFunction(config.Traceparent).toBeNil()
		ExpectFunction(InjectMrRouterHeadersResult.Accept).toBe("a")
		ExpectFunction(InjectMrRouterHeadersResult.Traceparent).toMatch(Text)
		ExpectFunction(InjectMrRouterHeadersResult.Tracestate).toBe("vendor=a,mrrouter-env=mr-new,other=b")
		ExpectFunction(InjectMrRouterHeadersResult1.Traceparent).toBe("kept")
	end)
end)