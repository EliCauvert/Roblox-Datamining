-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local SectionTitleModule = require(InExperienceShop.Components.SectionTitle)
local ItemGridModule = require(InExperienceShop.Components.ItemGrid)
local ShopItemTileModule = require(InExperienceShop.Components.ShopItemTile)
local RobuxPackageTileContainerModule = require(InExperienceShop.Components.RobuxPackageTileContainer)
local _ = require(InExperienceShop.Components.ItemRow)
local ConstantsModule = require(InExperienceShop.Constants)
local ComputeRobuxPackageMediaHeightScaleFunction = require(InExperienceShop.Components.computeShopRowTileWidths).computeRobuxPackageMediaHeightScale
local FFlagEnableCategoryLoggingInShopModule = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local AnalyticsModule = require(InExperienceShop.Analytics)
local ShopPageType = if AnalyticsModule then AnalyticsModule.Constants.ShopPageType else nil
local ShopPageType1 = require(InExperienceShop.Analytics.Constants).ShopPageType
local UseShopImpressionsDetectorModule = require(InExperienceShop.Hooks.useShopImpressionsDetector)
local _ = require(InExperienceShop.Types)

local function shopItemTileFlexItem(GrowRatio)
	return {
		ShrinkRatio = 1,
		FlexMode = Enum.UIFlexMode.Custom,
		GrowRatio = GrowRatio,
		ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	}
end

local function explicitWidthFlexItem()
	return {
		GrowRatio = 0,
		ShrinkRatio = 0,
		FlexMode = Enum.UIFlexMode.None,
		ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	}
end

local function resolveTileWidth(p1, LayoutOrder, p2) --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	return if p2 == nil or p2.rowWidth <= 0 then nil elseif p2.isFeaturedDoubleWidthRobux(p1, LayoutOrder) and p2.featuredRobuxWidth ~= nil then p2.featuredRobuxWidth else p2.shopWidth
end

local function resolveRobuxMediaHeightScale(p1)
	-- upvalues: ComputeRobuxPackageMediaHeightScaleFunction (copy)
	if p1 == nil or p1.shopWidth <= 0 then
		return nil
	else
		return ComputeRobuxPackageMediaHeightScaleFunction(p1.shopWidth, p1.gap)
	end
end

local function tileWrapperProps(XOffset: number, GrowRatio)
	return if XOffset == nil or not (XOffset > 0) then {
		tag = "size-full-0 auto-y",
		Size = UDim2.fromOffset(0, 0),
		flexItem = {
			ShrinkRatio = 1,
			FlexMode = Enum.UIFlexMode.Custom,
			GrowRatio = GrowRatio,
			ItemLineAlignment = Enum.ItemLineAlignment.Stretch
		}
	} else {
		tag = "size-full-0 auto-y",
		Size = UDim2.fromOffset(XOffset, 0),
		flexItem = {
			GrowRatio = 0,
			ShrinkRatio = 0,
			FlexMode = Enum.UIFlexMode.None,
			ItemLineAlignment = Enum.ItemLineAlignment.Stretch
		}
	}
end

local function shopItemFromRobuxPackage(p1)
	return {
		id = p1.id,
		name = tostring(p1.robuxAmount),
		thumbnail = p1.robuxImage
	}
end

local function getTileLoggingProps(GridPositionColumn, p1, CategoryId, CategoryType, StableCategoryId, CategoryGroup, CategoryName)
	return {
		categoryId = CategoryId,
		categoryType = CategoryType,
		stableCategoryId = StableCategoryId,
		categoryGroup = CategoryGroup,
		categoryName = CategoryName,
		gridPositionRow = if p1 then p1.gridPositionRow else nil,
		gridPositionColumn = GridPositionColumn
	}
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseShopImpressionsDetectorModule (copy), ShopPageType (copy), ReactModule (copy), ConstantsModule (copy), FFlagEnableCategoryLoggingInShopModule (copy), tileWrapperProps (copy), View (copy), RobuxPackageTileContainerModule (copy), ComputeRobuxPackageMediaHeightScaleFunction (copy), ShopItemTileModule (copy), ShopPageType1 (copy), SectionTitleModule (copy), ItemGridModule (copy), resolveTileWidth (copy)
	local Enabled: boolean = Frame.robuxPackages ~= nil and #Frame.robuxPackages > 0
	local FeaturedRobuxPackage = Frame.featuredRobuxPackage
	local HasFeaturedRobuxPackage = FeaturedRobuxPackage ~= nil
	local OnItemActivated = Frame.onItemActivated
	local UseShopImpressionsDetectorModuleResult = UseShopImpressionsDetectorModule({
		pageType = if ShopPageType then ShopPageType.Home else "",
		isPageActive = Frame.isPageVisible ~= false,
		externalScrollSignal = Frame.scrollImpressionsSignal
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), Frame (copy), ConstantsModule (upval)
		if Enabled then
			local RobuxPackages = Frame.robuxPackages
			local Smallest = math.min(#RobuxPackages, ConstantsModule.ITEMS_PER_SECTION, (math.floor(Frame.itemsPerRow / 2)))
			local Buffer = table.create(Smallest)
			
			for i = 1, Smallest do
				local RobuxPackage = RobuxPackages[i]
				Buffer[i] = {
					id = RobuxPackage.id,
					name = tostring(RobuxPackage.robuxAmount),
					thumbnail = RobuxPackage.robuxImage
				}
			end
			return Buffer
		else
			if Frame.featuredRobuxPackage == nil then
				return table.move(Frame.items, 1, math.min(#Frame.items, ConstantsModule.ITEMS_PER_SECTION, Frame.itemsPerRow), 1, {})
			end
			local Smallest = math.min(#Frame.items, ConstantsModule.ITEMS_PER_SECTION, (math.max(Frame.itemsPerRow - 2, 0)))
			local Buffer = table.create(Smallest + 1)
			local FeaturedRobuxPackage = Frame.featuredRobuxPackage
			Buffer[1] = {
				id = FeaturedRobuxPackage.id,
				name = tostring(FeaturedRobuxPackage.robuxAmount),
				thumbnail = FeaturedRobuxPackage.robuxImage
			}
			
			for i = 1, Smallest do
				Buffer[i + 1] = Frame.items[i]
			end
			return Buffer
		end
	end, {
		Frame.items, Frame.robuxPackages, Frame.featuredRobuxPackage,
		Frame.itemsPerRow, Enabled, HasFeaturedRobuxPackage
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), Frame (copy)
		if Enabled then
			local T = {}
			
			for _, RobuxPackage in Frame.robuxPackages do
				T[RobuxPackage.id] = RobuxPackage
			end
			return T
		elseif Frame.featuredRobuxPackage == nil then
			return nil
		else
			local FeaturedRobuxPackage = Frame.featuredRobuxPackage
			
			return { [FeaturedRobuxPackage.id] = FeaturedRobuxPackage }
		end
	end, { Frame.robuxPackages, Frame.featuredRobuxPackage, Enabled })
	local UseResult = ReactModule.useCallback(function(p1, LayoutOrder, p2)
		-- upvalues: Frame (copy), FFlagEnableCategoryLoggingInShopModule (upval), UseMemoResult1 (copy), Enabled (copy), HasFeaturedRobuxPackage (copy), tileWrapperProps (upval), ReactModule (upval), View (upval), RobuxPackageTileContainerModule (upval), OnItemActivated (copy), ComputeRobuxPackageMediaHeightScaleFunction (upval), ShopPageType (upval), ShopItemTileModule (upval), OnItemActivated (copy), ShopPageType1 (upval), resolveTileWidth (upval)
		local Data = {
			categoryId = Frame.sectionId,
			categoryType = if FFlagEnableCategoryLoggingInShopModule then Frame.categoryType else nil,
			stableCategoryId = if FFlagEnableCategoryLoggingInShopModule then Frame.stableCategoryId else nil,
			categoryGroup = if FFlagEnableCategoryLoggingInShopModule then Frame.categoryGroup else nil,
			categoryName = if FFlagEnableCategoryLoggingInShopModule then Frame.categoryName else nil,
			gridPositionRow = if p2 then p2.gridPositionRow else nil,
			gridPositionColumn = LayoutOrder
		}
		local UseMemoResultEntry = if UseMemoResult1 == nil then nil else UseMemoResult1[p1.id]
		
		if UseMemoResultEntry == nil then
			local TileWrapperPropsResult = tileWrapperProps(resolveTileWidth(p1, LayoutOrder, p2), 1)
			
			return ReactModule.createElement(View, {
				tag = TileWrapperPropsResult.tag,
				Size = TileWrapperPropsResult.Size,
				flexItem = TileWrapperPropsResult.flexItem,
				LayoutOrder = LayoutOrder
			}, {
				Tile = ReactModule.createElement(ShopItemTileModule, {
					itemId = p1.id,
					itemType = p1.itemType,
					name = p1.name,
					thumbnail = p1.thumbnail,
					price = p1.price,
					userBasePriceInRobux = p1.userBasePriceInRobux,
					universeId = p1.universeId,
					categoryId = Data.categoryId,
					categoryType = Data.categoryType,
					stableCategoryId = Data.stableCategoryId,
					categoryGroup = Data.categoryGroup,
					categoryName = Data.categoryName,
					gridPositionRow = Data.gridPositionRow,
					gridPositionColumn = Data.gridPositionColumn,
					onItemActivated = OnItemActivated,
					shopPageType = if ShopPageType1 then ShopPageType1.Home else nil
				})
			})
		else
			local Enabled1 = Enabled or HasFeaturedRobuxPackage and LayoutOrder == 1
			local TileWrapperPropsResult = tileWrapperProps(resolveTileWidth(p1, LayoutOrder, p2), if Enabled1 then 2 else 1)
			
			return ReactModule.createElement(View, {
				tag = TileWrapperPropsResult.tag,
				Size = TileWrapperPropsResult.Size,
				flexItem = TileWrapperPropsResult.flexItem,
				LayoutOrder = LayoutOrder
			}, {
				Tile = ReactModule.createElement(RobuxPackageTileContainerModule, {
					pkg = UseMemoResultEntry,
					paymentSessionId = Frame.paymentSessionId,
					bonusJwt = Frame.bonusJwt,
					onBonusItemActivated = OnItemActivated,
					mediaHeightScale = if p2 == nil or p2.shopWidth <= 0 then nil else ComputeRobuxPackageMediaHeightScaleFunction(p2.shopWidth, p2.gap),
					categoryId = Data.categoryId,
					categoryType = Frame.categoryType,
					stableCategoryId = Data.stableCategoryId,
					categoryGroup = Data.categoryGroup,
					categoryName = Data.categoryName,
					gridPositionRow = Data.gridPositionRow,
					gridPositionColumn = Data.gridPositionColumn,
					shopPageType = if ShopPageType then ShopPageType.Home else nil
				})
			})
		end
	end, {
		UseMemoResult1, OnItemActivated, OnItemActivated, Enabled,
		HasFeaturedRobuxPackage, Frame.paymentSessionId, Frame.bonusJwt,
		Frame.sectionId, Frame.categoryType, Frame.stableCategoryId,
		Frame.categoryGroup, Frame.categoryName
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), HasFeaturedRobuxPackage (copy), FeaturedRobuxPackage (copy)
		if Enabled then
			return function(_, _): boolean
				return true
			end
		elseif HasFeaturedRobuxPackage then
			local Id = FeaturedRobuxPackage.id
			
			return function(p1, p2): boolean
				-- upvalues: Id (copy)
				return p2 == 1 and p1.id == Id
			end
		else
			return nil
		end
	end, { Enabled, HasFeaturedRobuxPackage, FeaturedRobuxPackage })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		if Frame.onCategoryActivated then
			Frame.onCategoryActivated(Frame.sectionId)
		end
	end, { Frame.sectionId, Frame.onCategoryActivated })
	
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y padding-bottom-xlarge",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Title = ReactModule.createElement(SectionTitleModule, {
			LayoutOrder = 1,
			title = Frame.title,
			onActivated = if Frame.onCategoryActivated then UseResult1 else nil
		}),
		Grid = ReactModule.createElement(ItemGridModule, {
			LayoutOrder = 2,
			items = UseMemoResult,
			itemsPerRow = Frame.itemsPerRow,
			sectionId = Frame.sectionId,
			onItemActivated = OnItemActivated,
			renderTile = UseResult,
			isFeaturedDoubleWidthRobux = UseMemoResult2,
			gridRef = UseShopImpressionsDetectorModuleResult.gridRef,
			onGridLayoutChange = UseShopImpressionsDetectorModuleResult.onLayoutChange
		}),
		ImpressionsDetector = UseShopImpressionsDetectorModuleResult.impressionsDetector
	})
end)