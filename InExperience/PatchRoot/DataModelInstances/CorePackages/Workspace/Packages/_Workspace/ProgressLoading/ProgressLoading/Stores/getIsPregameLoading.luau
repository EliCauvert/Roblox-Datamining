-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("ProgressLoading").Parent.Signals)
local GetDeferredAssetStoreModule = require(script.Parent.GetDeferredAssetStore)

return function(p1)
	-- upvalues: GetDeferredAssetStoreModule (copy)
	local DeferredAssetStoreModule = GetDeferredAssetStoreModule(p1)
	
	return if DeferredAssetStoreModule then DeferredAssetStoreModule.getDownloadStatus(p1) == Enum.PrefetchDownloadStatus.InProgress or DeferredAssetStoreModule.getPregameLoadingScreenOnly(p1) else false
end