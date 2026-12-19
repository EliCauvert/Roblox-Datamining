local GetRuntimeHostFunction = require(script:FindFirstAncestor("AppPolicy").Parent.Host.RuntimeHost).getRuntimeHost

return function(p1): boolean
	-- upvalues: GetRuntimeHostFunction (copy)
	return (p1 or GetRuntimeHostFunction().experiments).policy("AppIaScrollAwayEnabled", false) == true
end