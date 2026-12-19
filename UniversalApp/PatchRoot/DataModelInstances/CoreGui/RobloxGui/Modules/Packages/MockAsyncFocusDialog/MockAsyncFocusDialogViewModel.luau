local Parent = script:FindFirstAncestor("MockAsyncFocusDialog").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	p1.whileAttached(function(p2)
		-- upvalues: GetRuntimeHostFunction (upval), Signal2 (copy)
		p2.onDispose(GetRuntimeHostFunction().clock.delay(2, function()
			-- upvalues: Signal2 (upval)
			Signal2(true)
		end))
	end)
	
	local function onClose()
		-- upvalues: GetRuntimeHostFunction (upval)
		GetRuntimeHostFunction().navigation.goBack()
	end
	
	local list = { { text = "Close", onActivated = onClose } }
	
	return {
		actionReady = Signal,
		onClose = onClose,
		closeActions = function()
			-- upvalues: list (copy)
			return list
		end
	}
end