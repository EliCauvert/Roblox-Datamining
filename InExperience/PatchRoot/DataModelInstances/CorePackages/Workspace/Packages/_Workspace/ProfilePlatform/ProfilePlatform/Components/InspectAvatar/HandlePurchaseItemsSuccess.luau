-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local CatalogNetworkingModule = require(Parent.CatalogNetworking)
local PurchaseDetailsStore = CatalogNetworkingModule.PurchaseDetailsStore
local BundleOwnershipStore = CatalogNetworkingModule.BundleOwnershipStore
local _ = require(ProfilePlatform.Contexts.ProfileWrapperContext)
local MarketplaceUnifiedAction = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedAction
local EnumsModule = require(ProfilePlatform.Common.Enums)
local SendProfilePurchaseEventsModule = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileInspectAndBuyRefreshBalanceAfterPurchaseModule = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase)
local FFlagProfileUnifiedPurchaseLoggingModule = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)

local function buildEquippableAssets(PurchasedWearIds, OwnedAssetIds, WearTypeMap)
	local List = {}
	local T = {}
	
	local function append(List1)
		-- upvalues: T (copy), WearTypeMap (copy), List (copy)
		for _, Value in List1 do
			if not T[Value] then
				local WearType = WearTypeMap[Value]
				
				if WearType then
					T[Value] = true
					table.insert(List, {
						assetTypeId = tostring(WearType),
						assetId = tostring(Value)
					})
				end
			end
		end
	end
	
	append(PurchasedWearIds)
	append(OwnedAssetIds)
	
	return List
end

local function parseLineItems(LineItems)
	local List = {}
	local List1 = {}
	local Count = 0
	
	for _, LineItem in LineItems do
		if LineItem.status ~= "SUCCEEDED" then
			Count += 1
			continue
		end
		if LineItem.bundleId then
			table.insert(List1, (tostring(LineItem.bundleId)))
			table.insert(List, (tostring(LineItem.bundleId)))
		elseif LineItem.assetId then
			table.insert(List, (tostring(LineItem.assetId)))
		end
	end
	return List, List1, Count
end

local function buildPurchasedItems(LineItems, PurchasedItems)
	-- upvalues: EnumsModule (copy)
	local ItemSubTypes = {}
	
	if PurchasedItems then
		for _, PurchasedItem in PurchasedItems do
			if PurchasedItem.itemSubType then
				ItemSubTypes[PurchasedItem.itemId] = PurchasedItem.itemSubType
			end
		end
	end
	local ItemInfos = {}
	
	for _, LineItem in LineItems do
		if LineItem.status == "SUCCEEDED" then
			local Text = if LineItem.bundleId then tostring(LineItem.bundleId) elseif LineItem.assetId then tostring(LineItem.assetId) else nil
			
			if Text then
				table.insert(ItemInfos, {
					itemId = Text,
					itemType = if LineItem.bundleId then EnumsModule.ItemTypes.Bundle else EnumsModule.ItemTypes.Asset,
					itemSubType = ItemSubTypes[Text],
					priceInRobux = LineItem.agreedPriceRobux
				})
			end
		end
	end
	return ItemInfos
end

return function(p1)
	-- upvalues: parseLineItems (copy), FFlagProfileUnifiedPurchaseLoggingModule (copy), SendProfilePurchaseEventsModule (copy), MarketplaceUnifiedAction (copy), buildPurchasedItems (copy), PurchaseDetailsStore (copy), BundleOwnershipStore (copy), buildEquippableAssets (copy), FFlagProfileInspectAndBuyRefreshBalanceAfterPurchaseModule (copy), SetCurrentToastMessageFunction (copy)
	local ResponseBody = p1.result and p1.result.responseBody
	local FulfillmentGroups = ResponseBody and ResponseBody.fulfillmentGroups
	local LineItems = FulfillmentGroups and FulfillmentGroups[1] and FulfillmentGroups[1].lineItems or {}
	local ParseLineItemsResult, ParseLineItemsResult2, ParseLineItemsResult3 = parseLineItems(LineItems)
	
	if FFlagProfileUnifiedPurchaseLoggingModule then
		SendProfilePurchaseEventsModule(MarketplaceUnifiedAction.PURCHASE_SUCCESS, buildPurchasedItems(LineItems, p1.purchasedItems), p1.profileWrapperContext.profileType)
	end
	PurchaseDetailsStore.markItemsOwned(ParseLineItemsResult)
	
	if #ParseLineItemsResult2 > 0 then
		BundleOwnershipStore.markOwned(ParseLineItemsResult2)
	end
	if p1.isWearAfterPurchaseChecked and p1.profileWrapperContext.postPurchase then
		local EquippableAssets = buildEquippableAssets(p1.purchasedWearIds or {}, p1.ownedAssetIds or {}, p1.wearTypeMap or {})
		
		if #EquippableAssets > 0 then
			if p1.avatarSaveContext and p1.avatarSaveContext.autoSaveNextNewSaveData then
				p1.avatarSaveContext.autoSaveNextNewSaveData()
			end
			p1.profileWrapperContext.postPurchase.wearAfterPurchase(EquippableAssets)
		end
	end
	if FFlagProfileInspectAndBuyRefreshBalanceAfterPurchaseModule and #ParseLineItemsResult > 0 then
		local PostPurchase = p1.profileWrapperContext.postPurchase
		
		if PostPurchase and PostPurchase.refreshRobuxBalance then
			PostPurchase.refreshRobuxBalance()
		end
	end
	p1.dispatch(SetCurrentToastMessageFunction(if ParseLineItemsResult3 == 0 then {
		isLocalized = true,
		toastType = "PurchaseMessage",
		toastMessage = if #ParseLineItemsResult == 1 then p1.localized.purchaseSuccessSingular else p1.localized.purchaseSuccessPlural
	} else {
		isLocalized = true,
		toastType = "PurchaseMessage",
		toastMessage = p1.localized.purchasePartialFailure
	}))
end