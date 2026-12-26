-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AXInventoryRecentSearchesStorageKeyEngineFeature = game:GetEngineFeature("AXInventoryRecentSearchesStorageKey")

return require(script.Parent.createRecentSearchTermsStorage)("AXInventoryRecentSearches", {
	useMemoryStorage = game:DefineFastFlag("AXInventoryRecentSearchesUseMemStorageDev", false) or not AXInventoryRecentSearchesStorageKeyEngineFeature
})