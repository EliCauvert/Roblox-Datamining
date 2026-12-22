local SignalsModule = require(script:FindFirstAncestor("PortPlaceholder").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	return {
		surface = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			return p1.routeParameters(p2).surface
		end)
	}
end