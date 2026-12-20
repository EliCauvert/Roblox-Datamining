local Parent = script:FindFirstAncestor("SduiCollections").Parent
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local LayoutValueSetModule = require(Parent.AppComposition.LayoutValueSet)
local ResolveCanvasWidthsModule = require(Parent.AppComposition.resolveCanvasWidths)
local ResolveItemsPerRowModule = require(Parent.CollectionLayout.resolveItemsPerRow)
local ResolveCarouselPeekModule = require(Parent.CollectionViews.resolveCarouselPeek)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local RequestBudgetFunction = require(Parent.LayoutCore.textLinesHeight).requestBudget

local function contentFrameHeight(p1): number
	local ChromeLayout = p1.chromeLayout
	local Y = ChromeLayout.getContentBounds(false).min.Y
	local PaneBoundsFunction = p1.paneBounds
	local Y1 = nil
	
	if PaneBoundsFunction then
		local PaneBoundsResult = PaneBoundsFunction(false)
		Y = math.max(Y, PaneBoundsResult.min.Y)
		Y1 = PaneBoundsResult.max.Y
	else
		Y1 = ChromeLayout.getContentBounds(false).max.Y
	end
	return (math.max(Y1 - ChromeLayout.getVisibleBottomInset(false) - Y, 0))
end

return function(p1, p2, p3, p4)
	-- upvalues: GetRuntimeHostFunction (copy), GetMainCollectionLayoutStoreModule (copy), contentFrameHeight (copy), GetCompositionLayoutModule (copy), ResolveCanvasWidthsModule (copy), ResolveItemsPerRowModule (copy), LayoutValueSetModule (copy), CalculateItemWidthModule (copy), ResolveCarouselPeekModule (copy), RequestBudgetFunction (copy), HostFlagsModule (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
	local PlatformScale: number = DisplayStore.getPlatformScale(false)
	local PlatformScale1 = if PlatformScale > 0 then PlatformScale else 1
	local ItemCountsForAllCategories = MainCollectionLayoutStoreModule.getItemCountsForAllCategories(false)
	local ContentFrameHeightResultRatio = contentFrameHeight(p4) / PlatformScale1
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local Discovery = ResolveCanvasWidthsModule.canvas(CompositionLayoutModule, "discovery", MainCollectionLayoutStoreModule.getContainerWidth(false), false)
	local NewItemWidthModule = CalculateItemWidthModule(ResolveItemsPerRowModule(LayoutValueSetModule, Discovery / PlatformScale1, p1), CompositionLayoutModule.getLayout(false).gutter, 0, ResolveCanvasWidthsModule.content(Discovery, CompositionLayoutModule.getLayout(false).margin, false), {
		carouselPeek = ResolveCarouselPeekModule(Discovery, false)
	}) / PlatformScale1 * p2.Scale + p2.Offset
	local Largest = math.max(p3 or 0, 0)
	
	if Largest > 0 then
		NewItemWidthModule += RequestBudgetFunction(DisplayStore.getTextSizeOffset(false), Largest) / PlatformScale1
	end
	local NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = HostFlagsModule().FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx + 12 + NewItemWidthModule + 16
	
	return {
		items_per_row = table.clone(ItemCountsForAllCategories),
		rows_above_fold = if NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx > 0 then math.max(1, (math.floor(ContentFrameHeightResultRatio / NewFIntLuaAppSduiCarouselPlaceholderHeaderHeightPx))) + 1 else 1
	}
end