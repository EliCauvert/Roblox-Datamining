-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local TModule = require(DataHydration.Parent.t)
local _ = require(DataHydration.DataHydrationTypes)

return {
	gameMediaResponseValidator = TModule.interface({
		data = TModule.array(require(DataHydration.MediaAsset.MediaAssetStoreTypes).mediaAssetResponseItemValidator)
	})
}