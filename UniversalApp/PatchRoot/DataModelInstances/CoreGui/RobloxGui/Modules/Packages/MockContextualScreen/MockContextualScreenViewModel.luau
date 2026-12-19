local Parent = script:FindFirstAncestor("MockContextualScreen").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	{ name = "MockPageDiscovery", label = "Page Discovery" },
	{ name = "MockPageDetail", label = "Page Detail" }
})

return function(p1)
	-- upvalues: CreateChildrenModule (copy), SignalsModule (copy), Frozen (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		links = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p2)
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().navigation.navigate(p2)
		end
	}
end