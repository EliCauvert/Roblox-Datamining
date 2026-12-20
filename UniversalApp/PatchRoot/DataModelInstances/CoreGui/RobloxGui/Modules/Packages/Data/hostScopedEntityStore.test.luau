local Parent = script:FindFirstAncestor("Data").Parent
local HostScopedEntityStoreModule = require(Parent.Data.hostScopedEntityStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("hostScopedEntityStore", function()
	-- upvalues: ItFunction (copy), Callback (copy), HostScopedEntityStoreModule (copy), ExpectFunction (copy)
	ItFunction("builds the declared entity store", function()
		-- upvalues: Callback (upval), HostScopedEntityStoreModule (upval), ExpectFunction (upval)
		Callback()
		local Declared = HostScopedEntityStoreModule({ name = "Declared" })
		local GetResult = Declared.get()
		GetResult.update("1", { name = "one" })
		ExpectFunction(GetResult.get("1").data(false)).toEqual({ name = "one" })
		ExpectFunction(Declared.get()).toBe(GetResult)
	end)
end)