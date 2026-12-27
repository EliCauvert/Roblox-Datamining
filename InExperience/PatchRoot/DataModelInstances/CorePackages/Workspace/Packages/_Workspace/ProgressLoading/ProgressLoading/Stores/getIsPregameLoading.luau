local _ = require(script:FindFirstAncestor("ProgressLoading").Parent.Signals)
local GetDeferredAssetStoreModule = require(script.Parent.GetDeferredAssetStore)

return function(p1)
	-- upvalues: GetDeferredAssetStoreModule (copy)
	local DeferredAssetStoreModule = GetDeferredAssetStoreModule(p1)
	
	return if DeferredAssetStoreModule then DeferredAssetStoreModule.getDownloadStatus(p1) == Enum.PrefetchDownloadStatus.InProgress or DeferredAssetStoreModule.getPregameLoadingScreenOnly(p1) else false
end