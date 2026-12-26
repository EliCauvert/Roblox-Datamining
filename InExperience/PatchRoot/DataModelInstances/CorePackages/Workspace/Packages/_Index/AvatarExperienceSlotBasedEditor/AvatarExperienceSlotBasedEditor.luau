-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local _ = require(script.Types)
local _ = require(script.Hooks.useSlotItemCardBreakpoints)
local _ = require(script.Enums.InventorySearchSortOption)

return {
	Components = {
		SlotItemCard = require(script.Components.SlotItemCard),
		SlotItemCardFooter = require(script.Components.SlotItemCardFooter),
		SlotCircularGradientFrame = require(script.Components.SlotCircularGradientFrame),
		SlotItemCardThumbnail = require(script.Components.SlotItemCardThumbnail),
		ClearAllButton = require(script.Components.ClearAllButton),
		CloseableHeader = require(script.Components.CloseableHeader),
		AXPartialPageModal = require(script.Components.AXPartialPageModal),
		OutfitDetailsActionBar = require(script.Components.OutfitDetails.ActionBar.OutfitDetailsActionBarContainer),
		OutfitDetailsTopBar = require(script.Components.OutfitDetails.TopBar.OutfitDetailsTopBarContainer),
		InventorySearchTopBar = require(script.Components.InventorySearchTopBar.InventorySearchTopBarContainer)
	},
	Hooks = {
		useSlotItemCardBreakpoints = require(script.Hooks.useSlotItemCardBreakpoints),
		useSlotCustomizeFtux = require(script.Hooks.useSlotCustomizeFtux),
		useInventorySearchQuery = require(script.Hooks.useInventorySearchQuery)
	},
	Context = {
		SlotBasedEditorContext = require(script.Context.SlotBasedEditorContext),
		useSlotBasedEditorContext = require(script.Context.useSlotBasedEditorContext),
		AvatarEditorStores = require(script.Context.AvatarEditorStores),
		useAvatarEditorStores = require(script.Context.useAvatarEditorStores)
	},
	Stores = {
		createCategoryInventoryStore = require(script.Stores.createCategoryInventoryStore),
		createSortAndFiltersStore = require(script.Stores.createSortAndFiltersStore),
		createInventorySearchStore = require(script.Stores.createInventorySearchStore),
		createAvatarEditorStores = require(script.Stores.createAvatarEditorStores),
		createSlotBasedEditorStore = require(script.Stores.createSlotBasedEditorStore),
		createStaleInventoryGrantStore = require(script.Stores.createStaleInventoryGrantStore),
		createThumbnailLatencyStore = require(script.Stores.createThumbnailLatencyStore),
		getStaleInventoryGrantStore = require(script.Stores.getStaleInventoryGrantStore)
	},
	Enums = {
		ScreenLayout = require(script.Enums.ScreenLayout),
		Categories = require(script.Enums.Categories),
		ItemView = require(script.Enums.ItemView),
		NavigationParams = require(script.Enums.NavigationParams),
		InventorySorts = require(script.Enums.InventorySorts),
		InventoryFilters = require(script.Enums.InventoryFilters),
		InventoryItemAvailability = require(script.Enums.InventoryItemAvailability),
		InventoryItemType = require(script.Enums.InventoryItemType),
		SlotType = require(script.Enums.SlotType)
	},
	Constants = require(script.Constants),
	InventorySearchConstants = require(script.InventorySearchConstants),
	Utils = {
		buildStringsToLocalize = require(script.Utils.buildStringsToLocalize),
		buildSlots = require(script.Utils.buildSlots),
		getAssetTypesByCategory = require(script.Utils.getAssetTypesByCategory),
		buildBodySlotViewportProps = require(script.Utils.buildBodySlotViewportProps),
		getRemainingTimeFromExpiration = require(script.Utils.getRemainingTimeFromExpiration),
		buildSlotCategoryTabItems = require(script.Utils.buildSlotCategoryTabItems),
		buildSlotCategoryLocalizationKeys = require(script.Utils.buildSlotCategoryLocalizationKeys),
		buildSearchAvatarInventoryQuery = require(script.Utils.buildSearchAvatarInventoryQuery),
		toSearchableItemCategories = require(script.Utils.toSearchableItemCategories),
		getInventorySearchKey = require(script.Utils.getInventorySearchKey),
		getInventorySearchFetchKey = require(script.Utils.getInventorySearchFetchKey),
		getActiveInventoryStore = require(script.Utils.getActiveInventoryStore)
	},
	["jest.config"] = script["jest.config"]
}