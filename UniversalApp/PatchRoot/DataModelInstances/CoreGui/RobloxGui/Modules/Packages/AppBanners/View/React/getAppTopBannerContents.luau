return require(script:FindFirstAncestor("AppBanners").Parent.Data.hostScopedRegistry)("AppBanners.appTopBannerContentRegistry", function(Callback)
	return Callback()
end)