-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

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
local List = {
	{
		testId = "--avatar-workshop-itemcard-pinned-badge",
		corner = CornerModule.TopRight,
		name = IconName.Pin,
		variant = FoundationModule.Enums.IconVariant.Filled
	}
}
local List1 = {
	{
		testId = "avatar-workshop-compatibility-flag",
		corner = CornerModule.TopLeft,
		name = IconName.CircleI
	}
}
local List2 = { List1[1], List[1] }

local function getCornerIcons(p1) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagAXAvatarWorkshopPinningModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), List2 (copy), List1 (copy), List (copy)
	local IsPinned = FFlagAXAvatarWorkshopPinningModule and p1.isPinned
	
	return if FFlagAvatarWorkshopCompatibilityWarningsModule and p1.showCompatibilityFlag then if IsPinned then List2 else List1 elseif IsPinned then List else nil
end

local function renderItem(p1, TileShape, IsShowPresetBanner)
	-- upvalues: InventoryGridConstantsModule (copy), ReactModule (copy), AddNewCardModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), ItemCardModule (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), List2 (copy), List1 (copy), List (copy), getCornerIcons (copy)
	if p1.id == InventoryGridConstantsModule.ADD_NEW_ITEM_ID then
		return ReactModule.createElement(AddNewCardModule, {
			onActivated = if FFlagAvatarWorkshopCompatibilityWarningsModule and IsShowPresetBanner then nil else p1.onActivated,
			tileShape = TileShape
		})
	else
		return ReactModule.createElement(ItemCardModule, {
			showDetails = false,
			image = p1.image,
			backgroundImage = if FFlagAXAvatarWorkshopOutfitBackgroundsModule then p1.backgroundImage else nil,
			title = p1.title,
			tileShape = TileShape,
			isSelected = p1.isSelected,
			cornerIcons = getCornerIcons(p1),
			onActivated = if FFlagAvatarWorkshopCompatibilityWarningsModule and IsShowPresetBanner then nil else p1.onActivated
		})
	end
end

local function keyExtractor(p1)
	return p1.id
end

local function renderFooter(p1, p2)
	-- upvalues: ReactModule (copy), FoundationModule (copy), InputSize (copy)
	if p1.isLoadingNextPage then
		return ReactModule.createElement(FoundationModule.View, { tag = "align-x-center size-full-0 auto-y padding-medium" }, {
			Loading = ReactModule.createElement(FoundationModule.Loading)
		})
	elseif p1.hasNextPageError then
		return ReactModule.createElement(FoundationModule.View, {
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
		})
	else
		return nil
	end
end

local function insetFromTop(Element, Offset)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full",
		padding = { top = UDim.new(0, Offset) }
	}, { State = Element })
end

local function InventoryGridContent(p1, p2)
	-- upvalues: FFlagAvatarWorkshopCompatibilityWarningsModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ItemSlotsLayoutContextModule (copy), renderItem (copy), insetFromTop (copy), FoundationModule (copy), VirtualizedGridModule (copy), keyExtractor (copy), renderFooter (copy)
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
	
	if p1.hasFetchError then
		return insetFromTop(ReactModule.createElement(FoundationModule.View, {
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
		}), ContentInsetTop)
	elseif p1.isLoadingInitialPage then
		return insetFromTop(ReactModule.createElement(FoundationModule.View, {
			tag = "align-x-center align-y-center size-full",
			testId = InventoryGridView
		}, {
			Loading = ReactModule.createElement(FoundationModule.Loading)
		}), ContentInsetTop)
	elseif p1.isEmpty then
		return insetFromTop(ReactModule.createElement(FoundationModule.View, {
			tag = "size-full padding-large",
			testId = InventoryGridView
		}, {
			EmptyState = ReactModule.createElement(FoundationModule.Empty, { text = UseLocalizationResult.noItemsOwned })
		}), ContentInsetTop)
	else
		return ReactModule.createElement(FoundationModule.View, {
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
				renderItem = UseResult,
				keyExtractor = keyExtractor,
				onEndReached = p1.onEndReached,
				onScroll = UseContextResult.onContentScrolled,
				ListFooterSlot = renderFooter(p1, UseLocalizationResult)
			})
		})
	end
end

return function(p1)
	-- upvalues: FFlagAvatarWorkshopCompatibilityWarningsModule (copy), InventoryGridContent (copy), ReactModule (copy), FoundationModule (copy), PresetAvatarsBannerModule (copy)
	if FFlagAvatarWorkshopCompatibilityWarningsModule and p1.showPresetBanner == true then
		return ReactModule.createElement(FoundationModule.View, {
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
		})
	else
		return InventoryGridContent(p1, "InventoryGridView")
	end
end