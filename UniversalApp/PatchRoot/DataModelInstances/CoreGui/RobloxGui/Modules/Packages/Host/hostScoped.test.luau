local Parent = script:FindFirstAncestor("Host").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("hostScoped", function()
	-- upvalues: ItFunction (copy), HostScopedModule (copy), ExpectFunction (copy), Callback (copy), RuntimeHostModule (copy)
	ItFunction("builds on first get, keeps the value per host and disposes it when the runtime host changes", function()
		-- upvalues: HostScopedModule (upval), ExpectFunction (upval), Callback (upval)
		local List = {}
		local HostScopedTestPerHost = HostScopedModule("HostScopedTest.perHost", function(Host)
			-- upvalues: List (copy)
			local config = {
				disposed = 0,
				host = Host,
				dispose = function() end
			}
			
			function config.dispose()
				-- upvalues: config (copy)
				config.disposed += 1
			end
			
			table.insert(List, config)
			
			return config
		end)
		ExpectFunction(#List).toBe(0)
		local CallbackResult = Callback()
		local GetResult = HostScopedTestPerHost.get()
		ExpectFunction(HostScopedTestPerHost.get()).toBe(GetResult)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(GetResult.host).toBe(CallbackResult)
		local CallbackResult1 = Callback()
		local GetResult1 = HostScopedTestPerHost.get()
		ExpectFunction(GetResult1).never.toBe(GetResult)
		ExpectFunction(GetResult.disposed).toBe(1)
		ExpectFunction(GetResult1.host).toBe(CallbackResult1)
		ExpectFunction(GetResult1.disposed).toBe(0)
	end)
	ItFunction("disposes at once when the runtime host resets, without another get", function()
		-- upvalues: HostScopedModule (upval), Callback (upval), RuntimeHostModule (upval), ExpectFunction (upval)
		local Count = 0
		local HostScopedTestReset = HostScopedModule("HostScopedTest.reset", function(_)
			-- upvalues: Count (ref)
			return {
				dispose = function()
					-- upvalues: Count (upval)
					Count += 1
				end
			}
		end)
		Callback()
		HostScopedTestReset.get()
		RuntimeHostModule.setRuntimeHost(nil)
		ExpectFunction(Count).toBe(1)
	end)
end)