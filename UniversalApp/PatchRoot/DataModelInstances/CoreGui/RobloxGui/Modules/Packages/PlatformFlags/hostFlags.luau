local GetRuntimeHostFunction = require(script:FindFirstAncestor("PlatformFlags").Parent.Host.RuntimeHost).getRuntimeHost

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy)
	return (p1 or GetRuntimeHostFunction()).flags
end