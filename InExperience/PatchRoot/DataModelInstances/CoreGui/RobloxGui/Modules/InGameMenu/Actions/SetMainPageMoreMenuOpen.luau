-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator("SET_MORE_MENU_OPEN", function(IsMainPageMoreMenuOpen)
	return { isMainPageMoreMenuOpen = IsMainPageMoreMenuOpen }
end)