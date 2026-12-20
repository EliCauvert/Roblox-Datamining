local SignalsModule = require(script:FindFirstAncestor("Components").Parent.Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1.peekInputs().isChecked == true)
	
	return {
		inputs = p1.inputs,
		isChecked = Signal,
		onToggle = function(IsChecked)
			-- upvalues: Signal2 (copy), p1 (copy)
			Signal2(IsChecked)
			local OnActivatedFunction: (any, any, any) -> () = p1.peekInputs().onActivated
			
			if OnActivatedFunction ~= nil then
				OnActivatedFunction(nil, nil, { isChecked = IsChecked })
			end
		end
	}
end