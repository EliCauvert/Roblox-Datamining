-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceAnalytics").Parent.UnifiedEventEnums)
local UnifiedEventLogEnumsModule = require(script.Parent.UnifiedEventLogEnums)

return {
	AVATAR_EVENT_COUNTER_NAME = {
		AXEquipAsset = "AXEquipAsset",
		AXUnequipAsset = "AXUnequipAsset",
		AXEquipBackground = "AXEquipBackground",
		AXUnequipBackground = "AXUnequipBackground",
		AXTryOnBackground = "AXTryOnBackground",
		AXRemoveTryOnBackground = "AXRemoveTryOnBackground",
		AXCreateCostume = "AXCreateCostume",
		AXCreateMakeupLook = "AXCreateMakeupLook",
		AXColorPickerChanged = "AXColorPickerChanged",
		AXCameraEnabled = "AXCameraEnabled",
		AXCameraDisabled = "AXCameraDisabled",
		AXUpdateProfilePicture = "AXUpdateProfilePicture",
		AXPurchaseAsset = "AXPurchaseAsset",
		AXPurchaseBundle = "AXPurchaseBundle",
		CatalogPurchaseShownEnableTwoStepAuth = "CatalogPurchaseShownEnableTwoStepAuth",
		CatalogPurchaseShownTwoStepAuth = "CatalogPurchaseShownTwoStepAuth",
		CatalogPurchaseFailedShowTwoStepAuth = "CatalogPurchaseFailedShowTwoStepAuth",
		CatalogPurchaseCompletedTwoStepAuth = "CatalogPurchaseCompletedTwoStepAuth",
		CatalogPurchaseInvalidatedTwoStepAuth = "CatalogPurchaseInvalidatedTwoStepAuth",
		CatalogPurchaseAbandonedTwoStepAuth = "CatalogPurchaseAbandonedTwoStepAuth",
		CatalogPurchaseLoadFailedTwoStepAuth = "CatalogPurchaseLoadFailedTwoStepAuth",
		SupportRegionAvatarOverlayControlPressed = "SupportRegionAvatarOverlay_ControlPressed",
		SupportRegionAvatarOverlayDialogShown = "SupportRegionAvatarOverlay_DialogShown",
		SupportRegionAvatarOverlayPageView = "SupportRegionAvatarOverlay_PageView"
	},
	AVATAR_EDITOR_SERVICE_ERRORS = {
		GetRecommendedAssets = "AvatarEditorServiceGetRecommendedAssetsError",
		GetOutfits = "AvatarEditorServiceGetOutfitsError",
		CreateOutfit = "AvatarEditorServiceCreateOutfitError",
		GetAvatarRules = "AvatarEditorServiceGetAvatarRulesError",
		GetInventory = "AvatarEditorServiceGetInventoryError",
		SearchCatalog = "AvatarEditorServiceSearchCatalogError",
		GetBatchItemDetails = "AvatarEditorServiceGetBatchItemDetailsError",
		GetRecommendedBundles = "AvatarEditorServiceGetRecommendedBundlesError",
		NoPromptSetFavorite = "AvatarEditorServiceNoPromptSetFavoriteError",
		NoPromptSaveAvatarThumbnailCustomization = "AvatarEditorServiceNoPromptSaveAvatarThumbnailCustomizationError",
		NoPromptCreateOutfit = "AvatarEditorServiceNoPromptCreateOutfitError",
		GetOutfitDetails = "AvatarEditorServiceGetOutfitDetailsError",
		FetchAssetOrBundleInfo = "AvatarEditorServiceFetchAssetOrBundleInfoError",
		FetchBundleInfo = "AvatarEditorServiceFetchBundleInfoError",
		GetAssetFavorite = "AvatarEditorServiceGetAssetFavoriteError",
		GetBundleFavorite = "AvatarEditorServiceGetBundleFavoriteError",
		SetBundleFavorite = "AvatarEditorServiceSetBundleFavoriteError",
		SetAssetFavorite = "AvatarEditorServiceSetAssetFavoriteError",
		ConformToAvatarRules = "AvatarEditorServiceConformToAvatarRulesError",
		NoPromptSaveAvatar = "AvatarEditorServiceNoPromptSaveAvatarError",
		PromptSaveAvatarCompleted = "AvatarEditorServicePromptSaveAvatarCompletedError",
		NoPromptApplyProfileConfiguration = "AvatarEditorServiceNoPromptApplyProfileConfigurationError",
		PromptApplyProfileConfigurationCompleted = "AvatarEditorServicePromptApplyProfileConfigurationCompletedError",
		GetProfileConfiguration = "AvatarEditorServiceGetProfileConfigurationError"
	},
	AVATAR_EDITOR_SERVICE_EVENTS = {
		GetRecommendedAssets = "AvatarEditorServiceGetRecommendedAssets",
		GetOutfits = "AvatarEditorServiceGetOutfits",
		NoPromptCreateOutfit = "AvatarEditorServiceNoPromptCreateOutfit",
		GetAvatarRules = "AvatarEditorServiceGetAvatarRules",
		GetInventory = "AvatarEditorServiceGetInventory",
		SearchCatalog = "AvatarEditorServiceSearchCatalog",
		GetBatchItemDetails = "AvatarEditorServiceGetBatchItemDetails",
		GetRecommendedBundles = "AvatarEditorServiceGetRecommendedBundles",
		NoPromptSetFavorite = "AvatarEditorServiceNoPromptSetFavorite",
		NoPromptSaveAvatarThumbnailCustomization = "AvatarEditorServiceNoPromptSaveAvatarThumbnailCustomization",
		GetOutfitDetails = "AvatarEditorServiceGetOutfitDetails",
		GetItemDetails = "AvatarEditorServiceGetItemDetails",
		GetFavorite = "AvatarEditorServiceGetFavorite",
		CheckApplyDefaultClothing = "AvatarEditorServiceCheckApplyDefaultClothing",
		NoPromptSaveAvatar = "AvatarEditorServiceNoPromptSaveAvatar",
		NoPromptApplyProfileConfiguration = "AvatarEditorServiceNoPromptApplyProfileConfiguration",
		GetProfileConfiguration = "AvatarEditorServiceGetProfileConfiguration",
		CreateMakeupLook = "AvatarEditorServiceCreateMakeupLook"
	},
	AVATAR_EDITOR_SERVICE_COUNTER_STATUS = {
		Request = "request",
		Success = "success",
		Error = "error"
	},
	IMPRESSIONS_EVENTS = {
		AvatarItems = "avatarItemImpressions",
		AvatarItemsCatalog = "avatarItemImpressionsCatalog"
	},
	TIMED_OPTION_BY_DAYS = {
		[3] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_3,
		[7] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_7,
		[14] = UnifiedEventLogEnumsModule.MarketplaceTimedOption.DAYS_14
	}
}