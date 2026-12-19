local HostScopeModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Host.HostScope)

return function(p1, p2)
	-- upvalues: HostScopeModule (copy)
	HostScopeModule.provideByName(p1, p2)
end