-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local EngineFeatureEnableDeferredAssetManagerServiceModule = require(script:FindFirstAncestor("ProgressLoading").Flags.EngineFeatureEnableDeferredAssetManagerService)
local DeferredAssetManagerService = if EngineFeatureEnableDeferredAssetManagerServiceModule then game:GetService("DeferredAssetManagerService") else nil

return {
	getJoiningPlaceId = function()
		-- upvalues: EngineFeatureEnableDeferredAssetManagerServiceModule (copy), DeferredAssetManagerService (copy)
		return EngineFeatureEnableDeferredAssetManagerServiceModule and DeferredAssetManagerService and DeferredAssetManagerService.JoiningPlaceId or 0
	end,
	getJoiningUniverseId = function()
		-- upvalues: EngineFeatureEnableDeferredAssetManagerServiceModule (copy), DeferredAssetManagerService (copy)
		return EngineFeatureEnableDeferredAssetManagerServiceModule and DeferredAssetManagerService and DeferredAssetManagerService.JoiningUniverseId or 0
	end
}