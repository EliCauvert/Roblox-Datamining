local GetRuntimeHostFunction = require(script:FindFirstAncestor("HttpClient").Parent.Host.RuntimeHost).getRuntimeHost
local ReachabilityModule = require(script.Parent.Reachability)

return function(p1, p2)
	-- upvalues: ReachabilityModule (copy), GetRuntimeHostFunction (copy)
	return ReachabilityModule.observe(p2 or GetRuntimeHostFunction(), p1)
end