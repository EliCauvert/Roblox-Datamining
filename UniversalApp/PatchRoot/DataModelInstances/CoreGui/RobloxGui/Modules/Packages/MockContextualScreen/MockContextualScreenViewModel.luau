local Parent = script:FindFirstAncestor("MockContextualScreen").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local OpenHeldRouteModule = require(Parent.MarginFixture.openHeldRoute)
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	{ name = "MockPageDiscovery", label = "Page Discovery" },
	{ name = "MockPageDetail", label = "Page Detail" }
})

return function(p1)
	-- upvalues: CreateChildrenModule (copy), SignalsModule (copy), Frozen (copy), OpenHeldRouteModule (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		links = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p2)
			-- upvalues: OpenHeldRouteModule (upval)
			OpenHeldRouteModule(p2)
		end
	}
end