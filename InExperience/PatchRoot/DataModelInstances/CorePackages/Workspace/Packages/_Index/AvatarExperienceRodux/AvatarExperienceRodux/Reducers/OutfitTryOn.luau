-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 25.5ms ]]

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local AvatarExperienceModelModule = require(Parent.AvatarExperienceModel)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local TutilsModule = require(Parent.tutils)
local _ = require(AvatarExperienceRodux.Types.RoduxTypes)
local _ = require(AvatarExperienceRodux.Types.OutfitTryOn)
local TryOnLooksOutfitModule = require(AvatarExperienceRodux.Actions.TryOnLooksOutfit)
local ToggleTryOnModule = require(AvatarExperienceRodux.Actions.ToggleTryOn)
local TryOnColorUpdatedModule = require(AvatarExperienceRodux.Actions.TryOnColorUpdated)
local SetEquippedInTryOnManagerModule = require(AvatarExperienceRodux.Actions.SetEquippedInTryOnManager)
local SetSelectedTimedOptionModule = require(AvatarExperienceRodux.Actions.SetSelectedTimedOption)
local RemoveUnselectedItemsFromTryOnModule = require(AvatarExperienceRodux.Actions.RemoveUnselectedItemsFromTryOn)
local RemoveFromTryOnModule = require(AvatarExperienceRodux.Actions.RemoveFromTryOn)
local RemoveLookModule = require(AvatarExperienceRodux.Actions.RemoveLook)
local RemoveLookFromTryOnModule = require(AvatarExperienceRodux.Actions.RemoveLookFromTryOn)
local RemoveLookItemsFromTryOnModule = require(AvatarExperienceRodux.Actions.RemoveLookItemsFromTryOn)
local ReceivedBundleInfoForTryOnModule = require(AvatarExperienceRodux.Actions.ReceivedBundleInfoForTryOn)
local ClearTryOnsModule = require(AvatarExperienceRodux.Actions.ClearTryOns)
local SetBackgroundPreviewModule = require(AvatarExperienceRodux.Actions.SetBackgroundPreview)
local SetOrderForTryOnsModule = require(AvatarExperienceRodux.Actions.SetOrderForTryOns)
local AddSelectedBundleInfoModule = require(AvatarExperienceRodux.Actions.AddSelectedBundleInfo)
local SetOutfitTryOnsModule = require(AvatarExperienceRodux.Actions.SetOutfitTryOns)
local SetAccessoryAdjustmentsModule = require(AvatarExperienceRodux.Actions.SetAccessoryAdjustments)
local ReducerUtilsModule = require(AvatarExperienceRodux.Utils.ReducerUtils)
local TryOnClassicHeadShapeModule = require(AvatarExperienceRodux.Actions.TryOnClassicHeadShape)
local NavigatedToNonTryOnPageModule = require(AvatarExperienceRodux.Actions.NavigatedToNonTryOnPage)
local NavigatedToTryOnPageModule = require(AvatarExperienceRodux.Actions.NavigatedToTryOnPage)
local DefaultTryOnBodyColorsToggledModule = require(AvatarExperienceRodux.Actions.DefaultTryOnBodyColorsToggled)
local FindItemInTryOnItemsFunction = AvatarExperienceCommonModule.Utils.findItemInTryOnItems
local GetTryOnItemReducerKeyFunction = AvatarExperienceCommonModule.Utils.getTryOnItemReducerKey
local GetFilteredTryOnItemsFunction = AvatarExperienceCommonModule.Utils.getFilteredTryOnItems
local RemoveMakeupAssetsFromTryOnsIfOverLimitFunction = AvatarExperienceCommonModule.Utils.removeMakeupAssetsFromTryOnsIfOverLimit
local SetLastToggledLookTypeModule = require(AvatarExperienceRodux.Actions.SetLastToggledLookType)
local AssetTypeIdStringToMakeupType = AvatarExperienceCommonModule.Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE
local LayeredMakeupOrder = AvatarExperienceCommonModule.Constants.LAYERED_MAKEUP_ORDER
local MakeupLookAssetTypes = AvatarExperienceCommonModule.Constants.MAKEUP_LOOK_ASSET_TYPES
local LookType = AvatarExperienceCommonModule.Constants.LOOK_TYPE
local Constants = AvatarExperienceCommonModule.Constants
local ItemTypeEnum = AvatarExperienceModelModule.Enums.ItemTypeEnum
local AssetTypeNameToIdString = Constants.ASSET_TYPE_NAME_TO_ID_STRING
local BundleTypeIdStrings = AvatarExperienceModelModule.Constants.BundleTypeIdStrings
local BundleTypeIdStringToNameForBackend = Constants.BUNDLE_TYPE_ID_STRING_TO_NAME_FOR_BACKEND
local LayeredClothingOrder = Constants.LAYERED_CLOTHING_ORDER
local LayeredAssetTypes = Constants.LAYERED_ASSET_TYPES
local AssetTypeToAccessoryType = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local CharacterHistoryStateChangeButtonActivated = AvatarExperienceCommonModule.State.Actions.CharacterHistoryStateChangeButtonActivated
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlagsModule.FFlagAXCatalogMakeupSupport
local FFlagAXMISEnableMultiShopping = AvatarExperienceFlagsModule.FFlagAXMISEnableMultiShopping
local FFlagAXDurablesForMIS = AvatarExperienceFlagsModule.FFlagAXDurablesForMIS
local FFlagHeadRefinementFacialAnimationToggle = AvatarExperienceFlagsModule.FFlagHeadRefinementFacialAnimationToggle
local FFlagAXPhotoboothMomentsPage = AvatarExperienceFlagsModule.FFlagAXPhotoboothMomentsPage
local FFlagAXTryOnWithoutEquippedBody = AvatarExperienceFlagsModule.FFlagAXTryOnWithoutEquippedBody
local FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments = AvatarExperienceFlagsModule.FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments
local FFlagAXLookTryOnConvertR6ToR15 = AvatarExperienceFlagsModule.FFlagAXLookTryOnConvertR6ToR15
local ItemRecency = 0

local function formatItem(JoinResult, IsUnequipped)
	-- upvalues: FFlagAXMISEnableMultiShopping (copy), ItemTypeEnum (copy), BundleTypeIdStrings (copy), AssetTypeNameToIdString (copy), FFlagHeadRefinementFacialAnimationToggle (copy), FFlagAXDurablesForMIS (copy), AssetTypeToAccessoryType (copy), LayeredClothingOrder (copy), LayeredAssetTypes (copy), CryoModule (copy), AssetTypeIdStringToMakeupType (copy), LayeredMakeupOrder (copy), ItemRecency (ref)
	local ReceivedBundleInfo: boolean = if JoinResult.receivedBundleInfo then true else false
	local BundleInfo = JoinResult.bundleInfo
	
	if FFlagAXMISEnableMultiShopping and JoinResult.bundleItems and not ReceivedBundleInfo then
		local T = {}
		
		for _, BundleItem in JoinResult.bundleItems do
			if BundleItem.type == ItemTypeEnum.Asset then
				local AssetType = BundleItem.assetType
				
				if not AssetType and JoinResult.itemSubType == BundleTypeIdStrings.DynamicHead then
					AssetType = AssetTypeNameToIdString.DynamicHead
				end
				if AssetType then
					local Data = { assetType = AssetType }
					
					if BundleItem.meta and BundleItem.meta.headShape ~= nil then
						Data.headShape = BundleItem.meta.headShape
					end
					if FFlagHeadRefinementFacialAnimationToggle and BundleItem.meta and BundleItem.meta.staticFacialAnimation ~= nil then
						Data.staticFacialAnimation = BundleItem.meta.staticFacialAnimation
					end
					T[BundleItem.id] = Data
				end
			end
		end
		BundleInfo = T
		ReceivedBundleInfo = true
	end
	local JoinResult1 = {
		version = "1",
		itemId = JoinResult.itemId,
		itemType = JoinResult.itemType,
		itemSubType = JoinResult.itemSubType,
		selectedInTryOnManager = JoinResult.selectedInTryOnManager,
		isUnequipped = IsUnequipped,
		receivedBundleInfo = ReceivedBundleInfo,
		bundleInfo = if FFlagAXMISEnableMultiShopping then BundleInfo else JoinResult.bundleInfo,
		widgetInfo = JoinResult.widgetInfo,
		isRecolorable = JoinResult.isRecolorable,
		selectedTimedOptionIndex = if FFlagAXDurablesForMIS then JoinResult.selectedTimedOptionIndex else nil
	}
	
	if AssetTypeToAccessoryType[JoinResult.itemSubType] then
		JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
			order = JoinResult.overrideOrder or LayeredClothingOrder[JoinResult.itemSubType],
			isLayered = LayeredAssetTypes[JoinResult.itemSubType] ~= nil
		})
	elseif AssetTypeIdStringToMakeupType[JoinResult.itemSubType] then
		JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
			isLayered = true,
			order = JoinResult.overrideOrder or LayeredMakeupOrder[JoinResult.itemSubType]
		})
	end
	if not IsUnequipped then
		JoinResult1.itemRecency = ItemRecency
		ItemRecency += 1
	end
	return JoinResult1
end

local function formatItemFromLookOutfit(JoinResult, LookType1, LookId, OutfitId)
	-- upvalues: FFlagAXPhotoboothMomentsPage (copy), FFlagAXTryOnWithoutEquippedBody (copy), AssetTypeToAccessoryType (copy), LayeredClothingOrder (copy), LayeredAssetTypes (copy), CryoModule (copy), FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments (copy), AssetTypeIdStringToMakeupType (copy), LayeredMakeupOrder (copy), LookType (copy), FFlagAXCatalogMakeupSupport (copy), ItemRecency (ref)
	local JoinResult1 = {
		version = "1",
		isUnequipped = false,
		receivedBundleInfo = false,
		itemId = JoinResult.itemId,
		itemType = JoinResult.itemType,
		itemSubType = JoinResult.itemSubType,
		selectedInTryOnManager = JoinResult.isNotSelectable ~= true,
		lookId = LookId,
		outfitId = if FFlagAXPhotoboothMomentsPage then OutfitId else nil,
		headShape = if FFlagAXTryOnWithoutEquippedBody then JoinResult.headShape else nil,
		staticFacialAnimation = if FFlagAXTryOnWithoutEquippedBody then JoinResult.staticFacialAnimation else nil
	}
	
	if AssetTypeToAccessoryType[JoinResult.itemSubType] then
		JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
			order = JoinResult.order or LayeredClothingOrder[JoinResult.itemSubType],
			isLayered = LayeredAssetTypes[JoinResult.itemSubType] ~= nil
		})
		
		if FFlagAXPhotoboothMomentsTryOnAccessoryAdjustments and OutfitId ~= nil then
			JoinResult1.position = JoinResult.position
			JoinResult1.rotation = JoinResult.rotation
			JoinResult1.scale = JoinResult.scale
		end
	elseif AssetTypeIdStringToMakeupType[JoinResult.itemSubType] then
		JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
			isLayered = true,
			order = JoinResult.order or LayeredMakeupOrder[JoinResult.itemSubType]
		})
	end
	JoinResult1.itemRecency = if LookType1 == LookType.Avatar or FFlagAXCatalogMakeupSupport and LookType1 == LookType.Makeup then JoinResult.tryOnItemOrder else ItemRecency
	ItemRecency += 1
	
	return JoinResult1
end

local function formatBundleFromLookOutfit(JoinResult, LookId)
	-- upvalues: FFlagAXMISEnableMultiShopping (copy), LayeredClothingOrder (copy), LayeredMakeupOrder (copy), ItemRecency (ref)
	local Data = {
		version = "1",
		isUnequipped = false,
		receivedBundleInfo = false,
		selectedInTryOnManager = JoinResult.isNotSelectable ~= true,
		itemType = JoinResult.itemType,
		itemId = JoinResult.itemId,
		itemSubType = if FFlagAXMISEnableMultiShopping then JoinResult.itemSubType else nil,
		lookId = LookId
	}
	local BundleInfo = {}
	
	for _, Item in JoinResult.items do
		BundleInfo[Item.itemId] = {
			assetType = Item.itemSubType,
			order = LayeredClothingOrder[Item.itemSubType] or LayeredMakeupOrder[Item.itemSubType],
			headShape = Item.headShape
		}
	end
	Data.bundleInfo = BundleInfo
	Data.itemRecency = JoinResult.tryOnItemOrder or ItemRecency
	ItemRecency += 1
	
	return Data
end

local function removeItem(p1, TryOnItems, JoinResult)
	-- upvalues: GetTryOnItemReducerKeyFunction (copy), AssetTypeNameToIdString (copy), ItemTypeEnum (copy), BundleTypeIdStringToNameForBackend (copy), CryoModule (copy)
	local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(JoinResult.itemId, JoinResult.itemType)
	local TryOnItem = TryOnItems[TryOnItemReducerKey]
	TryOnItem.isUnequipped = true
	local IsItemSubTypeMatch = JoinResult.itemSubType == AssetTypeNameToIdString.Face
	local IsBody: boolean = JoinResult.itemType == ItemTypeEnum.Bundle and BundleTypeIdStringToNameForBackend[JoinResult.itemSubType] == "Body"
	
	return CryoModule.Dictionary.join(p1, {
		TryOnItems = CryoModule.Dictionary.join(TryOnItems, { [TryOnItemReducerKey] = CryoModule.None }),
		LastToggledItem = TryOnItem,
		LastTryOnClassicHeadShape = if IsItemSubTypeMatch then CryoModule.None else nil,
		BodyColor3s = if IsBody then CryoModule.None else nil,
		BodyPartColorRangeIds = if IsBody then CryoModule.None else nil
	})
end

local function isAnimationOrEmoteItem(JoinResult): boolean --[[ Line: 348 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ItemTypeEnum (copy), AssetTypeNameToIdString (copy), BundleTypeIdStrings (copy)
	return JoinResult.itemType == ItemTypeEnum.Asset and JoinResult.itemSubType == AssetTypeNameToIdString.EmoteAnimation or JoinResult.itemType == ItemTypeEnum.Bundle and JoinResult.itemSubType == tostring(BundleTypeIdStrings.Animations)
end

local function getTryOnItemsContainsRecolorableBody(JoinResult): boolean
	-- upvalues: BundleTypeIdStringToNameForBackend (copy)
	for _, JoinResult1 in JoinResult do
		if JoinResult1.itemType == "Bundle" and BundleTypeIdStringToNameForBackend[JoinResult1.itemSubType] == "Body" and JoinResult1.isRecolorable then
			return true
		end
	end
	return false
end

local function getTryOnItemsMakeupAndAvatarLookIds(TryOnItems)
	-- upvalues: CryoModule (copy), MakeupLookAssetTypes (copy)
	local None = CryoModule.None
	local None1 = CryoModule.None
	
	for _, TryOnItem in TryOnItems do
		if TryOnItem.lookId and not MakeupLookAssetTypes[TryOnItem.itemSubType] then
			None = TryOnItem.lookId
		end
		if TryOnItem.lookId and MakeupLookAssetTypes[TryOnItem.itemSubType] then
			None1 = TryOnItem.lookId
		end
	end
	return None, None1
end

local function reconcileAllTryOnState(JoinResult)
	-- upvalues: FFlagAXMISEnableMultiShopping (copy), getTryOnItemsMakeupAndAvatarLookIds (copy), getTryOnItemsContainsRecolorableBody (copy), FFlagAXPhotoboothMomentsPage (copy), CryoModule (copy), TutilsModule (copy), LookType (copy), FFlagAXLookTryOnConvertR6ToR15 (copy), FFlagAXTryOnWithoutEquippedBody (copy)
	local TryOnItems = JoinResult.TryOnItems
	local None = nil
	local v1 = nil
	
	if FFlagAXMISEnableMultiShopping then
		None, v81 = getTryOnItemsMakeupAndAvatarLookIds(TryOnItems)
	end
	local TryOnItemsContainsRecolorableBody = getTryOnItemsContainsRecolorableBody(TryOnItems)
	
	if FFlagAXMISEnableMultiShopping then
		TryOnItemsContainsRecolorableBody = TryOnItemsContainsRecolorableBody or None ~= nil
	end
	if FFlagAXPhotoboothMomentsPage then
		TryOnItemsContainsRecolorableBody = TryOnItemsContainsRecolorableBody or JoinResult.OutfitId ~= nil
	end
	local BodyColor3s = if TryOnItemsContainsRecolorableBody then JoinResult.BodyColor3s else CryoModule.None
	local BodyPartColorRangeIds = if TryOnItemsContainsRecolorableBody then JoinResult.BodyPartColorRangeIds else CryoModule.None
	local DefaultTryOnBodyColorsToggled = if TryOnItemsContainsRecolorableBody then JoinResult.DefaultTryOnBodyColorsToggled else false
	local IsFieldCountResultMatch = if FFlagAXMISEnableMultiShopping then TutilsModule.fieldCount(TryOnItems) == 0 else nil
	local None1 = if FFlagAXMISEnableMultiShopping then if IsFieldCountResultMatch then CryoModule.None else JoinResult.LookType else nil
	local None2 = if FFlagAXMISEnableMultiShopping then if IsFieldCountResultMatch or not v1 then CryoModule.None else LookType.Makeup else nil
	
	return CryoModule.Dictionary.join(JoinResult, {
		BodyColor3s = BodyColor3s,
		BodyPartColorRangeIds = BodyPartColorRangeIds,
		DefaultTryOnBodyColorsToggled = DefaultTryOnBodyColorsToggled,
		AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and None == CryoModule.None and JoinResult.OutfitId == nil then CryoModule.None else nil,
		LookId = if FFlagAXMISEnableMultiShopping then None else nil,
		LookType = if FFlagAXMISEnableMultiShopping then None1 else nil,
		MakeupLookId = if FFlagAXMISEnableMultiShopping then v1 else nil,
		MakeupLookType = if FFlagAXMISEnableMultiShopping then None2 else nil,
		ShouldTryOnWithoutEquippedItems = if FFlagAXMISEnableMultiShopping then not IsFieldCountResultMatch and JoinResult.ShouldTryOnWithoutEquippedItems else nil,
		ShouldTryOnWithoutEquippedBody = if FFlagAXTryOnWithoutEquippedBody then not IsFieldCountResultMatch and JoinResult.ShouldTryOnWithoutEquippedBody else nil
	})
end

local Tbl = {
	DefaultTryOnBodyColorsToggled = false,
	LookId = nil,
	LookType = nil,
	MakeupLookId = nil,
	MakeupLookType = nil,
	LastToggledLookType = nil,
	LastTryOnClassicHeadShape = nil,
	BackgroundPreview = nil,
	AvatarType = nil,
	OutfitId = nil,
	TryOnItems = {},
	OutfitIdMap = {},
	ShouldTryOnWithoutEquippedItems = not FFlagAXMISEnableMultiShopping and nil,
	ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil
}

return RoduxModule.createReducer(Tbl, {
	[TryOnColorUpdatedModule.name] = function(p1, p2)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(p1 or Tbl)
		Copy.BodyColor3s = p2.colors
		Copy.BodyPartColorRangeIds = p2.bodyPartColorRangeIds
		
		return Copy
	end,
	[ToggleTryOnModule.name] = function(p1, JoinResult)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), FFlagAXMISEnableMultiShopping (copy), reconcileAllTryOnState (copy), removeItem (copy), ReducerUtilsModule (copy), formatItem (copy), GetFilteredTryOnItemsFunction (copy), ItemTypeEnum (copy), AssetTypeNameToIdString (copy), BundleTypeIdStrings (copy), CryoModule (copy), FFlagAXLookTryOnConvertR6ToR15 (copy), getTryOnItemsContainsRecolorableBody (copy), FFlagAXPhotoboothMomentsPage (copy), FFlagAXCatalogMakeupSupport (copy), RemoveMakeupAssetsFromTryOnsIfOverLimitFunction (copy), isAnimationOrEmoteItem (copy)
		local Tbl1 = if p1 then p1 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local HasLookId = Tbl1.LookId ~= nil
		local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(JoinResult.itemId, JoinResult.itemType)
		
		if not (if FFlagAXMISEnableMultiShopping then TryOnItems[TryOnItemReducerKey] ~= nil else TryOnItems[TryOnItemReducerKey] ~= nil and not HasLookId) then
			if FFlagAXMISEnableMultiShopping and JoinResult.resetTryOnsBeforeToggleOn then
				TryOnItems = {}
			end
			local FilterTryOnsResult = ReducerUtilsModule.filterTryOns(TryOnItems, JoinResult)
			local FormatItemResult = formatItem(JoinResult, false)
			
			if FFlagAXMISEnableMultiShopping then
				FilterTryOnsResult = GetFilteredTryOnItemsFunction(TryOnItems, FormatItemResult)
			end
			local FormatItemResult1 = if isAnimationOrEmoteItem(FormatItemResult) then FormatItemResult else nil
			
			if not FFlagAXMISEnableMultiShopping and HasLookId then
				return CryoModule.Dictionary.join(Tbl1, {
					DefaultTryOnBodyColorsToggled = false,
					TryOnItems = { [JoinResult.itemId] = FormatItemResult },
					LastToggledItem = FormatItemResult,
					LastAnimOrEmoteToggledItem = FormatItemResult1,
					LookId = CryoModule.None,
					AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and Tbl1.OutfitId == nil then CryoModule.None else nil,
					BodyColor3s = {},
					BodyPartColorRangeIds = CryoModule.None
				})
			end
			local JoinResult1 = CryoModule.Dictionary.join(FilterTryOnsResult, { [TryOnItemReducerKey] = FormatItemResult })
			local TryOnItemsContainsRecolorableBody = getTryOnItemsContainsRecolorableBody(JoinResult1)
			
			if FFlagAXPhotoboothMomentsPage then
				TryOnItemsContainsRecolorableBody = TryOnItemsContainsRecolorableBody or Tbl1.OutfitId ~= nil
			end
			local JoinResult2 = CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = JoinResult1,
				LastToggledItem = FormatItemResult,
				LastAnimOrEmoteToggledItem = FormatItemResult1,
				BodyColor3s = if TryOnItemsContainsRecolorableBody then Tbl1.BodyColor3s else CryoModule.None,
				BodyPartColorRangeIds = if TryOnItemsContainsRecolorableBody then Tbl1.BodyPartColorRangeIds else CryoModule.None,
				DefaultTryOnBodyColorsToggled = if TryOnItemsContainsRecolorableBody then Tbl1.DefaultTryOnBodyColorsToggled else false
			})
			
			if not FFlagAXMISEnableMultiShopping then
				return JoinResult2
			end
			if FFlagAXCatalogMakeupSupport then
				JoinResult1 = RemoveMakeupAssetsFromTryOnsIfOverLimitFunction(JoinResult1)
			end
			JoinResult2 = CryoModule.Dictionary.join(JoinResult2, {
				TryOnItems = JoinResult1,
				LastToggledItem = FormatItemResult,
				LastAnimOrEmoteToggledItem = FormatItemResult1
			})
			
			return reconcileAllTryOnState(JoinResult2)
		elseif FFlagAXMISEnableMultiShopping then
			return reconcileAllTryOnState(removeItem(Tbl1, TryOnItems, JoinResult))
		else
			return removeItem(Tbl1, TryOnItems, JoinResult)
		end
	end,
	[TryOnClassicHeadShapeModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			LastTryOnClassicHeadShape = if p2.headShape then p2.headShape else CryoModule.None
		})
	end,
	[TryOnLooksOutfitModule.name] = function(p1, p2)
		-- upvalues: Tbl (copy), FFlagAXMISEnableMultiShopping (copy), FFlagAXCatalogMakeupSupport (copy), LookType (copy), MakeupLookAssetTypes (copy), GetTryOnItemReducerKeyFunction (copy), formatItemFromLookOutfit (copy), FFlagAXPhotoboothMomentsPage (copy), formatBundleFromLookOutfit (copy), CryoModule (copy), FFlagAXTryOnWithoutEquippedBody (copy), FFlagAXLookTryOnConvertR6ToR15 (copy)
		local Tbl1 = if p1 then p1 else Tbl
		local TryOnItems = {}
		
		if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport and p2.lookType == LookType.Makeup then
			TryOnItems = table.clone(Tbl1.TryOnItems)
			
			for i, TryOnItem in TryOnItems do
				if MakeupLookAssetTypes[TryOnItem.itemSubType] then
					TryOnItems[i] = nil
				end
			end
		end
		for _, JoinResult in p2.assetItemIdTypeAndSubtype do
			TryOnItems[GetTryOnItemReducerKeyFunction(JoinResult.itemId, JoinResult.itemType)] = formatItemFromLookOutfit(JoinResult, p2.lookType, if FFlagAXMISEnableMultiShopping then p2.lookId else nil, if FFlagAXPhotoboothMomentsPage then p2.outfitId else nil)
		end
		if p2.bundleItemIdTypeAndSubtype ~= nil then
			for _, JoinResult1 in p2.bundleItemIdTypeAndSubtype do
				TryOnItems[GetTryOnItemReducerKeyFunction(JoinResult1.itemId, JoinResult1.itemType)] = formatBundleFromLookOutfit(JoinResult1, if FFlagAXMISEnableMultiShopping then p2.lookId else nil)
			end
		end
		if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport and p2.lookType == LookType.Makeup then
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = TryOnItems,
				MakeupLookId = if p2.lookId then p2.lookId else CryoModule.None,
				MakeupLookType = p2.lookType,
				LastToggledLookType = p2.lookType,
				MakeupLookAnalyticsInfo = if p2.analyticsInfo then p2.analyticsInfo else CryoModule.None
			})
		else
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = TryOnItems,
				LookId = if p2.lookId then p2.lookId else CryoModule.None,
				LookAnalyticsInfo = if p2.analyticsInfo then p2.analyticsInfo else CryoModule.None,
				LookType = p2.lookType,
				MakeupLookId = CryoModule.None,
				MakeupLookType = CryoModule.None,
				MakeupLookAnalyticsInfo = CryoModule.None,
				LastToggledLookType = if FFlagAXMISEnableMultiShopping then p2.lookType else nil,
				BodyColor3s = if p2.bodyColor3s then p2.bodyColor3s else CryoModule.None,
				BodyPartColorRangeIds = if p2.bodyPartColorRangeIds then p2.bodyPartColorRangeIds else CryoModule.None,
				DefaultTryOnBodyColorsToggled = CryoModule.None,
				Scale = if p2.scale then p2.scale else CryoModule.None,
				ShouldTryOnWithoutEquippedItems = if FFlagAXMISEnableMultiShopping then p2.lookId ~= nil or FFlagAXPhotoboothMomentsPage and p2.outfitId ~= nil else nil,
				ShouldTryOnWithoutEquippedBody = if FFlagAXTryOnWithoutEquippedBody then p2.shouldTryOnWithoutEquippedBody == true else nil,
				AvatarType = if FFlagAXPhotoboothMomentsPage or FFlagAXLookTryOnConvertR6ToR15 then if p2.avatarType then p2.avatarType else CryoModule.None else nil,
				OutfitId = if FFlagAXPhotoboothMomentsPage then if p2.outfitId == nil then CryoModule.None else p2.outfitId else nil
			})
		end
	end,
	[SetEquippedInTryOnManagerModule.name] = function(p3, JoinResult)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), CryoModule (copy)
		local Tbl1 = if p3 then p3 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(JoinResult.itemId, JoinResult.itemType)
		
		if TryOnItems[TryOnItemReducerKey] == nil then
			return Tbl1
		else
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
					[TryOnItemReducerKey] = CryoModule.Dictionary.join(TryOnItems[TryOnItemReducerKey], {
						selectedInTryOnManager = JoinResult.selectedInTryOnManager
					})
				})
			})
		end
	end,
	[SetSelectedTimedOptionModule.name] = function(p3, JoinResult)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), CryoModule (copy)
		local Tbl1 = if p3 then p3 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(JoinResult.itemId, JoinResult.itemType)
		
		if TryOnItems[TryOnItemReducerKey] == nil then
			return Tbl1
		else
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
					[TryOnItemReducerKey] = CryoModule.Dictionary.join(TryOnItems[TryOnItemReducerKey], {
						selectedTimedOptionIndex = JoinResult.selectedTimedOptionIndex
					})
				})
			})
		end
	end,
	[RemoveUnselectedItemsFromTryOnModule.name] = function(p3, _)
		-- upvalues: Tbl (copy), CryoModule (copy)
		local Tbl1 = if p3 then p3 else Tbl
		local TryOnItems = {}
		
		for i, Value in Tbl1.TryOnItems or {} do
			if Value.selectedInTryOnManager then
				TryOnItems[i] = Value
			end
		end
		return CryoModule.Dictionary.join(Tbl1, { TryOnItems = TryOnItems })
	end,
	[RemoveLookFromTryOnModule.name] = if FFlagAXMISEnableMultiShopping then function(p4, p5)
		-- upvalues: Tbl (copy), FFlagAXCatalogMakeupSupport (copy), CryoModule (copy), FFlagAXLookTryOnConvertR6ToR15 (copy), FFlagAXTryOnWithoutEquippedBody (copy)
		local Tbl1 = if p4 then p4 else Tbl
		local TryOnItems = {}
		
		for i, Value in Tbl1.TryOnItems or {} do
			if Value.lookId ~= p5.lookId then
				TryOnItems[i] = Value
			end
		end
		if FFlagAXCatalogMakeupSupport and Tbl1.MakeupLookId == p5.lookId then
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = TryOnItems,
				MakeupLookId = CryoModule.None,
				MakeupLookType = CryoModule.None,
				MakeupLookAnalyticsInfo = CryoModule.None,
				LastToggledLookType = CryoModule.None
			})
		else
			return CryoModule.Dictionary.join(Tbl1, {
				ShouldTryOnWithoutEquippedItems = false,
				TryOnItems = TryOnItems,
				LookId = CryoModule.None,
				AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and Tbl1.OutfitId == nil then CryoModule.None else nil,
				LookType = CryoModule.None,
				LookAnalyticsInfo = CryoModule.None,
				BodyColor3s = CryoModule.None,
				BodyPartColorRangeIds = CryoModule.None,
				Scale = CryoModule.None,
				LastToggledLookType = CryoModule.None,
				ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil
			})
		end
	end else nil,
	[RemoveFromTryOnModule.name] = function(p6, JoinResult)
		-- upvalues: Tbl (copy), FindItemInTryOnItemsFunction (copy), reconcileAllTryOnState (copy), removeItem (copy)
		local Tbl1 = if p6 then p6 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local ItemInTryOnItems = FindItemInTryOnItemsFunction(TryOnItems, JoinResult.itemId, JoinResult.itemType)
		
		if ItemInTryOnItems == nil then
			return Tbl1
		else
			return reconcileAllTryOnState(removeItem(Tbl1, TryOnItems, ItemInTryOnItems))
		end
	end,
	[RemoveLookItemsFromTryOnModule.name] = function(p6, p7)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), ItemTypeEnum (copy), CryoModule (copy), FFlagAXLookTryOnConvertR6ToR15 (copy), FFlagAXMISEnableMultiShopping (copy), FFlagAXTryOnWithoutEquippedBody (copy), FFlagAXCatalogMakeupSupport (copy)
		local Tbl1 = if p6 then p6 else Tbl
		
		if p7.lookId == Tbl1.LookId then
			local TryOnItems = Tbl1.TryOnItems or {}
			
			for _, AssetId in p7.assetIds do
				local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(AssetId, ItemTypeEnum.Asset)
				
				if TryOnItems[TryOnItemReducerKey] ~= nil then
					TryOnItems = CryoModule.Dictionary.join(TryOnItems, { [TryOnItemReducerKey] = CryoModule.None })
				end
			end
			if p7.bundleIds ~= nil then
				for _, BundleId in p7.bundleIds do
					local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(BundleId, ItemTypeEnum.Bundle)
					
					if TryOnItems[TryOnItemReducerKey] ~= nil then
						TryOnItems = CryoModule.Dictionary.join(TryOnItems, { [TryOnItemReducerKey] = CryoModule.None })
					end
				end
			end
			Tbl1 = CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = TryOnItems,
				LookId = CryoModule.None,
				AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and Tbl1.OutfitId == nil then CryoModule.None else nil,
				LookType = CryoModule.None,
				BodyColor3s = CryoModule.None,
				BodyPartColorRangeIds = CryoModule.None,
				Scale = CryoModule.None,
				ShouldTryOnWithoutEquippedItems = not FFlagAXMISEnableMultiShopping and nil,
				ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil
			})
		end
		if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport and p7.lookId == Tbl1.MakeupLookId then
			local TryOnItems = Tbl1.TryOnItems or {}
			
			for _, AssetId1 in p7.assetIds do
				local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(AssetId1, ItemTypeEnum.Asset)
				
				if TryOnItems[TryOnItemReducerKey] ~= nil then
					TryOnItems = CryoModule.Dictionary.join(TryOnItems, { [TryOnItemReducerKey] = CryoModule.None })
				end
			end
			if p7.bundleIds ~= nil then
				for _, BundleId1 in p7.bundleIds do
					local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(BundleId1, ItemTypeEnum.Bundle)
					
					if TryOnItems[TryOnItemReducerKey] ~= nil then
						TryOnItems = CryoModule.Dictionary.join(TryOnItems, { [TryOnItemReducerKey] = CryoModule.None })
					end
				end
			end
			Tbl1 = CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = TryOnItems,
				MakeupLookId = CryoModule.None,
				MakeupLookType = CryoModule.None
			})
		end
		return Tbl1
	end,
	[ReceivedBundleInfoForTryOnModule.name] = function(p8, JoinResult)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), ItemTypeEnum (copy), CryoModule (copy)
		local Tbl1 = if p8 then p8 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(JoinResult.itemId, ItemTypeEnum.Bundle)
		
		if TryOnItems[TryOnItemReducerKey] then
			local Copy = table.clone(Tbl1.OutfitIdMap or {})
			Copy[JoinResult.itemId] = JoinResult.outfitId
			
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
					[TryOnItemReducerKey] = CryoModule.Dictionary.join(TryOnItems[TryOnItemReducerKey], { receivedBundleInfo = true })
				}),
				OutfitIdMap = Copy
			})
		else
			return Tbl1
		end
	end,
	[ClearTryOnsModule.name] = function(p8, p9)
		-- upvalues: FFlagAXPhotoboothMomentsPage (copy), CryoModule (copy), Tbl (copy), FFlagAXMISEnableMultiShopping (copy), FFlagAXTryOnWithoutEquippedBody (copy), FFlagAXCatalogMakeupSupport (copy)
		if p8 then
			local RetainTryOnColor = not (if FFlagAXPhotoboothMomentsPage then p8.LookId ~= nil or p8.OutfitId ~= nil else p8.LookId ~= nil) and p9.retainTryOnColor
			
			return CryoModule.Dictionary.join(Tbl, {
				LastTryOnClassicHeadShape = p8.LastTryOnClassicHeadShape,
				DefaultTryOnBodyColorsToggled = if RetainTryOnColor then p8.DefaultTryOnBodyColorsToggled else nil,
				BodyColor3s = if RetainTryOnColor then p8.BodyColor3s else nil,
				BodyPartColorRangeIds = if RetainTryOnColor then p8.BodyPartColorRangeIds else nil,
				OutfitIdMap = if p8 then p8.OutfitIdMap else {},
				ShouldTryOnWithoutEquippedItems = not FFlagAXMISEnableMultiShopping and nil,
				ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil,
				LastToggledLookType = if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport then CryoModule.None else nil
			})
		else
			return Tbl
		end
	end,
	[NavigatedToNonTryOnPageModule.name] = function(p8, _)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(Tbl)
		
		if p8 and p8.OutfitIdMap then
			Copy.OutfitIdMap = p8.OutfitIdMap
		end
		return Copy
	end,
	[NavigatedToTryOnPageModule.name] = function(p8, _)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(Tbl)
		
		if p8 and p8.OutfitIdMap then
			Copy.OutfitIdMap = p8.OutfitIdMap
		end
		return Copy
	end,
	[SetBackgroundPreviewModule.name] = function(p8, p9)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(p8 or Tbl)
		Copy.BackgroundPreview = p9.previewKey
		
		return Copy
	end,
	[DefaultTryOnBodyColorsToggledModule.name] = function(p8, p9)
		-- upvalues: Tbl (copy)
		local Copy = table.clone(p8 or Tbl)
		Copy.DefaultTryOnBodyColorsToggled = p9.state
		
		return Copy
	end,
	[SetOrderForTryOnsModule.name] = function(p8, p9)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), ItemTypeEnum (copy), CryoModule (copy), Constants (copy)
		local Tbl1 = if p8 then p8 else Tbl
		local TryOnItems = nil
		
		for i, Order in p9.itemIdToOrderMap do
			TryOnItems = Tbl1.TryOnItems or {}
			local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(i, ItemTypeEnum.Asset)
			
			if TryOnItems[TryOnItemReducerKey] and TryOnItems[TryOnItemReducerKey].itemType ~= ItemTypeEnum.Bundle then
				Tbl1 = CryoModule.Dictionary.join(Tbl1, {
					TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
						[TryOnItemReducerKey] = CryoModule.Dictionary.join(TryOnItems[TryOnItemReducerKey], { order = Order })
					})
				})
			elseif not TryOnItems[TryOnItemReducerKey] then
				for i1, TryOnItem in TryOnItems do
					if TryOnItem.bundleInfo and TryOnItem.bundleInfo[i] and TryOnItem.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
						local BundleInfo = TryOnItem.bundleInfo
						Tbl1 = CryoModule.Dictionary.join(p8, {
							TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
								[i1] = CryoModule.Dictionary.join(TryOnItems[i1], {
									bundleInfo = CryoModule.Dictionary.join(BundleInfo, {
										[i] = CryoModule.Dictionary.join(BundleInfo[i], { order = Order })
									})
								})
							})
						})
						break
					end
				end
			end
		end
		return Tbl1
	end,
	[SetAccessoryAdjustmentsModule.name] = function(p10, JoinResult)
		-- upvalues: Tbl (copy), CryoModule (copy)
		local Tbl1 = if p10 then p10 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		
		for i, TryOnItem in TryOnItems do
			if TryOnItem.itemType ~= "Asset" then
				if TryOnItem.itemType == "Bundle" then
					for i1, TryOnItem1 in TryOnItems do
						if TryOnItem1.bundleInfo and TryOnItem1.bundleInfo[JoinResult.itemId] then
							local BundleInfo = TryOnItem1.bundleInfo
							
							return CryoModule.Dictionary.join(p10, {
								TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
									[i1] = CryoModule.Dictionary.join(TryOnItems[i1], {
										bundleInfo = CryoModule.Dictionary.join(BundleInfo, {
											[JoinResult.itemId] = CryoModule.Dictionary.join(BundleInfo[JoinResult.itemId], {
												position = JoinResult.position,
												rotation = JoinResult.rotation,
												scale = JoinResult.scale
											})
										})
									})
								})
							})
						end
					end
				end
			elseif TryOnItem.itemId == JoinResult.itemId then
				return CryoModule.Dictionary.join(Tbl1, {
					TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
						[i] = CryoModule.Dictionary.join(TryOnItem, {
							position = JoinResult.position,
							rotation = JoinResult.rotation,
							scale = JoinResult.scale
						})
					})
				})
			end
		end
		return Tbl1
	end,
	[AddSelectedBundleInfoModule.name] = function(p11, p12)
		-- upvalues: Tbl (copy), GetTryOnItemReducerKeyFunction (copy), ItemTypeEnum (copy), CryoModule (copy)
		local Tbl1 = if p11 then p11 else Tbl
		local TryOnItems = Tbl1.TryOnItems or {}
		local TryOnItemReducerKey = GetTryOnItemReducerKeyFunction(p12.bundleId, ItemTypeEnum.Bundle)
		
		if TryOnItems[TryOnItemReducerKey] then
			return CryoModule.Dictionary.join(Tbl1, {
				TryOnItems = CryoModule.Dictionary.join(TryOnItems, {
					[TryOnItemReducerKey] = CryoModule.Dictionary.join(TryOnItems[TryOnItemReducerKey], { bundleInfo = p12.bundleInfo })
				})
			})
		else
			return Tbl1
		end
	end,
	[SetOutfitTryOnsModule.name] = function(_, p11)
		return p11.outfitTryOns
	end,
	[RemoveLookModule.name] = function(p11, p12)
		-- upvalues: Tbl (copy), FFlagAXMISEnableMultiShopping (copy), FFlagAXCatalogMakeupSupport (copy), CryoModule (copy), FFlagAXLookTryOnConvertR6ToR15 (copy), FFlagAXTryOnWithoutEquippedBody (copy)
		local Tbl1 = if p11 then p11 else Tbl
		
		if p12.lookId == Tbl1.LookId or FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport and p12.lookId == Tbl1.MakeupLookId then
			local TryOnItems = {}
			
			if FFlagAXMISEnableMultiShopping then
				for i, Value in Tbl1.TryOnItems or {} do
					if Value.lookId ~= p12.lookId then
						TryOnItems[i] = Value
					end
				end
			end
			if FFlagAXMISEnableMultiShopping and FFlagAXCatalogMakeupSupport then
				if p12.lookId == Tbl1.LookId then
					Tbl1 = CryoModule.Dictionary.join(Tbl1, {
						ShouldTryOnWithoutEquippedItems = false,
						TryOnItems = TryOnItems,
						LookId = CryoModule.None,
						AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and Tbl1.OutfitId == nil then CryoModule.None else nil,
						LookType = CryoModule.None,
						BodyColor3s = CryoModule.None,
						BodyPartColorRangeIds = CryoModule.None,
						Scale = CryoModule.None,
						ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil,
						LastToggledLookType = CryoModule.None
					})
				end
				if p12.lookId == Tbl1.MakeupLookId then
					Tbl1 = CryoModule.Dictionary.join(Tbl1, {
						TryOnItems = TryOnItems,
						MakeupLookId = CryoModule.None,
						MakeupLookType = CryoModule.None,
						LastToggledLookType = CryoModule.None
					})
					
					return Tbl1
				end
			else
				Tbl1 = CryoModule.Dictionary.join(Tbl1, {
					TryOnItems = TryOnItems,
					LookId = CryoModule.None,
					AvatarType = if FFlagAXLookTryOnConvertR6ToR15 and Tbl1.OutfitId == nil then CryoModule.None else nil,
					LookType = CryoModule.None,
					BodyColor3s = CryoModule.None,
					BodyPartColorRangeIds = CryoModule.None,
					Scale = CryoModule.None,
					ShouldTryOnWithoutEquippedItems = not FFlagAXMISEnableMultiShopping and nil,
					ShouldTryOnWithoutEquippedBody = not FFlagAXTryOnWithoutEquippedBody and nil
				})
			end
		end
		return Tbl1
	end,
	[CharacterHistoryStateChangeButtonActivated.name] = function(p13, p14)
		if p14.tryOn and p14.tryOn.OutfitTryOn then
			return table.clone(p14.tryOn.OutfitTryOn)
		else
			return p13
		end
	end,
	[SetLastToggledLookTypeModule.name] = if FFlagAXMISEnableMultiShopping then function(p13, p14)
		-- upvalues: Tbl (copy), CryoModule (copy)
		return CryoModule.Dictionary.join(if p13 then p13 else Tbl, { LastToggledLookType = p14.lastToggledLookType })
	end else nil
})