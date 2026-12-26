-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local SignalsModule = require(ProgressLoading.Parent.Signals)
local CreateDeferredAssetStoreModule = require(script.Parent.createDeferredAssetStore)
local EngineFeatureEnableDeferredAssetManagerServiceModule = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)

return SignalsModule.createComputed(function()
	-- upvalues: EngineFeatureEnableDeferredAssetManagerServiceModule (copy), CreateDeferredAssetStoreModule (copy)
	if EngineFeatureEnableDeferredAssetManagerServiceModule then
		return CreateDeferredAssetStoreModule()
	else
		return nil
	end
end)