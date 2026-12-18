local Parent = script.Parent
local _ = require(script.Types)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagAXIaBEnableShopContext = require(Parent.AvatarExperienceFlags).FFlagAXIaBEnableShopContext
local FFlagSocialEnableProfileInspectAndBuy1 = FFlagSocialEnableProfileInspectAndBuy or FFlagAXIaBEnableShopContext
local FFlagInspectAndBuyPackageLazyExportsModule = require(script.Flags.FFlagInspectAndBuyPackageLazyExports)

return {
	Enums = {
		PriceStatus = require(script.Enums.PriceStatus),
		ViewType = require(script.Enums.ViewType),
		InspectAndBuyVersion = require(script.Enums.InspectAndBuyVersion)
	},
	Utils = if FFlagInspectAndBuyPackageLazyExportsModule then nil else {
		getPriceStatus = require(script.Utils.getPriceStatus),
		getPriceStatusInShop = if FFlagSocialEnableProfileInspectAndBuy1 then require(script.Utils.getPriceStatusInShop) else nil,
		getPriceLineContent = if FFlagSocialEnableProfileInspectAndBuy1 then require(script.Utils.getPriceLineContent) else nil,
		getViewType = require(script.Utils.getViewType),
		applyTryOnItemToHumanoidDescription = require(script.Utils.applyTryOnItemToHumanoidDescription),
		convertAssetInfoToItemData = require(script.Utils.convertAssetInfoToItemData),
		convertBundleInfoToItemData = require(script.Utils.convertBundleInfoToItemData),
		itemDetailsUtils = require(script.Utils.itemDetailsUtils),
		buildBulkPurchaseAnalyticsPayload = require(script.Utils.buildBulkPurchaseAnalyticsPayload),
		buildItemDataFromAXRodux = require(script.Utils.buildItemDataFromAXRodux),
		getTryOnItemsTotalPrice = require(script.Utils.getTryOnItemsTotalPrice),
		selectItemDataForTryOnItems = require(script.Utils.selectItemDataForTryOnItems),
		formatNumber = require(script.Utils.formatNumber)
	},
	Hooks = if FFlagInspectAndBuyPackageLazyExportsModule then nil else {
		useViewBreakpoints = require(script.Hooks.useViewBreakpoints),
		useResponsivePanelLayoutProps = require(script.Components.useResponsivePanelLayoutProps),
		useInspectAndBuyFocusNavigation = require(script.Hooks.useInspectAndBuyFocusNavigation)
	},
	Components = if FFlagInspectAndBuyPackageLazyExportsModule then nil else {
		BuyActionBar = require(script.Components.Common.BuyActionBar),
		ResponsivePanelLayout = require(script.Components.Common.ResponsivePanelLayout),
		SelectableItemCardRow = require(script.Components.Common.SelectableItemCardRow.SelectableCardRowContainer),
		SelectableItemCardList = require(script.Components.Common.SelectableItemCardList.SelectableItemCardList)
	},
	Contexts = if FFlagInspectAndBuyPackageLazyExportsModule then nil else {
		ItemSelectionStoreContext = require(script.Contexts.ItemSelectionStoreContext)
	},
	Constants = require(script.Constants),
	["jest.config"] = script["jest.config"]
}