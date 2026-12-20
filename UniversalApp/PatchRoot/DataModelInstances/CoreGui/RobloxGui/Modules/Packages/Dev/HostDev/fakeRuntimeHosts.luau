local RuntimeHostModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Host.RuntimeHost)
local ResetHostScopeModule = require(script.Parent.resetHostScope)
local CreateFakeHostModule = require(script.Parent.createFakeHost)

return function(Callback: (any) -> ())
	-- upvalues: ResetHostScopeModule (copy), CreateFakeHostModule (copy), RuntimeHostModule (copy)
	local List = {}
	Callback(function()
		-- upvalues: ResetHostScopeModule (upval), List (copy)
		ResetHostScopeModule()
		
		for _, value in List do
			value.setRuntimeHost(nil)
		end
		table.clear(List)
	end)
	
	return function(p1, ...)
		-- upvalues: CreateFakeHostModule (upval), RuntimeHostModule (upval), List (copy)
		local FakeHostModule = CreateFakeHostModule(p1)
		RuntimeHostModule.setRuntimeHost(FakeHostModule)
		
		for _, value in { ... } do
			value.setRuntimeHost(FakeHostModule)
			table.insert(List, value)
		end
		return FakeHostModule
	end
end