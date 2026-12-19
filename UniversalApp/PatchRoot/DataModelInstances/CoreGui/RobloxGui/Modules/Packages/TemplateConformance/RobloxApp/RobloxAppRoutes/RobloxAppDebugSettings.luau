local list = {
	{
		route = "DebugSettings",
		open = "push",
		topBarBack = true,
		leadingAction = "back"
	}
}

return table.freeze(if require(script:FindFirstAncestor("TemplateConformance").Parent.UniversalAppRoot.UniversalAppRootPatches).HomeDebugSubtab() then {} else list)