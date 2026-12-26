-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	Game = "Game",
	CatalogAsset = "CatalogAsset",
	CatalogBundle = "CatalogBundle",
	RecommendedFriend = "RecommendedFriend",
	GameCoPlay = "GameCoPlay",
	TrendingSearches = "TrendingSearches",
	Song = "Song",
	AdLink = if require(script:FindFirstAncestor("DiscoveryTypes").Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning then "AdLink" else nil
}