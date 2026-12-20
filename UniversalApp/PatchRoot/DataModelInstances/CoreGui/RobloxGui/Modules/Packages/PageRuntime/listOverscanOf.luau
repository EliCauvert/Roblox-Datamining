local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local ListOverscan = p1.listOverscan
	
	return if ListOverscan == nil then SignalsModule.createComputed(function()
		return nil
	end) else ListOverscan
end