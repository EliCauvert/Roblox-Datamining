local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	return (SignalsModule.createSignal(p1))
end