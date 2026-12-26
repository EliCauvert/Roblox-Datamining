-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local TModule = require(DataHydration.Parent.t)
local _ = require(DataHydration.DataHydrationTypes)

return {
	mediaAssetResponseItemValidator = TModule.interface({
		imageId = TModule.optional(TModule.union(TModule.number, TModule.string)),
		assetTypeId = TModule.optional(TModule.number),
		videoId = TModule.optional(TModule.union(TModule.number, TModule.string)),
		videoHash = TModule.optional(TModule.string),
		videoTitle = TModule.optional(TModule.string)
	})
}