local Parent = script:FindFirstAncestor("RoseChrome").Parent
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1): boolean
	-- upvalues: GetFunction (copy), GetRuntimeHostFunction (copy)
	local GetResult = GetFunction(GetRuntimeHostFunction())
	
	if GetResult == nil then
		return false
	else
		GetResult.showDrawer(p1)
		
		return true
	end
end