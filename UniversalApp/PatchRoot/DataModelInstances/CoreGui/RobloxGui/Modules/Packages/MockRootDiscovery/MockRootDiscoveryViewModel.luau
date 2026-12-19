local Parent = script:FindFirstAncestor("MockRootDiscovery").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	{ name = "MockRootDetail", label = "Root Detail" },
	{
		name = "MockContextualScreen",
		label = "Contextual Screen"
	},
	{ name = "MockPageDiscovery", label = "Page Discovery" },
	{ name = "MockPageDetail", label = "Page Detail" },
	{ name = "MockGlobalPage", label = "Global Page" },
	{
		name = "MockRegionNavigation",
		label = "Region Navigation"
	},
	{ name = "MockViewSwitching", label = "View Switching" },
	{
		name = "MockAffixedPersistent",
		label = "Affixed: Persistent"
	},
	{
		name = "MockAffixedConditional",
		label = "Affixed: Conditional"
	},
	{ name = "MockBottomSheet", label = "Sheet (snap points)" },
	{
		name = "MockProgressivePromotion",
		label = "Progressive Promotion"
	},
	{ name = "MockCenterSheet", label = "CenterSheet" },
	{ name = "MockDialog", label = "Dialog" },
	{
		name = "MockNonDismissibleDialog",
		label = "Non-dismissible Dialog"
	}
})

return function(p1)
	-- upvalues: CreateChildrenModule (copy), SignalsModule (copy), Frozen (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		message = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			local DataResult = p1.data(p2)
			local Message = if type(DataResult) == "table" then DataResult.message else nil
			
			return if typeof(Message) == "string" then Message else nil
		end),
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