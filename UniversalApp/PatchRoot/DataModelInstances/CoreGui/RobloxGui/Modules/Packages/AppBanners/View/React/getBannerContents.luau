return require(script:FindFirstAncestor("AppBanners").Parent.Data.hostScopedRegistry)("AppBanners.bannerContentRegistry", function(Callback)
	return Callback()
end)