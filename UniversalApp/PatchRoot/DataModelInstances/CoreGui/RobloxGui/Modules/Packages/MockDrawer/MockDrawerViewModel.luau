local Parent = script:FindFirstAncestor("MockDrawer").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1)
	-- upvalues: CreateChildrenModule (copy), GetFunction (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		onOpenDrawer = function()
			-- upvalues: GetFunction (upval), GetRuntimeHostFunction (upval)
			local GetResult = GetFunction(GetRuntimeHostFunction())
			
			if GetResult then
				GetResult.showDrawer("MockDrawer")
			end
		end
	}
end