local SignalsModule = require(script:FindFirstAncestor("FriendsCalling").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	
	return {
		getIsOpen = Signal,
		open = function()
			-- upvalues: Signal2 (copy)
			Signal2(true)
		end,
		close = function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end
	}
end