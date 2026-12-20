local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return function(p1)
	local NavigationStructure = p1.shell.navigationStructure
	NavigationStructure.offer({
		version = 1,
		routes = { DebugSettings = { region = "support" } }
	})
	NavigationStructure.applyAtSignIn()
	p1.shell.commands.navigate("DebugSettings", nil)
end