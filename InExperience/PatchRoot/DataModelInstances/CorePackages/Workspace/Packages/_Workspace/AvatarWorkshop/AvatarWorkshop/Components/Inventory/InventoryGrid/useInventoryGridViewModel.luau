local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.AvatarInventory)
local FFlagAvatarWorkshopSwitchToR15PromptModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSwitchToR15Prompt)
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
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local FFlagAvatarWorkshopPreviewAnimationsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local FFlagAvatarWorkshopPreviewSlotAnimationsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewSlotAnimations)
local GetUniverseIdModule = require(AvatarWorkshop.Utils.getUniverseId)
local GetEquippedAssetIdsOfTypesModule = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local GetOutfitKindModule = require(AvatarWorkshop.Utils.getOutfitKind)
local GetPreviewAnimationRequestModule = require(AvatarWorkshop.Utils.getPreviewAnimationRequest)
local GetOutfitAvatarStateModule = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local IsR15OnlyAssetTypeModule = require(AvatarWorkshop.Utils.isR15OnlyAssetType)
local IsWearingOutfitModule = require(AvatarWorkshop.Utils.isWearingOutfit)
local PinEquippedItemsModule = require(AvatarWorkshop.Utils.pinEquippedItems)
local FFlagAvatarWorkshopCompatibilityWarningsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopCompatibilityWarnings)
local FFlagAvatarWorkshopUnifiedEventsModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopUnifiedEvents)
local SendUnifiedEventModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.sendUnifiedEvent) else nil
local UnifiedEventElementsModule = if FFlagAvatarWorkshopUnifiedEventsModule then require(AvatarWorkshop.Telemetry.UnifiedEventElements) else nil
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
	local config = { ids = {}, assetTypes = {} }
	
	for _, assetType in AssetTypes do
		for _, value in GetEquippedAssetIdsOfTypesModule(p1, { assetType }) do
			table.insert(config.ids, value)
			config.assetTypes[value] = assetType
		end
	end
	return config
end

local function hasR15OnlyAsset(OutfitDetail): boolean
	-- upvalues: AssetTypeFromId (copy), IsR15OnlyAssetTypeModule (copy)
	for _, asset in OutfitDetail.assets do
		local AssetTypeFromIdEntry = AssetTypeFromId[asset.assetType.id]
		
		if AssetTypeFromIdEntry and IsR15OnlyAssetTypeModule(AssetTypeFromIdEntry) then
			return true
		end
	end
	return false
end

return function(p2)
	-- upvalues: UseTokensFunction (copy), GetInventoryPageStoreModule (copy), UseSignalStateFunction (copy), GetUiStateStoreModule (copy), GetAvatarStateStoreModule (copy), FFlagAvatarWorkshopSwitchToR15PromptModule (copy), FFlagAvatarWorkshopCompatibilityWarningsModule (copy), UseAvatarCompatibilityModule (copy), UseStartSaveAvatarFlowModule (copy), InventoryPagesDataModule (copy), ScreensModule (copy), ReactModule (copy), getPinnedAssets (copy), FFlagAvatarWorkshopPreviewAnimationsModule (copy), GetPreviewAnimationRequestModule (copy), FFlagAvatarWorkshopPreviewSlotAnimationsModule (copy), FFlagAXAvatarWorkshopPinningModule (copy), UsePinnedOutfitIdModule (copy), GetUniverseIdModule (copy), PinEquippedItemsModule (copy), InventoryGridConstantsModule (copy), FFlagAvatarWorkshopUnifiedEventsModule (copy), SendUnifiedEventModule (copy), UnifiedEventElementsModule (copy), doNothing (copy), GetOutfitKindModule (copy), IsWearingOutfitModule (copy), GetOutfitAvatarStateModule (copy), hasR15OnlyAsset (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (copy), AvatarBackgroundModule (copy), AssetTypeFromId (copy), IsR15OnlyAssetTypeModule (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), AvatarCompatibilityStateModule (copy)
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
	local UseSignalStateResult11 = if FFlagAvatarWorkshopSwitchToR15PromptModule then UseSignalStateFunction(UseSignalStateResult1.getRigType) else nil
	local UseAvatarCompatibilityModuleResult = if FFlagAvatarWorkshopCompatibilityWarningsModule then UseAvatarCompatibilityModule() else nil
	local FetchNextPageFunction = InventoryPageStoreModule.fetchNextPage
	local UseStartSaveAvatarFlowModuleResult = UseStartSaveAvatarFlowModule()
	local IsPageDataMatch = PageData == InventoryPagesDataModule[ScreensModule.Inventory.Avatars]
	local v1 = #UseSignalStateResult2 > 0
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), UseSignalStateResult3 (copy), UseSignalStateResult6 (copy), UseSignalStateResult7 (copy), FetchNextPageFunction (copy)
		if not v1 and not UseSignalStateResult3 and not UseSignalStateResult6 and not UseSignalStateResult7 then
			FetchNextPageFunction()
		end
	end, {
		v1,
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
	local IsUseSignalStateResultMatch: boolean = if FFlagAvatarWorkshopSwitchToR15PromptModule then UseSignalStateResult11 == Enum.HumanoidRigType.R6 else false
	local SetR15Prompt = if FFlagAvatarWorkshopSwitchToR15PromptModule then UseSignalStateResult.setR15Prompt else nil
	
	local function _(p3, OnActivated)
		-- upvalues: IsUseSignalStateResultMatch (copy), SetR15Prompt (copy)
		return if IsUseSignalStateResultMatch and p3 then function()
			-- upvalues: SetR15Prompt (copy), OnActivated (copy)
			SetR15Prompt({ onSwitch = OnActivated })
		end else OnActivated
	end
	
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
		
		if FFlagAvatarWorkshopPreviewSlotAnimationsModule then
			ReactModule.useEffect(function()
				-- upvalues: GetPreviewAnimationRequestModule (upval), PageData (copy), UseSignalStateResult (copy), Current (copy)
				local PreviewAnimationRequestModule = GetPreviewAnimationRequestModule(PageData, nil)
				
				if PreviewAnimationRequestModule then
					UseSignalStateResult.setPreviewAnimationRequest(PreviewAnimationRequestModule, Current)
				end
			end, { PageData, UseSignalStateResult, Current })
		end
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
		
		for _, value in UseMemoResult do
			if value.itemType == "Outfit" and value.itemId == UsePinnedOutfitIdModuleResult then
				table.insert(List, 1, value)
			else
				table.insert(List, value)
			end
		end
		return List
	end, {
		UseMemoResult,
		UsePinnedOutfitIdModuleResult,
		IsPageDataMatch
	}) else UseMemoResult
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (ref), IsPageDataMatch (copy), InventoryGridConstantsModule (upval), FFlagAvatarWorkshopUnifiedEventsModule (upval), SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), UseStartSaveAvatarFlowModuleResult (copy), InventoryPageStoreModule (copy), doNothing (upval), FFlagAvatarWorkshopCompatibilityWarningsModule (upval), GetOutfitKindModule (upval), UseSignalStateResult10 (copy), IsWearingOutfitModule (upval), GetOutfitAvatarStateModule (upval), UseAvatarCompatibilityModuleResult (copy), UseSignalStateResult1 (copy), FFlagAvatarWorkshopSwitchToR15PromptModule (upval), hasR15OnlyAsset (upval), IsUseSignalStateResultMatch (copy), SetR15Prompt (copy), FFlagAXAvatarWorkshopOutfitBackgroundsModule (upval), AvatarBackgroundModule (upval), AssetTypeFromId (upval), UseStateResult (copy), GetAssetCardStateFunction (copy), UseSignalStateResult9 (copy), AssetTypes (copy), IsR15OnlyAssetTypeModule (upval), Callback (ref), GetRbxThumbFunction (upval), ThumbnailType (upval), ThumbnailSize (upval), IsShowTitles (copy), FFlagAXAvatarWorkshopPinningModule (upval), UsePinnedOutfitIdModuleResult (copy)
		local Buffer = table.create(#UseMemoResult1 + (if IsPageDataMatch then 1 else 0))
		
		if IsPageDataMatch then
			table.insert(Buffer, {
				image = "",
				isSelected = false,
				id = InventoryGridConstantsModule.ADD_NEW_ITEM_ID,
				onActivated = function()
					-- upvalues: FFlagAvatarWorkshopUnifiedEventsModule (upval), SendUnifiedEventModule (upval), UnifiedEventElementsModule (upval), UseStartSaveAvatarFlowModuleResult (upval)
					if FFlagAvatarWorkshopUnifiedEventsModule then
						SendUnifiedEventModule(UnifiedEventElementsModule.ADD_AVATAR_TILE)
					end
					UseStartSaveAvatarFlowModuleResult()
				end
			})
		end
		for _, value in UseMemoResult1 do
			local ItemId = value.itemId
			local Item = InventoryPageStoreModule.getItem(value)
			local IsSelected = false
			local OnActivatedFunction: () -> () = doNothing
			local IsAvatarAffected = not FFlagAvatarWorkshopCompatibilityWarningsModule and nil
			local AvatarBackgroundImageUrl = nil
			
			if value.itemType == "Outfit" then
				local OutfitDetail = if Item then Item.outfitDetail else nil
				
				if Item and OutfitDetail then
					local OutfitKindModule = GetOutfitKindModule(Item.itemCategory.itemSubType, OutfitDetail)
					IsSelected = UseSignalStateResult10 ~= nil and IsWearingOutfitModule(GetOutfitAvatarStateModule(ItemId, OutfitDetail), OutfitKindModule, UseSignalStateResult10)
					
					if FFlagAvatarWorkshopCompatibilityWarningsModule then
						IsAvatarAffected = UseAvatarCompatibilityModuleResult ~= nil and (UseAvatarCompatibilityModuleResult.isAvatarAffected ~= nil and (OutfitKindModule == "EditableAvatar" and UseAvatarCompatibilityModuleResult.isAvatarAffected(GetOutfitAvatarStateModule(ItemId, OutfitDetail))))
					end
					OnActivatedFunction = function()
						-- upvalues: UseSignalStateResult1 (upval), OutfitDetail (copy), OutfitKindModule (copy)
						UseSignalStateResult1.toggleOutfit(OutfitDetail, OutfitKindModule)
					end
					
					if FFlagAvatarWorkshopSwitchToR15PromptModule then
						local HasR15OnlyAsset = not IsSelected and (OutfitKindModule ~= "EditableAvatar" and OutfitKindModule ~= "FullyQualifiedOutfit" and hasR15OnlyAsset(OutfitDetail))
						OnActivatedFunction = if IsUseSignalStateResultMatch and HasR15OnlyAsset then function()
							-- upvalues: SetR15Prompt (copy), OnActivatedFunction (copy)
							SetR15Prompt({ onSwitch = OnActivatedFunction })
						end else OnActivatedFunction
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
					OnActivatedFunction = AssetCardState.onActivated
				elseif Number and AssetTypeFromIdEntry then
					IsSelected = UseSignalStateResult9[Number] == true
					
					OnActivatedFunction = function()
						-- upvalues: UseSignalStateResult1 (upval), Number (copy), AssetTypeFromIdEntry (copy), AssetTypes (upval)
						UseSignalStateResult1.toggleAsset(Number, AssetTypeFromIdEntry, AssetTypes)
					end
					
					if FFlagAvatarWorkshopSwitchToR15PromptModule then
						local IsR15OnlyAssetTypeModule1 = not IsSelected and IsR15OnlyAssetTypeModule(AssetTypeFromIdEntry)
						OnActivatedFunction = if IsUseSignalStateResultMatch and IsR15OnlyAssetTypeModule1 then function()
							-- upvalues: SetR15Prompt (copy), OnActivatedFunction (copy)
							SetR15Prompt({ onSwitch = OnActivatedFunction })
						end else OnActivatedFunction
					end
				end
			end
			if Callback and OnActivatedFunction ~= doNothing then
				local Number2 = if value.itemType == "Outfit" then nil else tonumber(ItemId)
				
				OnActivatedFunction = function()
					-- upvalues: OnActivatedFunction (copy), Callback (upval), Number2 (copy)
					OnActivatedFunction()
					Callback(Number2)
				end
			end
			table.insert(Buffer, {
				id = ItemId,
				image = if value.itemType == "Outfit" then GetRbxThumbFunction(ThumbnailType.Outfit, ItemId, ThumbnailSize.Medium) else GetRbxThumbFunction(ThumbnailType.Asset, ItemId, ThumbnailSize.Medium),
				backgroundImage = AvatarBackgroundImageUrl,
				title = if IsShowTitles and Item then Item.itemName else nil,
				isSelected = IsSelected,
				showCompatibilityFlag = IsAvatarAffected,
				isPinned = if FFlagAXAvatarWorkshopPinningModule then value.itemType == "Outfit" and UsePinnedOutfitIdModuleResult == ItemId else nil,
				onActivated = OnActivatedFunction
			})
		end
		return Buffer
	end, {
		UseMemoResult1, UseStateResult, InventoryPageStoreModule,
		UseSignalStateResult1, UseSignalStateResult9, UseSignalStateResult10,
		IsPageDataMatch, UseStartSaveAvatarFlowModuleResult, IsShowTitles, AssetTypes,
		GetAssetCardStateFunction,
		if FFlagAvatarWorkshopSwitchToR15PromptModule then IsUseSignalStateResultMatch else false,
		if FFlagAvatarWorkshopSwitchToR15PromptModule then SetR15Prompt else false,
		Callback,
		if FFlagAXAvatarWorkshopPinningModule then UsePinnedOutfitIdModuleResult else nil,
		if FFlagAvatarWorkshopCompatibilityWarningsModule then UseAvatarCompatibilityModuleResult else nil
	})
	local V66 = v1 or IsPageDataMatch and UseSignalStateResult5
	
	return {
		fallbackNumColumns = 5,
		minColumns = 3,
		items = UseMemoResult2,
		tileShape = PageData.tileShape or "Square",
		isLoadingInitialPage = if UseSignalStateResult3 then not V66 else IsPageDataMatch and (not UseSignalStateResult4 and (not UseSignalStateResult6 and not V66)),
		isLoadingNextPage = UseSignalStateResult3 and V66,
		isEmpty = UseSignalStateResult4 and (UseSignalStateResult7 and (not UseSignalStateResult3 and (not UseSignalStateResult6 and not (#UseMemoResult2 > 0)))),
		hasFetchError = UseSignalStateResult6 and not V66,
		hasNextPageError = UseSignalStateResult6 and V66,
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