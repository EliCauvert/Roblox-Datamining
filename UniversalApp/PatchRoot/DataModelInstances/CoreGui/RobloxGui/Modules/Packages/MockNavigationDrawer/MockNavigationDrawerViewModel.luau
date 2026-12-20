local Parent = script:FindFirstAncestor("MockNavigationDrawer").Parent
local OpenHeldRouteModule = require(Parent.MarginFixture.openHeldRoute)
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
	-- upvalues: SignalsModule (copy), Frozen (copy), OpenHeldRouteModule (copy)
	return {
		items = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p1)
			-- upvalues: OpenHeldRouteModule (upval)
			OpenHeldRouteModule(p1)
		end
	}
end