-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local PromiseModule = require(Parent.Promise)
local SharedFlagsModule = require(Parent.SharedFlags)
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local FFlagEnableInExperienceShop = SharedFlagsModule.FFlagEnableInExperienceShop
local FFlagEnableBonusJwtInShop = SharedFlagsModule.FFlagEnableBonusJwtInShop
local _ = require(script.Parent.multiGetProductInfo)
local ParseGamePassTrialAvailabilitiesModule = require(script.Parent.parseGamePassTrialAvailabilities)
local ShopItemMappingModule = require(script.Parent.shopItemMapping)
local HydrateRobuxBonusItemsModule = require(script.Parent.hydrateRobuxBonusItems)
local ToRobuxPackageItemFunction = require(script.Parent.robuxWidgetMapping).toRobuxPackageItem
local AppendBonusItemRequestsFunction = HydrateRobuxBonusItemsModule.appendBonusItemRequests
local MergeBonusItemDetailsIntoSectionsFunction = HydrateRobuxBonusItemsModule.mergeBonusItemDetailsIntoSections
local MakeRequestKeyFunction = ShopItemMappingModule.makeRequestKey
local ToShopItemFunction = ShopItemMappingModule.toShopItem
local LogCounterModule = require(InExperienceShop.Internal.logCounter)
local ProductInfoFailedItemsCounterModule = require(InExperienceShop.Events.ProductInfoFailedItemsCounter)
local FFlagEnableExperienceShopGlobalIconModule = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagIdentifyTopPicksByCategoryTypeModule = require(InExperienceShop.Flags.FFlagIdentifyTopPicksByCategoryType)
local FFlagParseStableCategoryIdModule = require(InExperienceShop.Flags.FFlagParseStableCategoryId)
local FFlagLuaAppEnableGamePassFreeTrialsModule = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local FreeTrialTopBarChipSettingName = game:DefineFastString("FreeTrialTopBarChipSettingName", "FreeTrialTopBarChip")

local function isNotificationSettingEnabled(IsEnabled) --[[ Line: 42 | Recovered 1 call inlined by the compiler ]]
	return if typeof(IsEnabled) == "boolean" then IsEnabled else typeof(IsEnabled) == "string" and IsEnabled == "true"
end

local function readFreeTrialTopBarChipFromNotificationSettings(p1)
	-- upvalues: FreeTrialTopBarChipSettingName (copy), isNotificationSettingEnabled (copy)
	local NotificationSettings = p1.notificationSettings
	
	if NotificationSettings == nil then
		return false
	end
	for _, NotificationSetting in ipairs(NotificationSettings) do
		if NotificationSetting.name == FreeTrialTopBarChipSettingName then
			local IsEnabled = NotificationSetting.isEnabled
			
			return isNotificationSettingEnabled(IsEnabled)
		end
	end
	return false
end

local Data = {
	name = "CommonUI.Features.Label.Home",
	id = ConstantsModule.HOME_CATEGORY_ID
}

return function(p2, Callback)
	-- upvalues: Data (copy), FFlagLuaAppEnableGamePassFreeTrialsModule (copy), ParseGamePassTrialAvailabilitiesModule (copy), ConstantsModule (copy), FFlagIdentifyTopPicksByCategoryTypeModule (copy), FFlagParseStableCategoryIdModule (copy), FFlagEnableInExperienceShop (copy), FFlagEnableBonusJwtInShop (copy), ToRobuxPackageItemFunction (copy), PromiseModule (copy), FFlagEnableExperienceShopGlobalIconModule (copy), readFreeTrialTopBarChipFromNotificationSettings (copy), AppendBonusItemRequestsFunction (copy), MakeRequestKeyFunction (copy), ToShopItemFunction (copy), LogCounterModule (copy), ProductInfoFailedItemsCounterModule (copy), MergeBonusItemDetailsIntoSectionsFunction (copy)
	local List = { Data }
	local T = {}
	local List1 = {}
	local List2 = {}
	local T1 = {}
	local ParseGamePassTrialAvailabilitiesModuleResult = if FFlagLuaAppEnableGamePassFreeTrialsModule and typeof(p2.gamePassTrialAvailabilities) == "table" then ParseGamePassTrialAvailabilitiesModule(p2.gamePassTrialAvailabilities) else nil
	
	for _, Category in ipairs(p2.categories) do
		if not ConstantsModule.BLACKLISTED_CATEGORY_NAMES[string.lower(Category.name)] then
			local Text = tostring(Category.id)
			table.insert(List, { id = Text, name = Category.name })
			local CategoryIndex = #T + 1
			local Data1 = { id = Text, name = Category.name, items = {} }
			local Metadata = Category.metadata
			
			if FFlagIdentifyTopPicksByCategoryTypeModule and Metadata ~= nil and Metadata.categoryType ~= nil then
				Data1.categoryType = Metadata.categoryType
			end
			if FFlagParseStableCategoryIdModule and Metadata ~= nil and Metadata.categoryId ~= nil then
				Data1.stableCategoryId = Metadata.categoryId
			end
			if FFlagParseStableCategoryIdModule and Metadata ~= nil and Metadata.categoryGroup ~= nil then
				Data1.categoryGroup = Metadata.categoryGroup
			end
			if FFlagEnableInExperienceShop and Metadata ~= nil and Metadata.paymentSessionId ~= nil then
				Data1.paymentSessionId = Metadata.paymentSessionId
			end
			if FFlagEnableBonusJwtInShop and Metadata ~= nil and Metadata.bonusJwt ~= nil then
				Data1.bonusJwt = Metadata.bonusJwt
			end
			T[CategoryIndex] = Data1
			local SectionItemIndex = 0
			
			for _, Item in ipairs(Category.items) do
				local Type = Item.type
				local Product = nil
				local ItemType = nil
				
				if Type == "Product" then
					Product = Enum.InfoType.Product
					ItemType = Type
				elseif Type == "GamePass" then
					Product = Enum.InfoType.GamePass
					ItemType = Type
				else
					if Type == "Robux" and FFlagEnableInExperienceShop then
						local RobuxPackageItem = ToRobuxPackageItemFunction(Item)
						
						if RobuxPackageItem ~= nil then
							if Data1.robuxPackages == nil then
								Data1.robuxPackages = {}
							end
							local RobuxPackages = Data1.robuxPackages
							
							if #RobuxPackages == 0 then
								RobuxPackageItem.isPrimaryRobuxPackage = true
							end
							table.insert(RobuxPackages, RobuxPackageItem)
						end
						continue
					end
					continue
				end
				SectionItemIndex += 1
				T1[CategoryIndex] = true
				table.insert(List1, { id = Item.id, infoType = Product })
				table.insert(List2, {
					categoryIndex = CategoryIndex,
					sectionId = Text,
					itemType = ItemType,
					sectionItemIndex = SectionItemIndex
				})
			end
		end
	end
	local function filterOutput(List1)
		-- upvalues: T1 (copy), List (copy), ConstantsModule (upval)
		local List2 = {}
		local T = {}
		
		for i, Value in ipairs(List1) do
			if T1[i] or Value.robuxPackages ~= nil and #Value.robuxPackages > 0 then
				table.insert(List2, Value)
				T[Value.id] = true
			end
		end
		local List3 = {}
		
		for _, Value in ipairs(List) do
			if Value.id == ConstantsModule.HOME_CATEGORY_ID or T[Value.id] then
				table.insert(List3, Value)
			end
		end
		return List3, List2
	end
	
	if Callback == nil then
		local Buffer = table.create(#List1)
		
		for i, Value in ipairs(List1) do
			local Item = List2[i]
			Buffer[i] = {
				id = Value.id,
				infoType = Value.infoType,
				itemType = Item.itemType,
				sectionId = Item.sectionId,
				originalIndex = Item.sectionItemIndex
			}
		end
		local FilterOutputResult, FilterOutputResult2 = filterOutput(T)
		
		return PromiseModule.resolve({
			categories = FilterOutputResult,
			sections = FilterOutputResult2,
			failedItems = Buffer,
			metadata = if FFlagEnableExperienceShopGlobalIconModule then p2.metadata else nil,
			notificationFreeTrialTopBarChip = readFreeTrialTopBarChipFromNotificationSettings(p2),
			gamePassTrialAvailabilities = ParseGamePassTrialAvailabilitiesModuleResult
		})
	else
		local CountList1 = #List1
		
		if FFlagEnableInExperienceShop then
			AppendBonusItemRequestsFunction(List1, T)
		end
		return Callback(List1):andThen(function(Result)
			-- upvalues: MakeRequestKeyFunction (upval), CountList1 (copy), List1 (copy), List2 (copy), T (copy), ToShopItemFunction (upval), LogCounterModule (upval), ProductInfoFailedItemsCounterModule (upval), FFlagEnableInExperienceShop (upval), MergeBonusItemDetailsIntoSectionsFunction (upval), filterOutput (copy), FFlagEnableExperienceShopGlobalIconModule (upval), p2 (copy), readFreeTrialTopBarChipFromNotificationSettings (upval), ParseGamePassTrialAvailabilitiesModuleResult (ref)
			local T1 = {}
			
			for _, Value in ipairs(Result) do
				T1[MakeRequestKeyFunction(Value.request.id, Value.request.infoType)] = Value
			end
			local FailedItems = {}
			
			for i = 1, CountList1 do
				local Item = List1[i]
				local Item1 = List2[i]
				local Entry = T1[MakeRequestKeyFunction(Item.id, Item.infoType)]
				
				if Entry == nil or not Entry.ok then
					table.insert(FailedItems, {
						id = Item.id,
						infoType = Item.infoType,
						itemType = Item1.itemType,
						sectionId = Item1.sectionId,
						originalIndex = Item1.sectionItemIndex
					})
				else
					local Entry1 = T[Item1.categoryIndex]
					local ShopItem = ToShopItemFunction(Entry.value, Item1.itemType, Item.id)
					ShopItem.originalIndex = Item1.sectionItemIndex
					table.insert(Entry1.items, ShopItem)
				end
			end
			if #FailedItems > 0 then
				LogCounterModule(ProductInfoFailedItemsCounterModule, #FailedItems)
			end
			local FilterOutputResult, FilterOutputResult2 = filterOutput(if FFlagEnableInExperienceShop then MergeBonusItemDetailsIntoSectionsFunction(T, Result) else T)
			
			return {
				categories = FilterOutputResult,
				sections = FilterOutputResult2,
				failedItems = FailedItems,
				metadata = if FFlagEnableExperienceShopGlobalIconModule then p2.metadata else nil,
				notificationFreeTrialTopBarChip = readFreeTrialTopBarChipFromNotificationSettings(p2),
				gamePassTrialAvailabilities = ParseGamePassTrialAvailabilitiesModuleResult
			}
		end)
	end
end