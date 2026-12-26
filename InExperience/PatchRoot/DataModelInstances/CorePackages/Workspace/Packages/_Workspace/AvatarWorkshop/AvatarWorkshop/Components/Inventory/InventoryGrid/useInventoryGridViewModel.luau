-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.1ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local UseAvatarCompatibilityModule = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local FFlagAXAvatarWorkshopOutfitBackgroundsModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopOutfitBackgrounds)
local AvatarBackgroundModule = if FFlagAXAvatarWorkshopOutfitBackgroundsModule then require(Parent.DataHydration.AvatarBackground) else nil
local UsePinnedOutfitIdModule = require(AvatarWorkshop.Hooks.usePinnedOutfitId)
local UseStartSaveAvatarFlowModule = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local GetInventoryPageStoreModule = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local FFlagAvatarWorkshopPreviewAnimationsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local GetUniverseIdModule = require(AvatarWorkshop.Utils.getUniverseId)
local GetEquippedAssetIdsOfTypesModule = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local GetOutfitKindModule = require(AvatarWorkshop.Utils.getOutfitKind)
local GetPreviewAnimationRequestModule = require(AvatarWorkshop.Utils.getPreviewAnimationRequest)
local GetOutfitAvatarStateModule = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local IsWearingOutfitModule = require(AvatarWorkshop.Utils.isWearingOutfit)
local PinEquippedItemsModule = require(AvatarWorkshop.Utils.pinEquippedItems)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local InventoryGridConstantsModule = require(script.Parent.InventoryGridConstants)
local _ = require(script.Parent.InventoryGridTypes)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseSignalStateFunction = SignalsReactModule.useSignalState
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local AssetTypeFromId = AvatarAssetTypeMappingsModule.assetTypeFromId

local function doNothing() end

local function getPinnedAssets(p1, AssetTypes)
	-- upvalues: GetEquippedAssetIdsOfTypesModule (copy)
	local Config = { ids = {}, assetTypes = {} }
	
	for _, AssetType in AssetTypes do
		for _, Value in GetEquippedAssetIdsOfTypesModule(p1, { AssetType }) do
			table.insert(Config.ids, Value)
			Config.assetTypes[Value] = AssetType
		end
	end
	return Config
end

return function(p2)
	-- upvalues: UseTokensFunction (copy), GetInventoryPageStoreModule (copy), UseSignalStateFunction (copy), GetUiStateStoreModule (copy), GetAvatarStateStoreModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), UseAvatarCompatibilityModule (copy), UseStartSaveAvatarFlowModule (copy), InventoryPagesDataModule (copy), ScreensModule (copy), ReactModule (copy), getPinnedAssets (copy), FFlagAvatarWorkshopPreviewAnimationsModule (copy), GetPreviewAnimationRequestModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), UsePinnedOutfitIdModule (copy), GetUniverseIdModule (copy), PinEquippedItemsModule (copy), InventoryGridConstantsModule (copy), doNothing (copy), GetOutfitKindModule (copy), IsWearingOutfitModule (copy), GetOutfitAvatarStateModule (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), AvatarBackgroundModule (copy), AssetTypeFromId (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), AvatarCompatibilityStateModule (copy)
	local PageData = p2.pageData
	local GetAssetCardStateFunction = p2.getAssetCardState
	local AssetTypes = PageData.assetTypes
	local IsShowTitles = PageData.showTitles == true
	local UseTokensResult = UseTokensFunction()
	local InventoryPageStoreModule = GetInventoryPageStoreModule(PageData)
	local UseSignalStateResult = UseSignalStateFunction(GetUiStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult2 = UseSignalStateFunction(InventoryPageStoreModule.getEntries)
	local UseSignalStateResult3 = UseSignalStateFunction(InventoryPageStoreModule.getIsFetching)
	local UseSignalStateResult4 = UseSignalStateFunction(InventoryPageStoreModule.getDidInitialFetch)
	local UseSignalStateResult5 = UseSignalStateFunction(InventoryPageStoreModule.getHasLoadedPage)
	local UseSignalStateResult6 = UseSignalStateFunction(InventoryPageStoreModule.getHasFetchError)
	local UseSignalStateResult7 = UseSignalStateFunction(InventoryPageStoreModule.getLastPageReached)
	local UseSignalStateResult8 = UseSignalStateFunction(UseSignalStateResult.getLastMeasuredGridWidth)
	local UseSignalStateResult9 = UseSignalStateFunction(UseSignalStateResult1.getEquippedAssetIds)
	local UseSignalStateResult10 = UseSignalStateFunction(UseSignalStateResult1.getAvatarState)
	local UseAvatarCompatibilityModuleResult = if FFlagAvatarWorkshopCompatibilityWarningsModule then UseAvatarCompatibilityModule() else nil
	local FetchNextPageFunction = InventoryPageStoreModule.fetchNextPage
	local UseStartSaveAvatarFlowModuleResult = UseStartSaveAvatarFlowModule()
	local IsPageDataMatch = PageData == InventoryPagesDataModule[ScreensModule.Inventory.Avatars]
	local Enabled = #UseSignalStateResult2 > 0
	ReactModule.useEffect(function()
		-- upvalues: Enabled (copy), UseSignalStateResult3 (copy), UseSignalStateResult6 (copy), UseSignalStateResult7 (copy), FetchNextPageFunction (copy)
		if not Enabled and not UseSignalStateResult3 and not UseSignalStateResult6 and not UseSignalStateResult7 then
			FetchNextPageFunction()
		end
	end, {
		Enabled,
		UseSignalStateResult3,
		UseSignalStateResult6,
		UseSignalStateResult7,
		FetchNextPageFunction
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: AssetTypes (copy), UseSignalStateResult10 (copy), getPinnedAssets (upval)
		return if AssetTypes and UseSignalStateResult10 then getPinnedAssets(UseSignalStateResult10, AssetTypes) else nil
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), AssetTypes (copy), UseSignalStateResult10 (copy), UseStateResult2 (copy), getPinnedAssets (upval)
		if UseStateResult == nil and AssetTypes and UseSignalStateResult10 then
			UseStateResult2((getPinnedAssets(UseSignalStateResult10, AssetTypes)))
		end
	end, { UseStateResult, AssetTypes, UseSignalStateResult10 })
	local Callback = nil
	
	if FFlagAvatarWorkshopPreviewAnimationsModule then
		local Current = ReactModule.useRef({}).current
		ReactModule.useEffect(function()
			-- upvalues: UseSignalStateResult (copy), Current (copy)
			return function()
				-- upvalues: UseSignalStateResult (upval), Current (upval)
				UseSignalStateResult.clearPreviewAnimationRequest(Current)
			end
		end, { UseSignalStateResult, Current })
		Callback = ReactModule.useCallback(function(p3)
			-- upvalues: GetPreviewAnimationRequestModule (upval), PageData (copy), UseSignalStateResult (copy), Current (copy)
			local PreviewAnimationRequestModule = GetPreviewAnimationRequestModule(PageData, p3)
			
			if PreviewAnimationRequestModule then
				UseSignalStateResult.setPreviewAnimationRequest(PreviewAnimationRequestModule, Current)
			end
		end, { PageData, UseSignalStateResult, Current })
	end
	local UsePinnedOutfitIdModuleResult = if FFlagAXAvatarWorkshopPinningModule then UsePinnedOutfitIdModule(GetUniverseIdModule()) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), PinEquippedItemsModule (upval), UseSignalStateResult2 (copy)
		return if UseStateResult then PinEquippedItemsModule(UseSignalStateResult2, UseStateResult.ids) else UseSignalStateResult2
	end, { UseSignalStateResult2, UseStateResult })
	local UseMemoResult1 = if FFlagAXAvatarWorkshopPinningModule then ReactModule.useMemo(function()
		-- upvalues: UsePinnedOutfitIdModuleResult (copy), IsPageDataMatch (copy), UseMemoResult (copy)
		if UsePinnedOutfitIdModuleResult == nil or not IsPageDataMatch then
			return UseMemoResult
		end
		local List = {}
		
		for _, Value in UseMemoResult do
			if Value.itemType == "Outfit" and Value.itemId == UsePinnedOutfitIdModuleResult then
				table.insert(List, 1, Value)
			else
				table.insert(List, Value)
			end
		end
		return List
	end, {
		UseMemoResult,
		UsePinnedOutfitIdModuleResult,
		IsPageDataMatch
	}) else UseMemoResult
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (ref), IsPageDataMatch (copy), InventoryGridConstantsModule (upval), UseStartSaveAvatarFlowModuleResult (copy), InventoryPageStoreModule (copy), doNothing (upval), FFlagAvatarWorkshopCompatibilityWarningsModule (upval), GetOutfitKindModule (upval), UseSignalStateResult10 (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), UseAvatarCompatibilityModuleResult (copy), UseSignalStateResult1 (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (upval), AvatarBackgroundModule (upval), AssetTypeFromId (upval), UseStateResult (copy), GetAssetCardStateFunction (copy), UseSignalStateResult9 (copy), AssetTypes (copy), Callback (ref), GetRbxThumbFunction (upval), ThumbnailType (upval), ThumbnailSize (upval), IsShowTitles (copy), FFlagAXAvatarWorkshopPinningModule (upval), UsePinnedOutfitIdModuleResult (copy)
		local Buffer = table.create(#UseMemoResult1 + (if IsPageDataMatch then 1 else 0))
		
		if IsPageDataMatch then
			table.insert(Buffer, {
				image = "",
				isSelected = false,
				id = InventoryGridConstantsModule.ADD_NEW_ITEM_ID,
				onActivated = function()
					-- upvalues: UseStartSaveAvatarFlowModuleResult (upval)
					UseStartSaveAvatarFlowModuleResult()
				end
			})
		end
		for _, Value in UseMemoResult1 do
			local ItemId = Value.itemId
			local Item = InventoryPageStoreModule.getItem(Value)
			local IsSelected = false
			local OnActivated: () -> () = doNothing
			local IsAvatarAffected = not FFlagAvatarWorkshopCompatibilityWarningsModule and nil
			local AvatarBackgroundImageUrl = nil
			
			if Value.itemType == "Outfit" then
				local OutfitDetail = if Item then Item.outfitDetail else nil
				
				if Item and OutfitDetail then
					local OutfitKindModule = GetOutfitKindModule(Item.itemCategory.itemSubType, OutfitDetail)
					IsSelected = UseSignalStateResult10 ~= nil and IsWearingOutfitModule(GetOutfitAvatarStateModule(ItemId, OutfitDetail), OutfitKindModule, UseSignalStateResult10)
					
					if FFlagAvatarWorkshopCompatibilityWarningsModule then
						IsAvatarAffected = UseAvatarCompatibilityModuleResult ~= nil and (UseAvatarCompatibilityModuleResult.isAvatarAffected ~= nil and (OutfitKindModule == "EditableAvatar" and UseAvatarCompatibilityModuleResult.isAvatarAffected(GetOutfitAvatarStateModule(ItemId, OutfitDetail))))
					end
					OnActivated = function()
						-- upvalues: UseSignalStateResult1 (upval), OutfitDetail (copy), OutfitKindModule (copy)
						UseSignalStateResult1.toggleOutfit(OutfitDetail, OutfitKindModule)
					end
				end
				if FFlagAXAvatarWorkshopOutfitBackgroundsModule and OutfitDetail then
					local Background = OutfitDetail.background
					local BackgroundAsset = if Background then Background.backgroundAsset else nil
					local Number1 = if BackgroundAsset then tonumber(BackgroundAsset.id) else nil
					
					if Number1 and Number1 > 0 then
						AvatarBackgroundImageUrl = AvatarBackgroundModule.getAvatarBackgroundImageUrl(Number1)
					end
				end
			else
				local Number: number? = tonumber(ItemId)
				local AssetTypeFromIdEntry = if Item then AssetTypeFromId[Item.itemCategory.itemSubType] elseif UseStateResult then UseStateResult.assetTypes[ItemId] else nil
				
				if Number and AssetTypeFromIdEntry and GetAssetCardStateFunction then
					local AssetCardState = GetAssetCardStateFunction(Number)
					IsSelected = AssetCardState.isSelected
					OnActivated = AssetCardState.onActivated
				elseif Number and AssetTypeFromIdEntry then
					IsSelected = UseSignalStateResult9[Number] == true
					
					OnActivated = function()
						-- upvalues: UseSignalStateResult1 (upval), Number (copy), AssetTypeFromIdEntry (copy), AssetTypes (upval)
						UseSignalStateResult1.toggleAsset(Number, AssetTypeFromIdEntry, AssetTypes)
					end
				end
			end
			if Callback and OnActivated ~= doNothing then
				local Callback1 = OnActivated
				local Number2 = if Value.itemType == "Outfit" then nil else tonumber(ItemId)
				
				OnActivated = function()
					-- upvalues: Callback1 (copy), Callback (upval), Number2 (copy)
					Callback1()
					Callback(Number2)
				end
			end
			table.insert(Buffer, {
				id = ItemId,
				image = if Value.itemType == "Outfit" then GetRbxThumbFunction(ThumbnailType.Outfit, ItemId, ThumbnailSize.Medium) else GetRbxThumbFunction(ThumbnailType.Asset, ItemId, ThumbnailSize.Medium),
				backgroundImage = AvatarBackgroundImageUrl,
				title = if IsShowTitles and Item then Item.itemName else nil,
				isSelected = IsSelected,
				showCompatibilityFlag = IsAvatarAffected,
				isPinned = if FFlagAXAvatarWorkshopPinningModule then Value.itemType == "Outfit" and UsePinnedOutfitIdModuleResult == ItemId else nil,
				onActivated = OnActivated
			})
		end
		return Buffer
	end, {
		UseMemoResult1, UseStateResult, InventoryPageStoreModule,
		UseSignalStateResult1, UseSignalStateResult9, UseSignalStateResult10,
		IsPageDataMatch, UseStartSaveAvatarFlowModuleResult, IsShowTitles, AssetTypes,
		GetAssetCardStateFunction, Callback,
		if FFlagAXAvatarWorkshopPinningModule then UsePinnedOutfitIdModuleResult else nil,
		if FFlagAvatarWorkshopCompatibilityWarningsModule then UseAvatarCompatibilityModuleResult else nil
	})
	local v1 = Enabled or IsPageDataMatch and UseSignalStateResult5
	
	return {
		fallbackNumColumns = 5,
		minColumns = 3,
		items = UseMemoResult2,
		tileShape = PageData.tileShape or "Square",
		isLoadingInitialPage = if UseSignalStateResult3 then not v1 else IsPageDataMatch and (not UseSignalStateResult4 and (not UseSignalStateResult6 and not v1)),
		isLoadingNextPage = UseSignalStateResult3 and v1,
		isEmpty = UseSignalStateResult4 and (UseSignalStateResult7 and (not UseSignalStateResult3 and (not UseSignalStateResult6 and #UseMemoResult2 <= 0))),
		hasFetchError = UseSignalStateResult6 and not v1,
		hasNextPageError = UseSignalStateResult6 and v1,
		minItemWidth = UseTokensResult.Size.Size_2000,
		lastMeasuredGridWidth = UseSignalStateResult8,
		onGridWidthChanged = UseSignalStateResult.setLastMeasuredGridWidth,
		rowGap = UseTokensResult.Gap.Medium,
		columnGap = UseTokensResult.Gap.Medium,
		contentPaddingY = UseTokensResult.Padding.Large,
		showPresetBanner = if FFlagAvatarWorkshopCompatibilityWarningsModule then IsPageDataMatch and (UseAvatarCompatibilityModuleResult ~= nil and UseAvatarCompatibilityModuleResult.state == AvatarCompatibilityStateModule.PresetAvatars) else nil,
		onEndReached = if UseSignalStateResult6 then nil else FetchNextPageFunction,
		onRetry = FetchNextPageFunction
	}
end