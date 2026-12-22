local Parent = script:FindFirstAncestor("MockAsyncFocus").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	"First",
	"Second",
	"Third (default focus)",
	"Fourth",
	"Fifth"
})

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy), Frozen (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local None, None2 = SignalsModule.createSignal("None")
	p1.whileAttached(function(p2)
		-- upvalues: GetRuntimeHostFunction (upval), Signal2 (copy)
		p2.onDispose(GetRuntimeHostFunction().clock.delay(2, function()
			-- upvalues: Signal2 (upval)
			Signal2(true)
		end))
	end)
	
	return {
		loaded = Signal,
		items = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		activated = None,
		onActivateItem = None2,
		onOpenDialog = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().showDialog({ route = "MockAsyncFocusDialog" })
		end
	}
end