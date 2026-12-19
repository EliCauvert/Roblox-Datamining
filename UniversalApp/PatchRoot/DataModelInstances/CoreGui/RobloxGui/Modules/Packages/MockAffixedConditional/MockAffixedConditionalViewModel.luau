local CreateChildrenModule = require(script:FindFirstAncestor("MockAffixedConditional").Parent.MarginFixture.createChildren)

return function(p1)
	-- upvalues: CreateChildrenModule (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu
	}
end