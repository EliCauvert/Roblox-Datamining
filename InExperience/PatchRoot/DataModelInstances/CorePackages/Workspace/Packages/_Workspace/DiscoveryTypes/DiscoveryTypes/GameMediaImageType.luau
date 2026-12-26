-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	Image = 1,
	YouTubeVideo = 33,
	GamePreviewVideo = 86,
	Video = if require(script:FindFirstAncestor("DiscoveryTypes").Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryVideoPreview then 62 else nil
}