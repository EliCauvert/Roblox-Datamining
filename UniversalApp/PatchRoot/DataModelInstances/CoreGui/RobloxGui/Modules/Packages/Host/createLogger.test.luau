local Parent = script:FindFirstAncestor("Host").Parent
local CreateLoggerModule = require(Parent.Host.createLogger)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
ItFunction("hands each line to the runtime host's log at call time, and never throws with no host", function()
	-- upvalues: CreateLoggerModule (copy), Callback (copy), ExpectFunction (copy)
	local Data = CreateLoggerModule("Data")
	Data.debug("dropped: no runtime host yet")
	local CallbackResult = Callback()
	Data.warning("refresh for Home with no handler or request", { key = "Home" })
	local CallbackResult1 = Callback()
	Data.info("second host")
	ExpectFunction(CallbackResult.recorded.logs).toEqual({
		{
			level = "Warning",
			tag = "Data",
			message = "refresh for Home with no handler or request",
			context = { key = "Home" }
		}
	})
	ExpectFunction(CallbackResult1.recorded.logs).toEqual({
		{ level = "Info", tag = "Data", message = "second host" }
	})
end)