local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local AddNewCardModule = require(AvatarWorkshop.Components.AddNewCard.AddNewCard)
local CornerModule = require(AvatarWorkshop.Enums.Corner)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAXAvatarWorkshopOutfitBackgroundsModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local ItemCardModule = require(AvatarWorkshop.Components.ItemCard.ItemCard)
local ItemSlotsLayoutContextModule = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local _ = require(AvatarWorkshop.Constants.TileShape)
local VirtualizedGridModule = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)
local InventoryGridConstantsModule = require(script.Parent.InventoryGridConstants)
local _ = require(script.Parent.InventoryGridTypes)
local InputSize = FoundationModule.Enums.InputSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local list = {
	{
		testId = "--avatar-workshop-itemcard-pinned-badge",
		corner = CornerModule.TopRight,
		name = FoundationModule.Enums.IconName.Pin,
		variant = FoundationModule.Enums.IconVariant.Filled
	}
}

local function renderItem(p1, TileShape)
	-- upvalues: InventoryGridConstantsModule (copy), ReactModule (copy), AddNewCardModule (copy), ItemCardModule (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), list (copy)
	return if p1.id == InventoryGridConstantsModule.ADD_NEW_ITEM_ID then ReactModule.createElement(AddNewCardModule, { onActivated = p1.onActivated, tileShape = TileShape }) else ReactModule.createElement(ItemCardModule, {
		showDetails = false,
		image = p1.image,
		backgroundImage = if FFlagAXAvatarWorkshopOutfitBackgroundsModule then p1.backgroundImage else nil,
		title = p1.title,
		tileShape = TileShape,
		isSelected = p1.isSelected,
		cornerIcons = if FFlagAXAvatarWorkshopPinningModule and p1.isPinned then list else nil,
		onActivated = p1.onActivated
	})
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

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), ItemSlotsLayoutContextModule (copy), renderItem (copy), insetFromTop (copy), FoundationModule (copy), VirtualizedGridModule (copy), keyExtractor (copy), renderFooter (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		loadItemsError = "Feature.AvatarWorkshop.Message.LoadItemsError",
		loadMoreItemsError = "Feature.AvatarWorkshop.Message.LoadMoreItemsError",
		noItemsOwned = "Feature.AvatarWorkshop.Message.NoItemsOwned",
		tryAgain = "Feature.AvatarWorkshop.Action.TryAgain"
	})
	local UseContextResult = ReactModule.useContext(ItemSlotsLayoutContextModule)
	local ContentInsetTop = UseContextResult.contentInsetTop
	local TileShape = p1.tileShape
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: renderItem (upval), TileShape (copy)
		return renderItem(p2, TileShape)
	end, { TileShape })
	
	return if p1.hasFetchError then insetFromTop(ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-large",
		testId = "InventoryGridView"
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
		testId = "InventoryGridView"
	}, {
		Loading = ReactModule.createElement(FoundationModule.Loading)
	}), ContentInsetTop) elseif p1.isEmpty then insetFromTop(ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-large",
		testId = "InventoryGridView"
	}, {
		EmptyState = ReactModule.createElement(FoundationModule.Empty, { text = UseLocalizationResult.noItemsOwned })
	}), ContentInsetTop) else ReactModule.createElement(FoundationModule.View, {
		tag = "size-full padding-x-large",
		testId = "InventoryGridView"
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
			renderItem = UseResult,
			keyExtractor = keyExtractor,
			onEndReached = p1.onEndReached,
			onScroll = UseContextResult.onContentScrolled,
			ListFooterSlot = renderFooter(p1, UseLocalizationResult)
		})
	})
end