local GetRuntimeHostFunction = require(script:FindFirstAncestor("MockGameInvite").Parent.Host.RuntimeHost).getRuntimeHost

return function(_)
	-- upvalues: GetRuntimeHostFunction (copy)
	local function onClose()
		-- upvalues: GetRuntimeHostFunction (upval)
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	local list = { { text = "Close", onActivated = onClose } }
	
	return {
		onClose = onClose,
		closeActions = function()
			-- upvalues: list (copy)
			return list
		end
	}
end