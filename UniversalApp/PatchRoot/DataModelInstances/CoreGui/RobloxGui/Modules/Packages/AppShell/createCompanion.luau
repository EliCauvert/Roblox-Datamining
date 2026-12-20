local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return function(p1, Dismiss)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	
	return table.freeze({
		presentation = Signal,
		expand = function()
			-- upvalues: Signal2 (copy)
			Signal2("expanded")
		end,
		collapse = function()
			-- upvalues: Signal2 (copy)
			Signal2("collapsed")
		end,
		dismiss = Dismiss
	})
end