-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	TempRnSwitchNavigatorName = "RootSwitchNavigator",
	HomeContainerName = if require(script:FindFirstAncestor("NavigationRodux").Parent.SharedFlags).FFlagAppIaHomeSubTab then "HomeContainer" else nil
}