-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	useAppShortcutBarHeight = require(script.useAppShortcutBarHeight),
	useIsStickyShortcutBarEnabled = require(script.useIsStickyShortcutBarEnabled),
	useShortcutBarVisible = require(script:FindFirstAncestor("AppShortcutBar").Stores.GetShortcutBarStatusStore)(false).useShortcutBarVisible
}