local WithServiceFallbackModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.HostDev.withServiceFallback)

return function(p1)
	-- upvalues: WithServiceFallbackModule (copy)
	local ThrottleCalls = {}
	
	return {
		service = WithServiceFallbackModule({
			setThrottleFramerateEnabled = function(_, p2)
				-- upvalues: ThrottleCalls (copy)
				table.insert(ThrottleCalls, p2)
			end
		}, p1),
		throttleCalls = ThrottleCalls
	}
end