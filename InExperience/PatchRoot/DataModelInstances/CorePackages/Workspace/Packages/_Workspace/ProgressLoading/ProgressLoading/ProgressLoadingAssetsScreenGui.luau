-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ProgressLoadingAssetsModule = require(script.Parent.ProgressLoadingAssets)
local ProgressLoadingTelemetryModule = require(script.Parent.ProgressLoadingTelemetry)
local GetDeferredAssetStoreModule = require(script.Parent.Stores.GetDeferredAssetStore)
local ConstantsModule = require(script.Parent.Constants)

local function getIsLoadingAssets(p1): boolean
	-- upvalues: GetDeferredAssetStoreModule (copy)
	local DeferredAssetStoreModule = GetDeferredAssetStoreModule(p1)
	
	return if DeferredAssetStoreModule then DeferredAssetStoreModule.getDownloadStatus(p1) == Enum.PrefetchDownloadStatus.InProgress else false
end

return ReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), getIsLoadingAssets (copy), ReactModule (copy), ProgressLoadingTelemetryModule (copy), ConstantsModule (copy), ProgressLoadingAssetsModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(getIsLoadingAssets)
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseSignalStateResult)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), ProgressLoadingTelemetryModule (upval), UseStateResult2 (copy)
		if UseSignalStateResult then
			ProgressLoadingTelemetryModule.logLoadingAssetsActivated()
			UseStateResult2(true)
		end
	end, { UseSignalStateResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: ProgressLoadingTelemetryModule (upval), UseStateResult2 (copy)
		ProgressLoadingTelemetryModule.logLoadingAssetsDeactivated()
		UseStateResult2(false)
	end, {})
	
	if UseStateResult then
		return ReactModule.createElement("ScreenGui", {
			Enabled = true,
			ClipToDeviceSafeArea = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			DisplayOrder = p1.displayOrder or ConstantsModule.DISPLAY_ORDER,
			ScreenInsets = Enum.ScreenInsets.None
		}, {
			ProgressLoadingAssets = ReactModule.createElement(ProgressLoadingAssetsModule, {
				isVisible = UseSignalStateResult,
				onHideComplete = UseResult
			})
		})
	else
		return nil
	end
end)