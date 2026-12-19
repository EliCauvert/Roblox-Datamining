local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local Tbl = require(Parent.Dev.HostDev.defaultHostFlags)()
Tbl.FFlagHttpClientMrRouterHeaders = true
BeforeEachFunction(function()
	-- upvalues: Callback (copy), Tbl (copy)
	Callback({ flags = Tbl })
end)
local FnResult = Jest.fn()
local FnResult1 = Jest.fn()
local v1 = nil
local Count = 0
local GetServiceFunction = game.GetService
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: v1 (ref), FnResult (copy), FnResult1 (copy), Count (ref), GetServiceFunction (copy)
	return if p1 == "HttpService" then {
		RequestInternal = function(_, p2)
			-- upvalues: v1 (upval), FnResult (upval), FnResult1 (upval)
			v1 = p2
			
			return { Start = FnResult, Cancel = FnResult1 }
		end,
		GenerateGUID = function(_, _): string
			-- upvalues: Count (upval)
			Count += 1
			
			return string.format("%032x", Count)
		end
	} else GetServiceFunction(game, p1)
end)
local CreateRequestInternalNetworkModule = require(script.Parent.createRequestInternalNetwork)

local function send(p1)
	-- upvalues: FnResult (copy), FnResult1 (copy), CreateRequestInternalNetworkModule (copy)
	FnResult:mockClear()
	FnResult1:mockClear()
	local t = {}
	
	return t, FnResult.mock.calls[1][2], (CreateRequestInternalNetworkModule().request(p1 or { url = "https://apis.roblox.com/x", method = "GET" }, function(Response)
		-- upvalues: t (copy)
		t.response = Response
	end))
end

DescribeFunction("createRequestInternalNetwork", function()
	-- upvalues: ItFunction (copy), send (copy), ExpectFunction (copy), v1 (ref), FnResult (copy), FnResult1 (copy), Tbl (copy), Callback (copy), CreateRequestInternalNetworkModule (copy)
	ItFunction("forwards the request to RequestInternal and registers Start", function()
		-- upvalues: send (upval), ExpectFunction (upval), v1 (upval), FnResult (upval)
		send({
			url = "https://apis.roblox.com/y",
			method = "POST",
			body = "hello",
			headers = { Foo = "bar" }
		})
		ExpectFunction(v1.Url).toBe("https://apis.roblox.com/y")
		ExpectFunction(v1.Method).toBe("POST")
		ExpectFunction(v1.Headers.Foo).toBe("bar")
		ExpectFunction(v1.Body).toBe("hello")
		ExpectFunction(v1.OnMessage).toBeNil()
		ExpectFunction(v1.Priority).toBeNil()
		ExpectFunction(v1.Timeout).toBeNil()
		ExpectFunction(FnResult).toBeCalledTimes(1)
	end)
	ItFunction("passes priority and timeoutMs to RequestInternal's Priority and Timeout", function()
		-- upvalues: send (upval), ExpectFunction (upval), v1 (upval)
		send({
			url = "https://apis.roblox.com/y",
			method = "GET",
			priority = 0,
			timeoutMs = 1500
		})
		ExpectFunction(v1.Priority).toBe(0)
		ExpectFunction(v1.Timeout).toBe(1500)
	end)
	ItFunction("maps a response to ok, status, body and lower-cased headers", function()
		-- upvalues: send (upval), ExpectFunction (upval)
		local SendResult, SendResult2 = send()
		SendResult2(true, {
			StatusCode = 200,
			StatusMessage = "OK",
			Body = "ok",
			Headers = { ["Content-Type"] = "application/json" }
		})
		local Response = SendResult.response
		ExpectFunction(Response.ok).toBe(true)
		ExpectFunction(Response.status).toBe(200)
		ExpectFunction(Response.body).toBe("ok")
		ExpectFunction(Response.statusMessage).toBe("OK")
		ExpectFunction(Response.headers["content-type"]).toBe("application/json")
		local SendResult1, SendResult2_1 = send()
		SendResult2_1(true, { StatusCode = 503, Body = "busy" })
		ExpectFunction(SendResult1.response.ok).toBe(false)
		ExpectFunction(SendResult1.response.status).toBe(503)
	end)
	ItFunction("reports the engine's Stats as timing, numbers only; none without Stats", function()
		-- upvalues: send (upval), ExpectFunction (upval)
		local SendResult, SendResult2 = send()
		SendResult2(true, {
			StatusCode = 200,
			Body = "",
			Stats = {
				RoundTripTime = 0.25,
				DurationReceiveResponse = "bad",
				WasRequestRetried = true
			}
		})
		local Timing = SendResult.response.timing
		ExpectFunction(Timing.roundTripSec).toBe(0.25)
		ExpectFunction(Timing.receiveSec).toBeNil()
		ExpectFunction(Timing.isRetried).toBe(true)
		local SendResult1, SendResult2_1 = send()
		SendResult2_1(true, { StatusCode = 200, Body = "" })
		ExpectFunction(SendResult1.response.timing).toBeNil()
		ExpectFunction(SendResult1.response.statusMessage).toBeNil()
	end)
	ItFunction("maps an engine failure to status 0 with its StatusMessage (else the fallback), HttpError and Stats", function()
		-- upvalues: send (upval), ExpectFunction (upval)
		local SendResult, SendResult2 = send()
		SendResult2(false, {
			StatusCode = 0,
			StatusMessage = "DnsResolve",
			HttpError = Enum.HttpError.DnsResolve,
			Stats = { RoundTripTime = 0.5 }
		})
		local Response = SendResult.response
		ExpectFunction(Response.ok).toBe(false)
		ExpectFunction(Response.status).toBe(0)
		ExpectFunction(Response.body).toBe("DnsResolve")
		ExpectFunction(Response.headers).toEqual({})
		ExpectFunction(Response.statusMessage).toBe("DnsResolve")
		ExpectFunction(Response.httpError).toBe(Enum.HttpError.DnsResolve)
		ExpectFunction(Response.timing.roundTripSec).toBe(0.5)
		local SendResult1, SendResult2_1 = send()
		SendResult2_1(false, "DnsResolve")
		ExpectFunction(SendResult1.response.status).toBe(0)
		ExpectFunction(SendResult1.response.body).toBe("RequestInternal failed")
	end)
	ItFunction("delivers OnMessage chunks to onMessage until the cancel, which calls Cancel once and suppresses Start", function()
		-- upvalues: send (upval), v1 (upval), ExpectFunction (upval), FnResult1 (upval)
		local List = {}
		local SendResult, SendResult2, SendResult3 = send({
			url = "https://apis.roblox.com/x",
			method = "POST",
			onMessage = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		v1.OnMessage("first")
		SendResult3()
		SendResult3()
		v1.OnMessage("late")
		SendResult2(true, { StatusCode = 200, Body = "firstlate" })
		ExpectFunction(List).toEqual({ "first" })
		ExpectFunction(FnResult1).toBeCalledTimes(1)
		ExpectFunction(SendResult.response).toBeNil()
	end)
	ItFunction("adds MrRouter trace headers when MrRouterEnvName is set, without mutating the caller's headers", function()
		-- upvalues: Tbl (upval), Callback (upval), CreateRequestInternalNetworkModule (upval), ExpectFunction (upval), v1 (upval)
		local Headers = { Foo = "bar" }
		local Copy = table.clone(Tbl)
		Copy.FStringMrRouterEnvName = "mr-test"
		Callback({ flags = Copy })
		CreateRequestInternalNetworkModule().request({
			url = "https://apis.roblox.com/x",
			method = "GET",
			headers = Headers
		}, function() end)
		ExpectFunction(v1.Headers.Tracestate).toBe("mrrouter-env=mr-test")
		ExpectFunction(v1.Headers.Traceparent).toEqual(ExpectFunction.any("string"))
		ExpectFunction(v1.Headers.Foo).toBe("bar")
		ExpectFunction(Headers.Tracestate).toBeNil()
	end)
end)