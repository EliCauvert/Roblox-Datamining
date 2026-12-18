local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local _ = require(FriendsCalling.Components.CallSnackbar.CallSnackbarMessage)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return {
		getSnackbar = Signal,
		show = function(Message)
			-- upvalues: Signal2 (copy)
			Signal2({ message = Message })
		end,
		dismiss = function(p1)
			-- upvalues: Signal (copy), Signal2 (copy)
			if Signal(false) == p1 then
				Signal2(nil)
			end
		end,
		clear = function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end
	}
end