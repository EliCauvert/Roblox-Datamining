local SignalsModule = require(script.Parent.Parent.Parent.Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	return {
		getAttachedSnapshotCount = Signal,
		snapshotAttached = function()
			-- upvalues: Signal2 (copy)
			Signal2(function(p1: number): number
				return p1 + 1
			end)
		end
	}
end