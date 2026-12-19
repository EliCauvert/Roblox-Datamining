local Parent = script:FindFirstAncestor("MockNavigationDrawer").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	{ name = "MockRootDiscovery", label = "Root Discovery" },
	{ name = "MockPageDetail", label = "Page Detail" },
	{
		name = "MockContextualScreen",
		label = "Contextual Screen"
	}
})

return function(_)
	-- upvalues: SignalsModule (copy), Frozen (copy), GetRuntimeHostFunction (copy)
	return {
		items = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p1)
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().navigation.navigate(p1)
		end
	}
end