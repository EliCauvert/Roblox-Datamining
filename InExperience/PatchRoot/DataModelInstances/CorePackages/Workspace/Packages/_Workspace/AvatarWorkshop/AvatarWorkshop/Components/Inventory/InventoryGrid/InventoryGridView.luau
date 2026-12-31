local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local AddNewCardModule = require(AvatarWorkshop.Components.AddNewCard.AddNewCard)
local CornerModule = require(AvatarWorkshop.Enums.Corner)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAXAvatarWorkshopOutfitBackgroundsModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local ItemCardModule = require(AvatarWorkshop.Components.ItemCard.ItemCard)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local PresetAvatarsBannerModule = require(AvatarWorkshop.Components.AvatarCompatibility.PresetAvatarsBanner)
local ItemSlotsLayoutContextModule = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local _ = require(AvatarWorkshop.Constants.TileShape)
local VirtualizedGridModule = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)
local InventoryGridConstantsModule = require(script.Parent.InventoryGridConstants)
local _ = require(script.Parent.InventoryGridTypes)
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local list = {
	{
		testId = "--avatar-workshop-itemcard-pinned-badge",
		corner = CornerModule.TopRight,
		name = IconName.Pin,
		variant = FoundationModule.Enums.IconVariant.Filled
	}
}
local list1 = {
	{
		testId = "avatar-workshop-compatibility-flag",
		corner = CornerModule.TopLeft,
		name = IconName.CircleI
	}
}
local list2 = { list1[1], list[1] }

local function _(p1)
	-- upvalues: FFlagAXAvatarWorkshopPinningModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), list2 (copy), list1 (copy), list (copy)
	local IsPinned = FFlagAXAvatarWorkshopPinningModule and p1.isPinned
	
	return if FFlagAvatarWorkshopCompatibilityWarningsModule and p1.showCompatibilityFlag then if IsPinned then list2 else list1 elseif IsPinned then list else nil
end

local function renderItem(p1, TileShape, IsShowPresetBanner)
	-- upvalues: InventoryGridConstantsModule (copy), ReactModule (copy), AddNewCardModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), ItemCardModule (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), list2 (copy), list1 (copy), list (copy)
	if p1.id == InventoryGridConstantsModule.ADD_NEW_ITEM_ID then
		return ReactModule.createElement(AddNewCardModule, {
			onActivated = if FFlagAvatarWorkshopCompatibilityWarningsModule and IsShowPresetBanner then nil else p1.onActivated,
			tileShape = TileShape
		})
	else
		local IsPinned = FFlagAXAvatarWorkshopPinningModule and p1.isPinned
		
		return ReactModule.createElement(ItemCardModule, {
			showDetails = false,
			image = p1.image,
			backgroundImage = if FFlagAXAvatarWorkshopOutfitBackgroundsModule then p1.backgroundImage else nil,
			title = p1.title,
			tileShape = TileShape,
			isSelected = p1.isSelected,
			cornerIcons = if FFlagAvatarWorkshopCompatibilityWarningsModule and p1.showCompatibilityFlag then if IsPinned then list2 else list1 elseif IsPinned then list else nil,
			onActivated = if FFlagAvatarWorkshopCompatibilityWarningsModule and IsShowPresetBanner then nil else p1.onActivated
		})
	end
end

local function keyExtractor(p1)
	return p1.id
end

local function renderFooter(p1, p2)
	-- upvalues: ReactModule (copy), FoundationModule (copy), InputSize (copy)
	return if p1.isLoadingNextPage then ReactModule.createElement(FoundationModule.View, { tag = "align-x-center size-full-0 auto-y padding-medium" }, {
		Loading = ReactModule.createElement(FoundationModule.Loading)
	}) elseif p1.hasNextPageError then ReactModule.createElement(FoundationModule.View, {
		tag = "col align-x-center gap-small size-full-0 auto-y padding-medium"
	}, {
		Message = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-small content-muted",
			LayoutOrder = 1,
			Text = p2.loadMoreItemsError
		}),
		Retry = ReactModule.createElement(FoundationModule.Button, {
			testId = "--avatar-workshop-inventorygrid-button-retry-next-page",
			LayoutOrder = 2,
			size = InputSize.Small,
			text = p2.tryAgain,
			onActivated = p1.onRetry
		})
	}) else nil
end

local function insetFromTop(Element, Offset)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full",
		padding = { top = UDim.new(0, Offset) }
	}, { State = Element })
end

local function InventoryGridContent(p1, p2)
	-- upvalues: FFlagAvatarWorkshopCompatibilityWarningsModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ItemSlotsLayoutContextModule (copy), renderItem (copy), insetFromTop (copy), FoundationModule (copy), VirtualizedGridModule (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), keyExtractor (copy), renderFooter (copy)
	local InventoryGridView = if FFlagAvatarWorkshopCompatibilityWarningsModule then p2 else "InventoryGridView"
	local UseLocalizationResult = UseLocalizationFunction({
		loadItemsError = "Feature.AvatarWorkshop.Message.LoadItemsError",
		loadMoreItemsError = "Feature.AvatarWorkshop.Message.LoadMoreItemsError",
		noItemsOwned = "Feature.AvatarWorkshop.Message.NoItemsOwned",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})
	local UseContextResult = ReactModule.useContext(ItemSlotsLayoutContextModule)
	local ContentInsetTop = UseContextResult.contentInsetTop
	local TileShape = p1.tileShape
	local IsShowPresetBanner = if FFlagAvatarWorkshopCompatibilityWarningsModule then p1.showPresetBanner == true else nil
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: renderItem (upval), TileShape (copy), IsShowPresetBanner (copy)
		return renderItem(p3, TileShape, IsShowPresetBanner)
	end, if FFlagAvatarWorkshopCompatibilityWarningsModule then { TileShape, IsShowPresetBanner } else { TileShape })
	
	return if p1.hasFetchError then insetFromTop(ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-large",
		testId = InventoryGridView
	}, {
		ErrorState = ReactModule.createElement(FoundationModule.Empty, {
			text = UseLocalizationResult.loadItemsError,
			button = {
				text = UseLocalizationResult.tryAgain,
				onActivated = p1.onRetry
			}
		})
	}), ContentInsetTop) elseif p1.isLoadingInitialPage then insetFromTop(ReactModule.createElement(FoundationModule.View, {
		tag = "align-x-center align-y-center size-full",
		testId = InventoryGridView
	}, {
		Loading = ReactModule.createElement(FoundationModule.Loading)
	}), ContentInsetTop) elseif p1.isEmpty then insetFromTop(ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-large",
		testId = InventoryGridView
	}, {
		EmptyState = ReactModule.createElement(FoundationModule.Empty, { text = UseLocalizationResult.noItemsOwned })
	}), ContentInsetTop) else ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-x-large",
		testId = InventoryGridView
	}, {
		Grid = ReactModule.createElement(VirtualizedGridModule, {
			data = p1.items,
			fallbackNumColumns = p1.fallbackNumColumns,
			minItemWidth = p1.minItemWidth,
			minColumns = p1.minColumns,
			lastMeasuredGridWidth = p1.lastMeasuredGridWidth,
			onGridWidthChanged = p1.onGridWidthChanged,
			rowGap = p1.rowGap,
			columnGap = p1.columnGap,
			contentPaddingTop = p1.contentPaddingY + ContentInsetTop,
			contentPaddingBottom = p1.contentPaddingY,
			selectionInsetTop = if FFlagAvatarWorkshopGamepadSupportModule then ContentInsetTop else nil,
			renderItem = UseResult,
			keyExtractor = keyExtractor,
			onEndReached = p1.onEndReached,
			onScroll = UseContextResult.onContentScrolled,
			ListFooterSlot = renderFooter(p1, UseLocalizationResult)
		})
	})
end

return function(p1)
	-- upvalues: FFlagAvatarWorkshopCompatibilityWarningsModule (copy), InventoryGridContent (copy), ReactModule (copy), FoundationModule (copy), PresetAvatarsBannerModule (copy)
	return if FFlagAvatarWorkshopCompatibilityWarningsModule and p1.showPresetBanner == true then ReactModule.createElement(FoundationModule.View, {
		tag = "col gap-medium size-full padding-top-medium",
		testId = "InventoryGridView"
	}, {
		Banner = ReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y padding-x-large",
			LayoutOrder = 1
		}, {
			Banner = ReactModule.createElement(PresetAvatarsBannerModule)
		}),
		GridContent = ReactModule.createElement(FoundationModule.View, {
			tag = "fill size-full-0",
			GroupTransparency = 0.6,
			LayoutOrder = 2,
			testId = "avatar-workshop-inventory-grid-content"
		}, {
			Grid = InventoryGridContent(p1, "avatar-workshop-inventory-grid-state")
		})
	}) else InventoryGridContent(p1, "InventoryGridView")
end