local Parent = script:FindFirstAncestor("SearchLanding").Parent
local SignalsModule = require(Parent.Signals)

return (require(Parent.Host.HostScope).declare("SearchLanding.request", function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local v1 = ""
	
	return {
		appliedPartyId = Signal,
		noteRequested = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end,
		noteApplied = function()
			-- upvalues: Signal2 (copy), v1 (ref)
			Signal2(v1)
		end
	}
end))