-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

game:DefineFastString("MomentsEmojiFallbackCatalogJSON", (game:GetService("HttpService"):JSONEncode(require(script:FindFirstAncestor("DataHydration").Moments.Util.compiledMomentsEmojiFallbackCatalog).COMPILED_MOMENTS_EMOJI_FALLBACK_API_PAYLOAD)))

return function()
	return game:GetFastString("MomentsEmojiFallbackCatalogJSON")
end