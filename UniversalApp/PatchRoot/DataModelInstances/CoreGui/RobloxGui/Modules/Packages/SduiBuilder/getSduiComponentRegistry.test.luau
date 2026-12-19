local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiComponentTypeModule = require(SduiBuilder.Generated.SduiComponentType)
local GetSduiComponentRegistryModule = require(SduiBuilder.getSduiComponentRegistry)
local v1 = nil
JestGlobalsModule.beforeEach(function()
	-- upvalues: v1 (ref), GetSduiComponentRegistryModule (copy)
	v1 = GetSduiComponentRegistryModule()
end)
local t = {}
DescribeFunction("getSduiComponentRegistry", function()
	-- upvalues: ItFunction (copy), v1 (ref), SduiComponentTypeModule (copy), t (copy), ExpectFunction (copy)
	ItFunction("SHOULD enumerate registered types in a deterministic order", function()
		-- upvalues: v1 (upval), SduiComponentTypeModule (upval), t (upval), ExpectFunction (upval)
		v1.register(SduiComponentTypeModule.View, t)
		v1.register(SduiComponentTypeModule.Button, t)
		local KeysResult = v1.keys()
		local FoundIndex: number? = table.find(KeysResult, SduiComponentTypeModule.Button)
		local FoundIndex1: number? = table.find(KeysResult, SduiComponentTypeModule.View)
		ExpectFunction(FoundIndex).never.toBeNil()
		ExpectFunction(FoundIndex1).never.toBeNil()
		ExpectFunction(FoundIndex).toBeLessThan(FoundIndex1)
	end)
end)