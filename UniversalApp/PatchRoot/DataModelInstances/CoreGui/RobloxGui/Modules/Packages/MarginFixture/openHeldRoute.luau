local Parent = script:FindFirstAncestor("MarginFixture").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetFunction = require(Parent.AppShell.navigationStructureOf).get
local MarginFixture = require(Parent.Host.createLogger)("MarginFixture")

return function(Name)
	-- upvalues: GetRuntimeHostFunction (copy), GetFunction (copy), MarginFixture (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local GetResult = GetFunction(RuntimeHost)
	
	if GetResult == nil or not GetResult.canOpen(Name) then
		MarginFixture.warning("OpenHeldRoute: the app holds no page of that name", { name = Name })
		
		return
	else
		RuntimeHost.navigation.navigate(Name)
	end
end