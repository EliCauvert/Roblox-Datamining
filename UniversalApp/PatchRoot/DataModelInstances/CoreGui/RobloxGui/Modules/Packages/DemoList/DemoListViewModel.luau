local Parent = script:FindFirstAncestor("DemoList").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local DemoSessionModule = require(Parent.RobloxAppHost.demoSession)

return function(p1)
	-- upvalues: CreateChildrenModule (copy), DemoSessionModule (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		groups = DemoSessionModule.groups,
		templateWide = DemoSessionModule.templateWide,
		fixturesOn = DemoSessionModule.fixtures,
		onSelect = function(p2)
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().navigation.navigate(p2)
		end,
		onToggleFixtures = function()
			-- upvalues: DemoSessionModule (upval)
			DemoSessionModule.setFixtures(not DemoSessionModule.fixtures(false))
		end,
		onReload = DemoSessionModule.reload
	}
end