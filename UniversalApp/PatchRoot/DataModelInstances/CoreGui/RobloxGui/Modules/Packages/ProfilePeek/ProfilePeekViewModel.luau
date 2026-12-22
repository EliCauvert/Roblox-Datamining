local SignalsModule = require(script:FindFirstAncestor("ProfilePeek").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	return {
		summary = SignalsModule.createComputed(function(p2): string
			-- upvalues: p1 (copy)
			local RouteParametersResult = p1.routeParameters(p2)
			
			return `{RouteParametersResult.userId} ({RouteParametersResult.source or "no source"})`
		end)
	}
end