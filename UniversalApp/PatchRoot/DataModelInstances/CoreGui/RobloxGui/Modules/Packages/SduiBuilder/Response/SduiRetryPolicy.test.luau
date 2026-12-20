local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiRetryPolicyModule = require(script.Parent.SduiRetryPolicy)
local Callback = FakeRuntimeHostsModule(AfterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
DescribeFunction("SduiRetryPolicy", function()
	-- upvalues: ItFunction (copy), SduiRetryPolicyModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD retry only the transport failures that never reached the server", function()
		-- upvalues: SduiRetryPolicyModule (upval), ExpectFunction (upval)
		local ResolveResult = SduiRetryPolicyModule.resolve(nil)
		ExpectFunction(ResolveResult).never.toBeNil()
		ExpectFunction(ResolveResult.retryOnHttpErrors).toEqual({
			[Enum.HttpError.ConnectFail] = true,
			[Enum.HttpError.DnsResolve] = true,
			[Enum.HttpError.NetFail] = true
		})
	end)
	ItFunction("SHOULD end the request at the retry budget plus the fetch headroom", function()
		-- upvalues: SduiRetryPolicyModule (upval), ExpectFunction (upval)
		local ResolveResult = SduiRetryPolicyModule.resolve(nil)
		ExpectFunction(ResolveResult.deadlineSec).toBe(ResolveResult.retryBudgetSec + 10)
		ExpectFunction(ResolveResult.deadlineSec).toBe(30)
	end)
	ItFunction("SHOULD keep the kinds and the deadline under a custom override and cap its budget", function()
		-- upvalues: SduiRetryPolicyModule (upval), ExpectFunction (upval)
		local ResolveResult = SduiRetryPolicyModule.resolve({
			mode = "custom",
			overrides = { maxRetryCount = 1, retryBudgetSec = 100 }
		})
		ExpectFunction(ResolveResult.maxRetryCount).toBe(1)
		ExpectFunction(ResolveResult.retryBudgetSec).toBe(20)
		ExpectFunction(ResolveResult.deadlineSec).toBe(30)
		ExpectFunction(ResolveResult.retryOnHttpErrors[Enum.HttpError.NetFail]).toBe(true)
	end)
	ItFunction("SHOULD send no retry options for mode none", function()
		-- upvalues: ExpectFunction (upval), SduiRetryPolicyModule (upval)
		ExpectFunction(SduiRetryPolicyModule.resolve({ mode = "none" })).toBeNil()
	end)
end)