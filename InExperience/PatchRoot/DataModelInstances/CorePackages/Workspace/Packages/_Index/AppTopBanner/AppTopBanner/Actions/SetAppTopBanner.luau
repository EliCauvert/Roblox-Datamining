-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script:FindFirstAncestor("AppTopBanner").Parent.Rodux).makeActionCreator(script.Name, function(Expanded, AppTopBannerType, AppTopBannerContentProps, OnAppTopBannerClick, AppTopBannerContentHeight)
	return {
		expanded = Expanded,
		appTopBannerType = AppTopBannerType,
		appTopBannerContentProps = AppTopBannerContentProps,
		onAppTopBannerClick = OnAppTopBannerClick,
		appTopBannerContentHeight = AppTopBannerContentHeight
	}
end)