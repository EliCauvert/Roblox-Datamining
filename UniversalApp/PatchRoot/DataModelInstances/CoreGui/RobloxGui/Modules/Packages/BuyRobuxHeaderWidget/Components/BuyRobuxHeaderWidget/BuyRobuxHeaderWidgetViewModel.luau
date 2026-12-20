local RuntimeHostModule = require(script:FindFirstAncestor("Components").Parent.Parent.Host.RuntimeHost)

return function(p1)
	-- upvalues: RuntimeHostModule (copy)
	p1.whileAttached(function(_) end)
	
	return {
		onActivated = function()
			-- upvalues: RuntimeHostModule (upval)
			RuntimeHostModule.getRuntimeHost().showDialog({
				route = "PortPlaceholder",
				routeParameters = { surface = "PurchaseRobux" }
			})
		end
	}
end