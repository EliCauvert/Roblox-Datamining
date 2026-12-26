-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local ReactModule = require(Parent.React)
local View = require(Parent.Foundation).View
local ShopItemTileModule = require(InExperienceShop.Components.ShopItemTile)
local RobuxPackageTileContainerModule = require(InExperienceShop.Components.RobuxPackageTileContainer)
local _ = require(InExperienceShop.Components.ItemRow)
local ComputeRobuxPackageMediaHeightScaleFunction = require(InExperienceShop.Components.computeShopRowTileWidths).computeRobuxPackageMediaHeightScale
local FFlagEnableCategoryLoggingInShopModule = require(InExperienceShop.Flags.FFlagEnableCategoryLoggingInShop)
local FFlagEnableShopRobuxBuyTelemetryModule = require(InExperienceShop.Flags.FFlagEnableShopRobuxBuyTelemetry)
local FFlagShopRobuxTermsDisclosureModule = require(InExperienceShop.Flags.FFlagShopRobuxTermsDisclosure)
local ConstantsModule = require(InExperienceShop.Analytics.Constants)
local _ = require(InExperienceShop.Types)
local FindSectionModule = require(InExperienceShop.Utils.findSection)
local ShopPageType = ConstantsModule.ShopPageType
local ShopPageType1 = ConstantsModule.ShopPageType
local _ = require(script.Parent.CategoryPageView)
local T = {}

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

local function resolveTileWidth(p1, LayoutOrder, p2) --[[ Line: 68 | Recovered 2 calls inlined by the compiler ]]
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

return function(Frame)
	-- upvalues: ReactModule (copy), FindSectionModule (copy), T (copy), FFlagEnableCategoryLoggingInShopModule (copy), FFlagEnableShopRobuxBuyTelemetryModule (copy), tileWrapperProps (copy), View (copy), RobuxPackageTileContainerModule (copy), ComputeRobuxPackageMediaHeightScaleFunction (copy), ShopPageType1 (copy), ShopItemTileModule (copy), ShopPageType (copy), FFlagShopRobuxTermsDisclosureModule (copy), resolveTileWidth (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FindSectionModule (upval), Frame (copy)
		return FindSectionModule(Frame.sections, Frame.sectionId)
	end, { Frame.sections, Frame.sectionId })
	local T1 = if UseMemoResult == nil then T else UseMemoResult.items
	local CategoryType = if FFlagEnableCategoryLoggingInShopModule and UseMemoResult ~= nil then UseMemoResult.categoryType else nil
	local StableCategoryId = if FFlagEnableCategoryLoggingInShopModule and UseMemoResult ~= nil then UseMemoResult.stableCategoryId else nil
	local CategoryGroup = if FFlagEnableCategoryLoggingInShopModule and UseMemoResult ~= nil then UseMemoResult.categoryGroup else nil
	local Name = if FFlagEnableCategoryLoggingInShopModule and UseMemoResult ~= nil then UseMemoResult.name else nil
	local RobuxPackages = if UseMemoResult == nil then nil else UseMemoResult.robuxPackages
	local FeaturedRobuxPackage = if UseMemoResult == nil then nil else UseMemoResult.featuredRobuxPackage
	local PaymentSessionId = if UseMemoResult == nil then nil else UseMemoResult.paymentSessionId
	local BonusJwt = if UseMemoResult == nil then nil else UseMemoResult.bonusJwt
	local CategoryType1 = if FFlagEnableShopRobuxBuyTelemetryModule and UseMemoResult ~= nil then UseMemoResult.categoryType else nil
	local Enabled: boolean = RobuxPackages ~= nil and #RobuxPackages > 0
	local HasFeaturedRobuxPackage = FeaturedRobuxPackage ~= nil
	local OnItemActivated = Frame.onItemActivated
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), RobuxPackages (copy), FeaturedRobuxPackage (copy), T1 (copy)
		if Enabled then
			local Buffer = table.create(#RobuxPackages)
			
			for i = 1, #RobuxPackages do
				local RobuxPackage = RobuxPackages[i]
				Buffer[i] = {
					id = RobuxPackage.id,
					name = tostring(RobuxPackage.robuxAmount),
					thumbnail = RobuxPackage.robuxImage
				}
			end
			return Buffer
		else
			if FeaturedRobuxPackage == nil then
				return T1
			end
			local Buffer = table.create(#T1 + 1)
			Buffer[1] = {
				id = FeaturedRobuxPackage.id,
				name = tostring(FeaturedRobuxPackage.robuxAmount),
				thumbnail = FeaturedRobuxPackage.robuxImage
			}
			
			for i = 1, #T1 do
				Buffer[i + 1] = T1[i]
			end
			return Buffer
		end
	end, { T1, RobuxPackages, FeaturedRobuxPackage, Enabled })
	local UseMemoResult11 = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), RobuxPackages (copy), FeaturedRobuxPackage (copy)
		if not Enabled then
			return if FeaturedRobuxPackage == nil then nil else { [FeaturedRobuxPackage.id] = FeaturedRobuxPackage }
		end
		local T = {}
		
		for _, RobuxPackage in RobuxPackages do
			T[RobuxPackage.id] = RobuxPackage
		end
		return T
	end, { RobuxPackages, FeaturedRobuxPackage, Enabled })
	
	return {
		items = UseMemoResult1,
		itemsPerRow = Frame.itemsPerRow,
		sectionId = Frame.sectionId,
		onItemActivated = OnItemActivated,
		renderTile = ReactModule.useCallback(function(p1, LayoutOrder, p2)
			-- upvalues: Frame (copy), CategoryType (copy), StableCategoryId (copy), CategoryGroup (copy), Name (copy), UseMemoResult11 (copy), Enabled (copy), HasFeaturedRobuxPackage (copy), tileWrapperProps (upval), ReactModule (upval), View (upval), RobuxPackageTileContainerModule (upval), PaymentSessionId (copy), BonusJwt (copy), OnItemActivated (copy), ComputeRobuxPackageMediaHeightScaleFunction (upval), CategoryType1 (copy), ShopPageType1 (upval), ShopItemTileModule (upval), OnItemActivated (copy), ShopPageType (upval), resolveTileWidth (upval)
			local Data = {
				categoryId = Frame.sectionId,
				categoryType = CategoryType,
				stableCategoryId = StableCategoryId,
				categoryGroup = CategoryGroup,
				categoryName = Name,
				gridPositionRow = if p2 then p2.gridPositionRow else nil,
				gridPositionColumn = LayoutOrder
			}
			local UseMemoResultEntry = if UseMemoResult11 == nil then nil else UseMemoResult11[p1.id]
			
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
						shopPageType = if ShopPageType then ShopPageType.Category else nil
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
						paymentSessionId = PaymentSessionId,
						bonusJwt = BonusJwt,
						onBonusItemActivated = OnItemActivated,
						mediaHeightScale = if p2 == nil or p2.shopWidth <= 0 then nil else ComputeRobuxPackageMediaHeightScaleFunction(p2.shopWidth, p2.gap),
						categoryId = Data.categoryId,
						categoryType = if CategoryType1 == nil then Data.categoryType else CategoryType1,
						stableCategoryId = Data.stableCategoryId,
						categoryGroup = Data.categoryGroup,
						categoryName = Data.categoryName,
						gridPositionRow = Data.gridPositionRow,
						gridPositionColumn = Data.gridPositionColumn,
						shopPageType = if ShopPageType1 then ShopPageType1.Category else nil
					})
				})
			end
		end, {
			UseMemoResult11, OnItemActivated, OnItemActivated, Enabled,
			HasFeaturedRobuxPackage, PaymentSessionId, BonusJwt, CategoryType1,
			Frame.sectionId, CategoryType, StableCategoryId, CategoryGroup, Name
		}),
		isFeaturedDoubleWidthRobux = ReactModule.useMemo(function()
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
		end, { Enabled, HasFeaturedRobuxPackage, FeaturedRobuxPackage }),
		showRobuxTermsDisclosure = FFlagShopRobuxTermsDisclosureModule and Enabled,
		LayoutOrder = Frame.LayoutOrder
	}
end