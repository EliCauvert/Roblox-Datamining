-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local SessionService = game:GetService("SessionService")
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local LocalizationModule = require(Parent.Localization)
local AXCommonModule = require(Parent.AXCommon)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local WearTimeSelectedOptionInList = require(Parent.AvatarExperienceTimedOptions).WearTimeSelectedOptionInList
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local ReactModule = require(Parent.React)
local UseConvertedItemDataModule = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local UseRobloxPlusUpsellModule = require(AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell)
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local _ = require(AvatarExperienceInspectAndBuy.Types)
local ConstantsModule = require(AvatarExperienceInspectAndBuy.Constants)
local AssetLocalizationKeys = ConstantsModule.AssetLocalizationKeys
local BundleLocalizationKeys = ConstantsModule.BundleLocalizationKeys
local PriceStatusLocalizationKeys = ConstantsModule.PriceStatusLocalizationKeys
local AvatarExperienceAnalyticsModule = require(Parent.AvatarExperienceAnalytics)
local AddUnifiedEventLoggingFunction = AvatarExperienceAnalyticsModule.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalyticsModule.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local _ = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local PriceStatusModule = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local GetItemThumbnailUrlModule = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local GetCatalogCardItemTypeModule = require(AvatarExperienceInspectAndBuy.Utils.getCatalogCardItemType)
local GetPriceLineContentModule = require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)
local GetPriceInRobuxFunction = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils).getPriceInRobux
local GetPriceStatusModule = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local CryoModule = require(Parent.Cryo)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseItemSelectionStoreFunction = require(AvatarExperienceInspectAndBuy.Contexts.ItemSelectionStoreContext).useItemSelectionStore
local FFlagAXMarketplaceLicensingItemCards = require(Parent.AvatarExperienceFlags).FFlagAXMarketplaceLicensingItemCards
local FFlagAXIaBPlusExclusiveUpsell = require(Parent.AvatarExperienceFlags).FFlagAXIaBPlusExclusiveUpsell
local CatalogItemCardStatusIconTypeEnum = AXCommonModule.Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

return function(p1, LayoutOrder, p2, Callback, XOffset)
	-- upvalues: UseTokensFunction (copy), UseConvertedItemDataModule (copy), ItemTypeEnum (copy), BundleLocalizationKeys (copy), AssetLocalizationKeys (copy), CryoModule (copy), PriceStatusLocalizationKeys (copy), FFlagAXIaBPlusExclusiveUpsell (copy), UseLocalizationFunction (copy), UseRobloxPlusUpsellModule (copy), UseItemSelectionStoreFunction (copy), UseSignalStateFunction (copy), ReactModule (copy), GetPriceStatusModule (copy), PriceStatusModule (copy), GetPriceInRobuxFunction (copy), GetItemThumbnailUrlModule (copy), GetCatalogCardItemTypeModule (copy), CatalogItemCardStatusIconTypeEnum (copy), RetrievalStatus (copy), GetAppFeaturePoliciesFunction (copy), FoundationModule (copy), GetPriceLineContentModule (copy), AddUnifiedEventLoggingFunction (copy), UnifiedEventLogEnums (copy), UnifiedLoggingSurface (copy), SessionService (copy), ItemCardThumbnail (copy), FFlagAXMarketplaceLicensingItemCards (copy), WearTimeSelectedOptionInList (copy)
	local UseTokensResult = UseTokensFunction()
	local UseConvertedItemDataModuleResult, UseConvertedItemDataModuleResult2 = UseConvertedItemDataModule(p1)
	local UseLocalizationResult = UseLocalizationFunction((CryoModule.Dictionary.join(if p1.itemType == ItemTypeEnum.Bundle then BundleLocalizationKeys else AssetLocalizationKeys, PriceStatusLocalizationKeys, if FFlagAXIaBPlusExclusiveUpsell then {
		exclusiveWithPlus = "Feature.Avatar.BackgroundGeneration.Label.ExclusiveWithPlus"
	} else {})))
	local UseRobloxPlusUpsellModuleResult = if FFlagAXIaBPlusExclusiveUpsell then UseRobloxPlusUpsellModule(UseConvertedItemDataModuleResult) else nil
	local UseItemSelectionStoreResult = UseItemSelectionStoreFunction()
	local UseSignalStateResult = UseSignalStateFunction(UseItemSelectionStoreResult.getItemData(p1.id))
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: GetPriceStatusModule (upval), UseConvertedItemDataModuleResult (copy), PriceStatusModule (upval)
		return GetPriceStatusModule(UseConvertedItemDataModuleResult) == PriceStatusModule.Owned
	end, { UseConvertedItemDataModuleResult })
	ReactModule.useEffect(function()
		-- upvalues: UseConvertedItemDataModuleResult (copy), GetPriceInRobuxFunction (upval), GetPriceStatusModule (upval), UseItemSelectionStoreResult (copy), p1 (copy)
		if UseConvertedItemDataModuleResult and UseConvertedItemDataModuleResult.timedOptions then
			local Copy = table.clone(UseConvertedItemDataModuleResult.timedOptions)
			table.insert(Copy, {
				days = 0,
				selected = true,
				price = GetPriceInRobuxFunction(UseConvertedItemDataModuleResult, GetPriceStatusModule(UseConvertedItemDataModuleResult)) or 0
			})
			UseItemSelectionStoreResult.setItemData(p1.id, { timedOptions = Copy })
		end
	end, {
		UseConvertedItemDataModuleResult,
		p1.id,
		UseItemSelectionStoreResult
	})
	local UseResult = ReactModule.useCallback(function(Price, Days)
		-- upvalues: UseSignalStateResult (copy), UseItemSelectionStoreResult (copy), p1 (copy)
		if not UseSignalStateResult or not UseSignalStateResult.timedOptions then return end
		local TimedOptions = {}
		
		for _, TimedOption in UseSignalStateResult.timedOptions do
			table.insert(TimedOptions, {
				days = TimedOption.days,
				price = TimedOption.price,
				selected = TimedOption.price == Price and (Days == nil or TimedOption.days == Days)
			})
		end
		UseItemSelectionStoreResult.setItemData(p1.id, { timedOptions = TimedOptions })
	end, { p1.id, UseSignalStateResult, UseItemSelectionStoreResult })
	local TimedOptions = UseSignalStateResult and UseSignalStateResult.timedOptions or nil
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: TimedOptions (copy)
		if not TimedOptions then
			return nil
		end
		for _, TimedOption in TimedOptions do
			if TimedOption.selected then
				return TimedOption.price
			end
		end
		return nil
	end, { TimedOptions })
	
	if UseConvertedItemDataModuleResult then
		local ItemThumbnailUrlModule = GetItemThumbnailUrlModule(p1)
		local UseLocalizationResultEntry = UseLocalizationResult[UseConvertedItemDataModuleResult.itemSubType]
		local CatalogCardItemTypeModule = GetCatalogCardItemTypeModule(UseConvertedItemDataModuleResult.itemRestrictions)
		local IconInfo = if UseConvertedItemDataModuleResult.timedOptions and not UseMemoResult then {
			type = "icon",
			iconType = CatalogItemCardStatusIconTypeEnum.Durable
		} else nil
		local List = if FFlagAXIaBPlusExclusiveUpsell and UseConvertedItemDataModuleResult2 == RetrievalStatus.Done and UseConvertedItemDataModuleResult.isPlusExclusive and not UseMemoResult and not GetAppFeaturePoliciesFunction().getDisableBlackbirdEntrypoints() then {
			{
				type = "text",
				text = UseLocalizationResult.exclusiveWithPlus,
				icon = FoundationModule.Enums.IconName.RobloxPlus
			}
		} elseif UseConvertedItemDataModuleResult2 == RetrievalStatus.Done then GetPriceLineContentModule(UseConvertedItemDataModuleResult, UseTokensResult, UseLocalizationResult) else nil
		local Element = if UseRobloxPlusUpsellModuleResult then ReactModule.createElement(FoundationModule.Button, {
			testId = `--economy-avatar-experience-button-item-row-get-roblox-plus-{p2}-{p0.itemType}-{p0.id}`,
			text = UseRobloxPlusUpsellModuleResult.text,
			size = FoundationModule.Enums.InputSize.Small,
			variant = FoundationModule.Enums.ButtonVariant.Standard,
			onActivated = UseRobloxPlusUpsellModuleResult.onActivated
		}) else nil
		local Data = if UseConvertedItemDataModuleResult.creator then {
			name = UseConvertedItemDataModuleResult.creator.creatorName or "",
			verified = UseConvertedItemDataModuleResult.creator.creatorHasVerifiedBadge
		} else nil
		local UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: AddUnifiedEventLoggingFunction (upval), UseRefResult (copy), UnifiedEventLogEnums (upval), UnifiedLoggingSurface (upval), p1 (copy), SessionService (upval)
			AddUnifiedEventLoggingFunction(UseRefResult, {
				action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
				surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY,
				elementName = "CLICK_INSPECTBUY_ITEM_" .. p1.id
			}, { sessionTagName = SessionService:GetSessionTag("level2a") })
		end, { p1.id })
		
		return {
			title = UseConvertedItemDataModuleResult.name,
			presentationSlot = ReactModule.createElement(ItemCardThumbnail, { url = ItemThumbnailUrlModule }),
			itemSubType = UseLocalizationResultEntry,
			itemType = CatalogCardItemTypeModule,
			creator = Data,
			itemLicensingInfo = if FFlagAXMarketplaceLicensingItemCards then UseConvertedItemDataModuleResult.itemLicensingInfo else nil,
			priceLineContent = List,
			LayoutOrder = LayoutOrder,
			Size = UDim2.fromOffset(XOffset, 0),
			headerSize = UDim2.fromOffset(XOffset, XOffset),
			footerAutomaticSize = Enum.AutomaticSize.XY,
			AutomaticSize = Enum.AutomaticSize.XY,
			onActivated = ReactModule.useCallback(function()
				-- upvalues: Callback (copy), p1 (copy)
				Callback(p1)
			end, { Callback, p1 }),
			ref = UseRefResult,
			itemStatus = IconInfo,
			isOwned = UseMemoResult,
			timedOptions = TimedOptions,
			onTimedOptionPriceChanged = UseResult,
			selectedTimedOptionPrice = UseMemoResult1,
			wearTimeSelectedOptionInList = WearTimeSelectedOptionInList,
			actionButton = Element
		}
	else
		return {}
	end
end