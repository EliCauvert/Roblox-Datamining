local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)

return (require(Parent.Host.HostScope).declare("AppShell.neverOpenKey", function()
	-- upvalues: SignalsModule (copy)
	return (SignalsModule.createSignal(nil))
end))