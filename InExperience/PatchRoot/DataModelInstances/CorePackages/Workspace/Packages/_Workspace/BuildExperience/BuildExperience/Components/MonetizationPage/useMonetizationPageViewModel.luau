-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 69.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(BuildExperience.Components.Chat.ChatComposer)
local _ = require(BuildExperience.Components.Chat.ChatActions)
local _ = require(BuildExperience.Chat.chatTypes)
local LimitComposerTextModule = require(BuildExperience.Chat.limitComposerText)
local UseOnScreenKeyboardHeightModule = require(BuildExperience.utils.useOnScreenKeyboardHeight)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local GetBuildPromptDraftStoreModule = require(BuildExperience.Stores.GetBuildPromptDraftStore)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FormatErrorModule = require(BuildExperience.utils.formatError)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationMultiKindModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceDeveloperProductContextModule = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildExperienceSingleLineComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local UseDictationTelemetryGranularityModule = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local FFlagBuildChatLimitAndroidComposerTextModule = require(BuildExperience.Flags.FFlagBuildChatLimitAndroidComposerText)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceMonetizationProductEditingModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationProductEditing)
local FFlagBuildExperienceMonetizationManageKindsModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationManageKinds)
local FFlagBuildExperienceMonetizationKindRegionalPricingModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)
local FFlagBuildExperienceDeveloperProductContextModule1 = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationPageFixes) and FFlagBuildExperienceDeveloperProductContextModule
local FFlagBuildExperienceRemoveDevProductPriceCap = require(Parent.SharedFlags).FFlagBuildExperienceRemoveDevProductPriceCap
local _ = require(script.Parent.MonetizationPageView)
local GetProductKindCapabilitiesModule = require(script.Parent.getProductKindCapabilities)
local T = {}
local Creator = if FFlagBuildExperienceDeveloperProductContextModule then UrlBuilder.fromString("apis:developer-products/v2/universes/{universeId}/developer-products/{productId}/creator") else nil
local Creator1 = if FFlagBuildExperienceDeveloperProductContextModule1 then UrlBuilder.fromString("apis:game-passes/v1/universes/{universeId}/game-passes/{productId}/creator") else nil
local ProductId = if FFlagBuildExperienceDeveloperProductContextModule1 then UrlBuilder.fromString("apis:experience-subscriptions/v1/experiences/{universeId}/experience-subscriptions/{productId}") else nil
local FFlagBuildExperienceDevProductModerationReadbackModule = require(BuildExperience.Flags.FFlagBuildExperienceDevProductModerationReadback)
local WasDeveloperProductTextModeratedModule = require(BuildExperience.utils.wasDeveloperProductTextModerated)

local function logProductMutationFailure(p1, p2, p3)
	-- upvalues: FFlagBuildExperienceMonetizationNativeUIModule (copy), FormatErrorModule (copy)
	if FFlagBuildExperienceMonetizationNativeUIModule then
		warn(`[{p2.productKind or "DeveloperProduct"}] action={p1} productId={p2.id} failed={string.sub(string.gsub(FormatErrorModule(p3), "[\r\n]+", " "), 1, 200)}`)
	end
end

local function formatLogError(p1): string --[[ Line: 152 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FormatErrorModule (copy)
	return (string.sub(string.gsub(FormatErrorModule(p1), "[\r\n]+", " "), 1, 200))
end

local function sendMonetizationEvent(p1, UseMemoResult, p2) --[[ Line: 157 | Recovered 16 calls inlined by the compiler ]]
	-- upvalues: SendBuildExperienceEventModule (copy)
	if p2 == nil then
		SendBuildExperienceEventModule(p1, UseMemoResult)
	else
		SendBuildExperienceEventModule(p1, UseMemoResult, p2)
	end
end

local function noop(_) end

local Data = {
	isProductSaleStatusPending = false,
	productSaleStatusError = false,
	isProductEditPending = false,
	productEditError = nil,
	editName = "",
	editDescription = "",
	editPrice = "",
	selectedProductIdRef = { current = nil },
	setIsProductSaleStatusPending = noop,
	setProductSaleStatusError = noop,
	setIsProductEditPending = noop,
	setProductEditError = noop,
	setEditName = noop,
	setEditDescription = noop,
	setEditPrice = noop
}
local Data1 = {
	loadStatus = "NotReady",
	canMonetize = false,
	canChangeManagedPricing = false,
	managedPricingState = "Unavailable",
	managedPricingSupportingText = nil,
	shopButtonEnabled = false,
	isManagedPricingPending = false,
	isShopButtonPending = false,
	managedPricingError = nil,
	shopButtonError = nil,
	showAcknowledgement = false,
	onManagedPricingChanged = noop,
	onShopButtonChanged = noop,
	onConfirmManagedPricing = function() end,
	onCancelManagedPricing = function() end,
	onRetry = function() end,
	labels = {
		options = LocalizationStringsModule.MONETIZATION_OPTIONS,
		pricingOptions = LocalizationStringsModule.MONETIZATION_PRICING_OPTIONS,
		pricingOptionsDescription = LocalizationStringsModule.MONETIZATION_PRICING_OPTIONS_DESCRIPTION,
		managedPricing = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING,
		managedPricingDescription = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_DESCRIPTION,
		shopUI = LocalizationStringsModule.MONETIZATION_SHOP_UI,
		shopButton = LocalizationStringsModule.MONETIZATION_SHOP_BUTTON,
		shopButtonDescription = LocalizationStringsModule.MONETIZATION_SHOP_BUTTON_DESCRIPTION,
		optionsLoadError = LocalizationStringsModule.MONETIZATION_OPTIONS_LOAD_ERROR,
		permissionDenied = LocalizationStringsModule.MONETIZATION_PERMISSION_DENIED,
		mixed = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_MIXED,
		unavailable = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_UNAVAILABLE,
		noEligibleProducts = LocalizationStringsModule.MONETIZATION_NO_ELIGIBLE_PRODUCTS,
		optionsUpdateError = LocalizationStringsModule.MONETIZATION_OPTIONS_UPDATE_ERROR,
		partialUpdateError = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_PARTIAL_ERROR,
		acknowledgementTitle = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_ACK_TITLE,
		acknowledgementDescription = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_ACK_DESCRIPTION,
		agree = LocalizationStringsModule.MONETIZATION_AGREE
	}
}

local function trim(Text: string): string --[[ Line: 266 | Recovered 3 calls inlined by the compiler ]]
	return string.match(Text, "^%s*(.-)%s*$") or ""
end

local function textLength(Text): number --[[ Line: 270 | Recovered 2 calls inlined by the compiler ]]
	return utf8.len(Text) or #Text
end

local function productIdentity(SelectedProduct) --[[ Line: 274 | Recovered 16 calls inlined by the compiler ]]
	return SelectedProduct.identity or SelectedProduct.id
end

local function canManageProduct(SelectedProduct): boolean --[[ Line: 278 | Recovered 6 calls inlined by the compiler ]]
	return SelectedProduct ~= nil and (if SelectedProduct.productKind == nil then SelectedProduct.canManage ~= false else SelectedProduct.productKind == "DeveloperProduct" and SelectedProduct.canManage ~= false)
end

local function canDescribeKindProduct(SelectedProduct): boolean --[[ Line: 285 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceDeveloperProductContextModule1 (copy)
	return FFlagBuildExperienceDeveloperProductContextModule1 and (SelectedProduct ~= nil and (SelectedProduct.productKind == "GamePass" or SelectedProduct.productKind == "Subscription"))
end

local function hasProductComposer(p1): boolean
	-- upvalues: FFlagBuildExperienceDeveloperProductContextModule1 (copy), canManageProduct (copy), canDescribeKindProduct (copy)
	return canManageProduct(p1) or canDescribeKindProduct(p1)
end

local function productResourceUrl(UniverseId, SelectedProduct)
	-- upvalues: FFlagBuildExperienceDeveloperProductContextModule1 (copy), Creator1 (copy), ProductId (copy), Creator (copy), canDescribeKindProduct (copy)
	local Data = { universeId = UniverseId, productId = SelectedProduct.id }
	
	if canDescribeKindProduct(SelectedProduct) then
		return if SelectedProduct.productKind == "GamePass" then Creator1(Data) else ProductId(Data)
	else
		return Creator(Data)
	end
end

local function getKindSaleCapabilities(p1)
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy)
	if FFlagBuildExperienceMonetizationManageKindsModule then
		return GetProductKindCapabilitiesModule(if p1 == nil then nil else p1.productKind)
	else
		return nil
	end
end

local function getKindRegionalPricingCapabilities(SelectedProduct) --[[ Line: 310 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy)
	local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if SelectedProduct == nil then nil else SelectedProduct.productKind) else nil
	
	return if FFlagBuildExperienceMonetizationKindRegionalPricingModule and ProductKindCapabilitiesModule ~= nil and ProductKindCapabilitiesModule.regionalPricing then ProductKindCapabilitiesModule else nil
end

local function canEditKindProduct(SelectedProduct): boolean --[[ Line: 319 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy)
	return FFlagBuildExperienceMonetizationProductEditingModule and (if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if SelectedProduct == nil then nil else SelectedProduct.productKind) else nil) ~= nil
end

local function canEditProduct(p1): boolean
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), canManageProduct (copy), canEditKindProduct (copy)
	return canManageProduct(p1) or canEditKindProduct(p1)
end

local function canOpenProductEdit(p1, p2): boolean
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), canManageProduct (copy), canEditKindProduct (copy)
	return (canManageProduct(p2) or canEditKindProduct(p2)) and (p1.onUpdateProductKind ~= nil or not canEditKindProduct(p2))
end

local function canEditProductName(SelectedProduct) --[[ Line: 332 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy)
	local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if SelectedProduct == nil then nil else SelectedProduct.productKind) else nil
	
	return ProductKindCapabilitiesModule == nil or ProductKindCapabilitiesModule.editableName
end

local function getEditedProductName(p1, p2: string)
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), canEditProductName (copy), trim (copy)
	local CanEditProductName = canEditProductName(p1)
	
	return if CanEditProductName then trim(p2) else nil
end

local function canEditProductPrice(p1) --[[ Line: 341 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy)
	local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if p1 == nil then nil else p1.productKind) else nil
	
	return ProductKindCapabilitiesModule == nil or ProductKindCapabilitiesModule.editablePrice
end

local function getEditTelemetryParameters(SelectedProduct) --[[ Line: 346 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), canEditKindProduct (copy)
	local Data = { productId = SelectedProduct.id }
	
	if canEditKindProduct(SelectedProduct) and SelectedProduct.productKind ~= nil then
		Data.productKind = SelectedProduct.productKind
	end
	return Data
end

local function findProduct(List, p1)
	-- upvalues: productIdentity (copy)
	if p1 == nil then
		return nil
	end
	for _, Value in List do
		if productIdentity(Value) == p1 then
			return Value
		end
	end
	return nil
end

local Config = {
	managedPricing = { "isManagedPricingEnabled" },
	saleStatus = { "isForSale" },
	details = { "name", "description", "priceInRobux", "price" }
}

local function withOverride(p2, p3)
	-- upvalues: productIdentity (copy)
	return function(Tbl)
		-- upvalues: p2 (copy), p3 (copy), productIdentity (upval)
		local v1 = productIdentity(p2)
		local Copy = table.clone(Tbl[v1] or {})
		Copy[p3] = p2
		local Copy1 = table.clone(Tbl)
		Copy1[v1] = Copy
		
		return Copy1
	end
end

local function withoutOverride(p2, p3)
	return function(Tbl)
		-- upvalues: p2 (copy), p3 (copy)
		if (Tbl[p2] or {})[p3] == nil then
			return Tbl
		end
		local Copy = table.clone(Tbl[p2])
		Copy[p3] = nil
		local Copy1 = table.clone(Tbl)
		Copy1[p2] = Copy
		
		if next(Copy) == nil then
			Copy1[p2] = nil
		end
		return Copy1
	end
end

local function applyProductOverrides(Tbl, List)
	-- upvalues: Config (copy)
	if List == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		for _, Value1 in Config[i] do
			Copy[Value1] = Value[Value1]
		end
	end
	return Copy
end

local function clearReadBackOverrides(Products, List, Callback: (any) -> ())
	-- upvalues: productIdentity (copy)
	local v1 = nil
	for i, Value in List do
		if i == nil then
			v1 = nil
		else
			v1 = nil
			
			for _, Product in Products do
				if productIdentity(Product) == i then
					v1 = Product
					break
				end
			end
		end
		local Details = Value.details
		
		if v1 ~= nil and Details ~= nil and v1.name == Details.name and v1.description == Details.description and v1.priceInRobux == Details.priceInRobux then
			local Str = "details"
			Callback(function(Tbl)
				-- upvalues: i (copy), Str (copy)
				if (Tbl[i] or {})[Str] == nil then
					return Tbl
				end
				local Copy = table.clone(Tbl[i])
				Copy[Str] = nil
				local Copy1 = table.clone(Tbl)
				Copy1[i] = Copy
				
				if next(Copy) == nil then
					Copy1[i] = nil
				end
				return Copy1
			end)
		end
		local function clearReadBackToggle(p2, p3)
			-- upvalues: Value (copy), v1 (copy), Callback (copy), i (copy)
			local Entry = Value[p2]
			
			if v1 == nil or Entry == nil then return end
			if (v1[p3] == true) == (Entry[p3] == true) then
				Callback(function(Tbl)
					-- upvalues: i (copy), p2 (copy)
					if (Tbl[i] or {})[p2] == nil then
						return Tbl
					end
					local Copy = table.clone(Tbl[i])
					Copy[p2] = nil
					local Copy1 = table.clone(Tbl)
					Copy1[i] = Copy
					
					if next(Copy) == nil then
						Copy1[i] = nil
					end
					return Copy1
				end)
			end
		end
		
		local ManagedPricing = Value.managedPricing
		
		if v1 ~= nil and ManagedPricing ~= nil and (v1.isManagedPricingEnabled == true) == (ManagedPricing.isManagedPricingEnabled == true) then
			local Str1 = "managedPricing"
			Callback(function(Tbl)
				-- upvalues: i (copy), Str1 (copy)
				if (Tbl[i] or {})[Str1] == nil then
					return Tbl
				end
				local Copy = table.clone(Tbl[i])
				Copy[Str1] = nil
				local Copy1 = table.clone(Tbl)
				Copy1[i] = Copy
				
				if next(Copy) == nil then
					Copy1[i] = nil
				end
				return Copy1
			end)
		end
		local SaleStatus = Value.saleStatus
		
		if v1 ~= nil and SaleStatus ~= nil and (v1.isForSale == true) == (SaleStatus.isForSale == true) then
			local Str2 = "saleStatus"
			Callback(function(Tbl)
				-- upvalues: i (copy), Str2 (copy)
				if (Tbl[i] or {})[Str2] == nil then
					return Tbl
				end
				local Copy = table.clone(Tbl[i])
				Copy[Str2] = nil
				local Copy1 = table.clone(Tbl)
				Copy1[i] = Copy
				
				if next(Copy) == nil then
					Copy1[i] = nil
				end
				return Copy1
			end)
		end
	end
end

local function useManageProductState(Labels)
	-- upvalues: ReactModule (copy), productIdentity (copy)
	local UseRefResult = ReactModule.useRef(if Labels == nil then nil else productIdentity(Labels))
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(if Labels == nil then "" else Labels.name)
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(if Labels == nil then "" else Labels.description)
	local UseStateResult7, UseStateResult2_6 = ReactModule.useState(if Labels == nil or Labels.priceInRobux == nil then "" else tostring(Labels.priceInRobux))
	
	return {
		selectedProductIdRef = UseRefResult,
		isProductSaleStatusPending = UseStateResult,
		setIsProductSaleStatusPending = UseStateResult2,
		productSaleStatusError = UseStateResult1,
		setProductSaleStatusError = UseStateResult2_1,
		isProductEditPending = UseStateResult3,
		setIsProductEditPending = UseStateResult2_2,
		productEditError = UseStateResult4,
		setProductEditError = UseStateResult2_3,
		editName = UseStateResult5,
		setEditName = UseStateResult2_4,
		editDescription = UseStateResult6,
		setEditDescription = UseStateResult2_5,
		editPrice = UseStateResult7,
		setEditPrice = UseStateResult2_6
	}
end

local function getEligibleProducts(List)
	-- upvalues: canManageProduct (copy)
	local List1 = {}
	
	for _, Value in List do
		if canManageProduct(Value) and Value.isForSale == true and Value.isArchived ~= true and Value.isImmutable ~= true and Value.isInActivePriceOptimizationExperiment ~= true and Value.priceInRobux ~= nil and Value.priceInRobux > 0 then
			table.insert(List1, Value)
		end
	end
	return List1
end

local function isProductMutationDisabled(SelectedProduct): boolean --[[ Line: 500 | Recovered 4 calls inlined by the compiler ]]
	return SelectedProduct ~= nil and (SelectedProduct.isArchived == true or (SelectedProduct.isImmutable == true or SelectedProduct.isInActivePriceOptimizationExperiment == true))
end

local function validateProductEdit(SelectedProduct, Name, EditDescription, EditPrice, p2)
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), FFlagBuildExperienceRemoveDevProductPriceCap (copy), textLength (copy)
	if Name ~= nil then
		if Name == "" then
			return p2.nameRequiredError
		elseif textLength(Name) > 50 then
			return p2.nameLengthError
		end
	end
	if textLength(EditDescription) > 1000 then
		return p2.descriptionLengthError
	end
	local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if SelectedProduct == nil then nil else SelectedProduct.productKind) else nil
	
	if ProductKindCapabilitiesModule ~= nil and not ProductKindCapabilitiesModule.editablePrice then
		return nil, nil
	end
	local Number: number? = tonumber(EditPrice)
	local IsIsForSale = SelectedProduct.isForSale == true
	
	if EditPrice == "" and IsIsForSale or EditPrice ~= "" and Number == nil or Number ~= nil and Number % 1 ~= 0 or Number ~= nil and Number < 1 or not FFlagBuildExperienceRemoveDevProductPriceCap and Number ~= nil and Number > 1000000000 then
		return p2.priceError
	else
		return nil, Number
	end
end

local function resolveProductEditSubmit(p2, SelectedProduct)
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), PromiseModule (copy), canEditKindProduct (copy)
	if canEditKindProduct(SelectedProduct) then
		local OnUpdateProductKindFunction = p2.onUpdateProductKind
		
		return if OnUpdateProductKindFunction == nil then nil else function(p3)
			-- upvalues: OnUpdateProductKindFunction (copy), SelectedProduct (copy)
			return OnUpdateProductKindFunction(SelectedProduct.productKind, SelectedProduct.id, p3)
		end
	else
		local OnUpdateProductFunction = p2.onUpdateProduct
		local Number: number? = tonumber(SelectedProduct.id)
		
		return if OnUpdateProductFunction == nil or Number == nil then nil else function(Labels)
			-- upvalues: PromiseModule (upval), OnUpdateProductFunction (copy), Number (copy)
			local Name = Labels.name
			
			if Name == nil then
				return PromiseModule.reject("A name is required to update a developer product.")
			else
				return OnUpdateProductFunction(Number, {
					name = Name,
					description = Labels.description,
					priceInRobux = Labels.priceInRobux
				})
			end
		end
	end
end

local function applyProductEditResult(Tbl, Labels, Name, Description, PriceInRobux)
	-- upvalues: FFlagBuildExperienceDevProductModerationReadbackModule (copy), WasDeveloperProductTextModeratedModule (copy)
	local Copy = table.clone(Tbl)
	
	if Name == nil then
		Copy.name = Labels.name or Tbl.name
	else
		Copy.name = if FFlagBuildExperienceDevProductModerationReadbackModule then Labels.name or "" else Labels.name or Name
	end
	Copy.description = if FFlagBuildExperienceDevProductModerationReadbackModule then Labels.description or "" elseif Labels.description == nil then Description else Labels.description
	local DefaultPriceInRobux = (if Labels.priceInformation == nil then nil else Labels.priceInformation.defaultPriceInRobux) or (PriceInRobux or Tbl.priceInRobux)
	Copy.priceInRobux = DefaultPriceInRobux
	Copy.price = if DefaultPriceInRobux == nil then Tbl.price else tostring(DefaultPriceInRobux)
	
	return Copy, if FFlagBuildExperienceDevProductModerationReadbackModule then WasDeveloperProductTextModeratedModule(Name, Labels.name) or WasDeveloperProductTextModeratedModule(Description, Labels.description) elseif Name == nil or Labels.name == nil then Labels.description ~= nil and Labels.description ~= Description else Labels.name ~= Name or Labels.description ~= nil and Labels.description ~= Description
end

local function getKindEditState(SelectedProduct, p2, p3)
	-- upvalues: FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), canEditProductName (copy), canEditProductPrice (copy)
	if SelectedProduct == nil or (not FFlagBuildExperienceMonetizationProductEditingModule or (if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if SelectedProduct == nil then nil else SelectedProduct.productKind) else nil) == nil or not p2 or p3.onUpdateProductKind == nil) then
		return {}
	else
		local CanEditProductName = canEditProductName(SelectedProduct)
		
		return {
			canEdit = true,
			canEditName = CanEditProductName,
			canEditPrice = canEditProductPrice(SelectedProduct)
		}
	end
end

local function getManagedPricingState(ManagedPricingStatus, List): string --[[ Line: 642 | Recovered 1 call inlined by the compiler ]]
	if ManagedPricingStatus == nil or ManagedPricingStatus == "Disabled" then
		return "Unavailable"
	end
	local Count = 0
	
	for _, Value in List do
		if Value.isManagedPricingEnabled == true then
			Count += 1
		end
	end
	return if Count == 0 then "AllOff" elseif Count == #List then "AllOn" else "Mixed"
end

local function getShopButtonEnabled(Entry): boolean
	local Entry1 = if Entry == nil then nil else Entry[1]
	
	for _, Value in if Entry1 == nil or Entry1.entryPoints == nil then {} else Entry1.entryPoints do
		if Value.name == "InExperienceGlobalIconEnabled" then
			return Value.isEnabled == true
		end
	end
	return false
end

local function combineLoadStatus(List): string
	for _, Value in List do
		if Value == "Failed" then
			return "Failed"
		end
	end
	for _, Value1 in List do
		if Value1 ~= "Ready" then
			return "NotReady"
		end
	end
	return "Ready"
end

local function getDisplayedManagedPricingState(p2, p3) --[[ Line: 692 | Recovered 1 call inlined by the compiler ]]
	return if p2 == nil then p3 elseif p2 then "AllOn" else "AllOff"
end

local function useOptionsState(p2, Products, UseMemoResult, UseRefResult, Current)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), getEligibleProducts (copy), getShopButtonEnabled (copy), ReactModule (copy), SendBuildExperienceEventModule (copy), FormatErrorModule (copy), getManagedPricingState (copy), getDisplayedManagedPricingState (copy), sendMonetizationEvent (copy), formatLogError (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		options = LocalizationStringsModule.MONETIZATION_OPTIONS,
		pricingOptions = LocalizationStringsModule.MONETIZATION_PRICING_OPTIONS,
		pricingOptionsDescription = LocalizationStringsModule.MONETIZATION_PRICING_OPTIONS_DESCRIPTION,
		managedPricing = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING,
		managedPricingDescription = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_DESCRIPTION,
		shopUI = LocalizationStringsModule.MONETIZATION_SHOP_UI,
		shopButton = LocalizationStringsModule.MONETIZATION_SHOP_BUTTON,
		shopButtonDescription = LocalizationStringsModule.MONETIZATION_SHOP_BUTTON_DESCRIPTION,
		optionsLoadError = LocalizationStringsModule.MONETIZATION_OPTIONS_LOAD_ERROR,
		permissionDenied = LocalizationStringsModule.MONETIZATION_PERMISSION_DENIED,
		mixed = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_MIXED,
		unavailable = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_UNAVAILABLE,
		noEligibleProducts = LocalizationStringsModule.MONETIZATION_NO_ELIGIBLE_PRODUCTS,
		optionsUpdateError = LocalizationStringsModule.MONETIZATION_OPTIONS_UPDATE_ERROR,
		partialUpdateError = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_PARTIAL_ERROR,
		acknowledgementTitle = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_ACK_TITLE,
		acknowledgementDescription = LocalizationStringsModule.MONETIZATION_MANAGED_PRICING_ACK_DESCRIPTION,
		agree = LocalizationStringsModule.MONETIZATION_AGREE
	})
	local EligibleProducts = getEligibleProducts(Products)
	local ManagedPricingStatus = p2.managedPricingStatus
	local ManagedPricingState: string = getManagedPricingState(ManagedPricingStatus, EligibleProducts)
	local ShopButtonEnabled = getShopButtonEnabled(p2.shops)
	local List = {
		p2.managedPricingLoadStatus or "NotReady",
		p2.shopsLoadStatus or "NotReady",
		p2.permissionLoadStatus or "NotReady"
	}
	local UseStateResult5 = nil
	local UseStateResult = nil
	local LoadStatus = nil
	local UseStateResult3 = nil
	local IsPermissionCanMonetize = nil
	local UseStateResult2 = nil
	local UseStateResult1 = nil
	local UseStateResult2_1 = nil
	local UseStateResult2_2 = nil
	local UseStateResult4 = nil
	local UseStateResult2_3 = nil
	local UseStateResult2_4 = nil
	local UseStateResult6 = nil
	local UseStateResult2_5 = nil
	local UseStateResult7 = nil
	local UseStateResult2_6 = nil
	local UseRefResult1 = nil
	local UseRefResult2 = nil
	local UseResult = nil
	local DisplayedManagedPricingState = nil
	
	for _, Value in List do
		if Value == "Failed" then
			LoadStatus = "Failed"
			IsPermissionCanMonetize = LoadStatus == "Ready" and p2.permissionCanMonetize == true
			UseStateResult, UseStateResult2 = ReactModule.useState(false)
			UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
			UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
			UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
			UseStateResult5, UseStateResult2_4 = ReactModule.useState(nil)
			UseStateResult6, UseStateResult2_5 = ReactModule.useState(nil)
			UseStateResult7, UseStateResult2_6 = ReactModule.useState(false)
			UseRefResult1 = ReactModule.useRef(nil)
			UseRefResult2 = ReactModule.useRef(nil)
			ReactModule.useLayoutEffect(function()
				-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult2_5 (copy), UseStateResult2_6 (copy)
				UseRefResult1.current = nil
				UseRefResult2.current = nil
				UseStateResult2(false)
				UseStateResult2_1(false)
				UseStateResult2_2(nil)
				UseStateResult2_3(nil)
				UseStateResult2_4(nil)
				UseStateResult2_5(nil)
				UseStateResult2_6(false)
			end, { p2.universeId or 0 })
			ReactModule.useEffect(function()
				-- upvalues: UseStateResult3 (copy), ManagedPricingState (copy), UseStateResult2_2 (copy)
				if UseStateResult3 ~= nil and (UseStateResult3 and ManagedPricingState == "AllOn" or not UseStateResult3 and ManagedPricingState == "AllOff") then
					UseStateResult2_2(nil)
				end
			end, { ManagedPricingState, UseStateResult3 })
			ReactModule.useEffect(function()
				-- upvalues: UseStateResult4 (copy), ShopButtonEnabled (copy), UseStateResult2_3 (copy)
				if UseStateResult4 ~= nil and UseStateResult4 == ShopButtonEnabled then
					UseStateResult2_3(nil)
				end
			end, { UseStateResult4, ShopButtonEnabled })
			UseResult = ReactModule.useCallback(function(p3, p4)
				-- upvalues: p2 (copy), UseRefResult (copy), Current (copy), UseRefResult1 (copy), UseStateResult (copy), IsPermissionCanMonetize (copy), EligibleProducts (copy), UseStateResult2_6 (copy), UseStateResult2_4 (copy), UseStateResult2_2 (copy), UseStateResult2 (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), UseLocalizationResult (copy), FormatErrorModule (upval), sendMonetizationEvent (upval), formatLogError (upval)
				local OnUpdateManagedPricingFunction = p2.onUpdateManagedPricing
				
				if UseRefResult.current ~= Current or UseRefResult1.current ~= nil or UseStateResult or not IsPermissionCanMonetize or OnUpdateManagedPricingFunction == nil or p2.managedPricingStatus == nil or p2.managedPricingStatus == "Disabled" or #EligibleProducts == 0 then return end
				local Numbers = {}
				
				for _, EligibleProduct in EligibleProducts do
					local Number: number? = tonumber(EligibleProduct.id)
					
					if Number ~= nil then
						table.insert(Numbers, Number)
					end
				end
				if #Numbers == 0 then
					UseStateResult2_6(false)
				else
					local Current1 = {}
					UseRefResult1.current = Current1
					UseStateResult2_4(nil)
					UseStateResult2_2(p3)
					UseStateResult2(true);
					(if p4 and p2.onAcceptManagedPricing ~= nil then p2.onAcceptManagedPricing():andThen(function()
						-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), OnUpdateManagedPricingFunction (copy), Numbers (copy), p3 (copy)
						if UseRefResult.current == Current and UseRefResult1.current == Current1 then
							return OnUpdateManagedPricingFunction(Numbers, p3)
						else
							return nil
						end
					end) else OnUpdateManagedPricingFunction(Numbers, p3)):andThen(function(Result)
						-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseStateResult2_6 (upval), UseMemoResult (upval), SendBuildExperienceEventModule (upval), UseStateResult2_2 (upval), UseStateResult2_4 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval)
						if UseRefResult.current ~= Current or UseRefResult1.current ~= Current1 then return end
						UseStateResult2_6(false)
						
						if type(Result) == "table" and type(Result.errors) == "table" and #Result.errors > 0 then
							warn(`[MonetizationOptions] Managed Pricing update partially failed (universeId={tostring(UseMemoResult.universeId)})`)
							local Config1 = { action = "managed_pricing", failureType = "partial" }
							sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config1)
							UseStateResult2_2(nil)
							UseStateResult2_4(UseLocalizationResult.partialUpdateError)
						else
							local Config = { action = "managed_pricing" }
							
							if Config == nil then
								SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult)
							else
								SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult, Config)
							end
						end
					end):catch(function(Err)
						-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseMemoResult (upval), FormatErrorModule (upval), SendBuildExperienceEventModule (upval), UseStateResult2_6 (upval), UseStateResult2_2 (upval), UseStateResult2_4 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval), formatLogError (upval)
						if UseRefResult.current ~= Current or UseRefResult1.current ~= Current1 then return end
						warn(`[MonetizationOptions] Managed Pricing update failed (universeId={tostring(UseMemoResult.universeId)}): {formatLogError(Err)}`)
						local Config = { action = "managed_pricing", failureType = "request" }
						sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config)
						UseStateResult2_6(false)
						UseStateResult2_2(nil)
						UseStateResult2_4(UseLocalizationResult.optionsUpdateError)
					end):finally(function()
						-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseStateResult2 (upval)
						if UseRefResult.current == Current and UseRefResult1.current == Current1 then
							UseRefResult1.current = nil
							UseStateResult2(false)
						end
					end)
				end
			end, {
				IsPermissionCanMonetize, EligibleProducts, UseStateResult,
				UseLocalizationResult.optionsUpdateError,
				UseLocalizationResult.partialUpdateError, p2.managedPricingStatus,
				p2.onAcceptManagedPricing, p2.onUpdateManagedPricing, UseMemoResult, Current
			})
			DisplayedManagedPricingState = getDisplayedManagedPricingState(UseStateResult3, ManagedPricingState)
			
			return {
				loadStatus = LoadStatus,
				canMonetize = IsPermissionCanMonetize,
				canChangeManagedPricing = IsPermissionCanMonetize and (p2.onUpdateManagedPricing ~= nil and (#EligibleProducts > 0 and DisplayedManagedPricingState ~= "Unavailable")),
				managedPricingState = DisplayedManagedPricingState,
				managedPricingSupportingText = if #EligibleProducts == 0 and DisplayedManagedPricingState ~= "Unavailable" then UseLocalizationResult.noEligibleProducts else nil,
				shopButtonEnabled = if UseStateResult4 == nil then ShopButtonEnabled else UseStateResult4,
				isManagedPricingPending = UseStateResult,
				isShopButtonPending = UseStateResult1,
				managedPricingError = UseStateResult5,
				shopButtonError = UseStateResult6,
				showAcknowledgement = UseStateResult7,
				onManagedPricingChanged = ReactModule.useCallback(function(p5)
					-- upvalues: UseRefResult (copy), Current (copy), IsPermissionCanMonetize (copy), p2 (copy), EligibleProducts (copy), UseStateResult2_6 (copy), UseResult (copy)
					if UseRefResult.current ~= Current or not IsPermissionCanMonetize or p2.onUpdateManagedPricing == nil or p2.managedPricingStatus == nil or p2.managedPricingStatus == "Disabled" or #EligibleProducts == 0 then return end
					if p2.managedPricingStatus == "Pending" and p5 then
						UseStateResult2_6(true)
					else
						UseResult(p5, false)
					end
				end, {
					IsPermissionCanMonetize,
					EligibleProducts,
					p2.managedPricingStatus,
					p2.onUpdateManagedPricing,
					UseResult
				}),
				onShopButtonChanged = ReactModule.useCallback(function(p5)
					-- upvalues: p2 (copy), UseRefResult (copy), Current (copy), UseRefResult2 (copy), UseStateResult1 (copy), IsPermissionCanMonetize (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), UseStateResult2_1 (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), FormatErrorModule (upval), UseLocalizationResult (copy), sendMonetizationEvent (upval), formatLogError (upval)
					local OnSetShopButtonFunction = p2.onSetShopButton
					
					if UseRefResult.current == Current and UseRefResult2.current == nil and not UseStateResult1 and IsPermissionCanMonetize and OnSetShopButtonFunction ~= nil then
						local Current1 = {}
						UseRefResult2.current = Current1
						UseStateResult2_5(nil)
						UseStateResult2_3(p5)
						UseStateResult2_1(true)
						OnSetShopButtonFunction(p5):andThen(function()
							-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseMemoResult (upval), SendBuildExperienceEventModule (upval)
							if UseRefResult.current ~= Current or UseRefResult2.current ~= Current1 then return end
							local Config = { action = "shop_button" }
							
							if Config == nil then
								SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult)
							else
								SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult, Config)
							end
						end):catch(function(Err)
							-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseMemoResult (upval), FormatErrorModule (upval), SendBuildExperienceEventModule (upval), UseStateResult2_3 (upval), UseStateResult2_5 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval), formatLogError (upval)
							if UseRefResult.current ~= Current or UseRefResult2.current ~= Current1 then return end
							warn(`[MonetizationOptions] Shop button update failed (universeId={tostring(UseMemoResult.universeId)}): {formatLogError(Err)}`)
							local Config = { action = "shop_button", failureType = "request" }
							sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config)
							UseStateResult2_3(nil)
							UseStateResult2_5(UseLocalizationResult.optionsUpdateError)
						end):finally(function()
							-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseStateResult2_1 (upval)
							if UseRefResult.current == Current and UseRefResult2.current == Current1 then
								UseRefResult2.current = nil
								UseStateResult2_1(false)
							end
						end)
					end
				end, {
					IsPermissionCanMonetize, UseStateResult1,
					UseLocalizationResult.optionsUpdateError, p2.onSetShopButton, UseMemoResult,
					Current
				}),
				onConfirmManagedPricing = function()
					-- upvalues: UseResult (copy)
					UseResult(true, true)
				end,
				onCancelManagedPricing = function()
					-- upvalues: UseStateResult (copy), UseStateResult2_6 (copy)
					if not UseStateResult then
						UseStateResult2_6(false)
					end
				end,
				onRetry = p2.onRetryOptions or function() end,
				labels = UseLocalizationResult
			}
		end
	end
	LoadStatus = "Ready"
	
	for _, Value1 in List do
		if Value1 ~= "Ready" then
			LoadStatus = "NotReady"
			break
		end
	end
	IsPermissionCanMonetize = LoadStatus == "Ready" and p2.permissionCanMonetize == true
	UseStateResult, UseStateResult2 = ReactModule.useState(false)
	UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
	UseStateResult5, UseStateResult2_4 = ReactModule.useState(nil)
	UseStateResult6, UseStateResult2_5 = ReactModule.useState(nil)
	UseStateResult7, UseStateResult2_6 = ReactModule.useState(false)
	UseRefResult1 = ReactModule.useRef(nil)
	UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_3 (copy), UseStateResult2_4 (copy), UseStateResult2_5 (copy), UseStateResult2_6 (copy)
		UseRefResult1.current = nil
		UseRefResult2.current = nil
		UseStateResult2(false)
		UseStateResult2_1(false)
		UseStateResult2_2(nil)
		UseStateResult2_3(nil)
		UseStateResult2_4(nil)
		UseStateResult2_5(nil)
		UseStateResult2_6(false)
	end, { p2.universeId or 0 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult3 (copy), ManagedPricingState (copy), UseStateResult2_2 (copy)
		if UseStateResult3 ~= nil and (UseStateResult3 and ManagedPricingState == "AllOn" or not UseStateResult3 and ManagedPricingState == "AllOff") then
			UseStateResult2_2(nil)
		end
	end, { ManagedPricingState, UseStateResult3 })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult4 (copy), ShopButtonEnabled (copy), UseStateResult2_3 (copy)
		if UseStateResult4 ~= nil and UseStateResult4 == ShopButtonEnabled then
			UseStateResult2_3(nil)
		end
	end, { UseStateResult4, ShopButtonEnabled })
	UseResult = ReactModule.useCallback(function(p3, p4)
		-- upvalues: p2 (copy), UseRefResult (copy), Current (copy), UseRefResult1 (copy), UseStateResult (copy), IsPermissionCanMonetize (copy), EligibleProducts (copy), UseStateResult2_6 (copy), UseStateResult2_4 (copy), UseStateResult2_2 (copy), UseStateResult2 (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), UseLocalizationResult (copy), FormatErrorModule (upval), sendMonetizationEvent (upval), formatLogError (upval)
		local OnUpdateManagedPricingFunction = p2.onUpdateManagedPricing
		
		if UseRefResult.current ~= Current or UseRefResult1.current ~= nil or UseStateResult or not IsPermissionCanMonetize or OnUpdateManagedPricingFunction == nil or p2.managedPricingStatus == nil or p2.managedPricingStatus == "Disabled" or #EligibleProducts == 0 then return end
		local Numbers = {}
		
		for _, EligibleProduct in EligibleProducts do
			local Number: number? = tonumber(EligibleProduct.id)
			
			if Number ~= nil then
				table.insert(Numbers, Number)
			end
		end
		if #Numbers == 0 then
			UseStateResult2_6(false)
		else
			local Current1 = {}
			UseRefResult1.current = Current1
			UseStateResult2_4(nil)
			UseStateResult2_2(p3)
			UseStateResult2(true);
			(if p4 and p2.onAcceptManagedPricing ~= nil then p2.onAcceptManagedPricing():andThen(function()
				-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), OnUpdateManagedPricingFunction (copy), Numbers (copy), p3 (copy)
				if UseRefResult.current == Current and UseRefResult1.current == Current1 then
					return OnUpdateManagedPricingFunction(Numbers, p3)
				else
					return nil
				end
			end) else OnUpdateManagedPricingFunction(Numbers, p3)):andThen(function(Result)
				-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseStateResult2_6 (upval), UseMemoResult (upval), SendBuildExperienceEventModule (upval), UseStateResult2_2 (upval), UseStateResult2_4 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval)
				if UseRefResult.current ~= Current or UseRefResult1.current ~= Current1 then return end
				UseStateResult2_6(false)
				
				if type(Result) == "table" and type(Result.errors) == "table" and #Result.errors > 0 then
					warn(`[MonetizationOptions] Managed Pricing update partially failed (universeId={tostring(UseMemoResult.universeId)})`)
					local Config1 = { action = "managed_pricing", failureType = "partial" }
					sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config1)
					UseStateResult2_2(nil)
					UseStateResult2_4(UseLocalizationResult.partialUpdateError)
				else
					local Config = { action = "managed_pricing" }
					
					if Config == nil then
						SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult)
					else
						SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult, Config)
					end
				end
			end):catch(function(Err)
				-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseMemoResult (upval), FormatErrorModule (upval), SendBuildExperienceEventModule (upval), UseStateResult2_6 (upval), UseStateResult2_2 (upval), UseStateResult2_4 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval), formatLogError (upval)
				if UseRefResult.current ~= Current or UseRefResult1.current ~= Current1 then return end
				warn(`[MonetizationOptions] Managed Pricing update failed (universeId={tostring(UseMemoResult.universeId)}): {formatLogError(Err)}`)
				local Config = { action = "managed_pricing", failureType = "request" }
				sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config)
				UseStateResult2_6(false)
				UseStateResult2_2(nil)
				UseStateResult2_4(UseLocalizationResult.optionsUpdateError)
			end):finally(function()
				-- upvalues: UseRefResult (upval), Current (upval), UseRefResult1 (upval), Current1 (copy), UseStateResult2 (upval)
				if UseRefResult.current == Current and UseRefResult1.current == Current1 then
					UseRefResult1.current = nil
					UseStateResult2(false)
				end
			end)
		end
	end, {
		IsPermissionCanMonetize, EligibleProducts, UseStateResult,
		UseLocalizationResult.optionsUpdateError,
		UseLocalizationResult.partialUpdateError, p2.managedPricingStatus,
		p2.onAcceptManagedPricing, p2.onUpdateManagedPricing, UseMemoResult, Current
	})
	DisplayedManagedPricingState = getDisplayedManagedPricingState(UseStateResult3, ManagedPricingState)
	
	return {
		loadStatus = LoadStatus,
		canMonetize = IsPermissionCanMonetize,
		canChangeManagedPricing = IsPermissionCanMonetize and (p2.onUpdateManagedPricing ~= nil and (#EligibleProducts > 0 and DisplayedManagedPricingState ~= "Unavailable")),
		managedPricingState = DisplayedManagedPricingState,
		managedPricingSupportingText = if #EligibleProducts == 0 and DisplayedManagedPricingState ~= "Unavailable" then UseLocalizationResult.noEligibleProducts else nil,
		shopButtonEnabled = if UseStateResult4 == nil then ShopButtonEnabled else UseStateResult4,
		isManagedPricingPending = UseStateResult,
		isShopButtonPending = UseStateResult1,
		managedPricingError = UseStateResult5,
		shopButtonError = UseStateResult6,
		showAcknowledgement = UseStateResult7,
		onManagedPricingChanged = ReactModule.useCallback(function(p5)
			-- upvalues: UseRefResult (copy), Current (copy), IsPermissionCanMonetize (copy), p2 (copy), EligibleProducts (copy), UseStateResult2_6 (copy), UseResult (copy)
			if UseRefResult.current ~= Current or not IsPermissionCanMonetize or p2.onUpdateManagedPricing == nil or p2.managedPricingStatus == nil or p2.managedPricingStatus == "Disabled" or #EligibleProducts == 0 then return end
			if p2.managedPricingStatus == "Pending" and p5 then
				UseStateResult2_6(true)
			else
				UseResult(p5, false)
			end
		end, {
			IsPermissionCanMonetize,
			EligibleProducts,
			p2.managedPricingStatus,
			p2.onUpdateManagedPricing,
			UseResult
		}),
		onShopButtonChanged = ReactModule.useCallback(function(p5)
			-- upvalues: p2 (copy), UseRefResult (copy), Current (copy), UseRefResult2 (copy), UseStateResult1 (copy), IsPermissionCanMonetize (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), UseStateResult2_1 (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), FormatErrorModule (upval), UseLocalizationResult (copy), sendMonetizationEvent (upval), formatLogError (upval)
			local OnSetShopButtonFunction = p2.onSetShopButton
			
			if UseRefResult.current == Current and UseRefResult2.current == nil and not UseStateResult1 and IsPermissionCanMonetize and OnSetShopButtonFunction ~= nil then
				local Current1 = {}
				UseRefResult2.current = Current1
				UseStateResult2_5(nil)
				UseStateResult2_3(p5)
				UseStateResult2_1(true)
				OnSetShopButtonFunction(p5):andThen(function()
					-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseMemoResult (upval), SendBuildExperienceEventModule (upval)
					if UseRefResult.current ~= Current or UseRefResult2.current ~= Current1 then return end
					local Config = { action = "shop_button" }
					
					if Config == nil then
						SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult)
					else
						SendBuildExperienceEventModule("MONETIZATION_OPTIONS_UPDATE_SUCCESS", UseMemoResult, Config)
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseMemoResult (upval), FormatErrorModule (upval), SendBuildExperienceEventModule (upval), UseStateResult2_3 (upval), UseStateResult2_5 (upval), UseLocalizationResult (upval), sendMonetizationEvent (upval), formatLogError (upval)
					if UseRefResult.current ~= Current or UseRefResult2.current ~= Current1 then return end
					warn(`[MonetizationOptions] Shop button update failed (universeId={tostring(UseMemoResult.universeId)}): {formatLogError(Err)}`)
					local Config = { action = "shop_button", failureType = "request" }
					sendMonetizationEvent("MONETIZATION_OPTIONS_UPDATE_FAILURE", UseMemoResult, Config)
					UseStateResult2_3(nil)
					UseStateResult2_5(UseLocalizationResult.optionsUpdateError)
				end):finally(function()
					-- upvalues: UseRefResult (upval), Current (upval), UseRefResult2 (upval), Current1 (copy), UseStateResult2_1 (upval)
					if UseRefResult.current == Current and UseRefResult2.current == Current1 then
						UseRefResult2.current = nil
						UseStateResult2_1(false)
					end
				end)
			end
		end, {
			IsPermissionCanMonetize, UseStateResult1,
			UseLocalizationResult.optionsUpdateError, p2.onSetShopButton, UseMemoResult,
			Current
		}),
		onConfirmManagedPricing = function()
			-- upvalues: UseResult (copy)
			UseResult(true, true)
		end,
		onCancelManagedPricing = function()
			-- upvalues: UseStateResult (copy), UseStateResult2_6 (copy)
			if not UseStateResult then
				UseStateResult2_6(false)
			end
		end,
		onRetry = p2.onRetryOptions or function() end,
		labels = UseLocalizationResult
	}
end

local function getRegionalPricingViewState(p3, SelectedProduct, p4, ProductManagedPricingError, p5)
	-- upvalues: FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy), getKindRegionalPricingCapabilities (copy)
	local KindRegionalPricingCapabilities = getKindRegionalPricingCapabilities(SelectedProduct)
	local PriceInRobux = if SelectedProduct == nil then nil else SelectedProduct.priceInRobux
	
	return {
		canUpdate = if KindRegionalPricingCapabilities == nil then p3.onUpdateProductManagedPricing ~= nil else p3.onUpdateProductKindManagedPricing ~= nil,
		canChangeKind = if FFlagBuildExperienceMonetizationKindRegionalPricingModule then p4 and (KindRegionalPricingCapabilities ~= nil and p3.onUpdateProductKindManagedPricing ~= nil) else nil,
		errorLabel = if KindRegionalPricingCapabilities == nil or not ProductManagedPricingError then nil elseif PriceInRobux == nil then p5.kindPriceRequiredForRegionalPricing else p5.updateError
	}
end

local function getInitialSelection(p3, Entry)
	-- upvalues: FFlagBuildExperienceMonetizationNativeUIModule (copy), FFlagBuildExperienceMonetizationProductEditingModule (copy)
	local InitialMode = if FFlagBuildExperienceMonetizationNativeUIModule or p3.initialMode ~= "options" then p3.initialMode else nil
	
	if InitialMode == "detail" or FFlagBuildExperienceMonetizationProductEditingModule and InitialMode == "edit" then
		return InitialMode, Entry[1]
	else
		return InitialMode, nil
	end
end

local function useMonetizationLocalization()
	-- upvalues: UseLocalizationFunction (copy), FFlagBuildExperienceDeveloperProductContextModule (copy), LocalizationStringsModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy)
	return UseLocalizationFunction({
		composerPlaceholder = if FFlagBuildExperienceDeveloperProductContextModule then LocalizationStringsModule.CHAT_COMPOSER_PLACEHOLDER else nil,
		title = LocalizationStringsModule.MONETIZATION_TITLE,
		emptyTitle = LocalizationStringsModule.MONETIZATION_EMPTY_TITLE,
		emptyDescription = LocalizationStringsModule.MONETIZATION_EMPTY_DESCRIPTION,
		emptyCreateProduct = LocalizationStringsModule.MONETIZATION_EMPTY_CREATE_PRODUCT,
		createProductPrompt = LocalizationStringsModule.MONETIZATION_CREATE_PRODUCT_PROMPT,
		pricing = LocalizationStringsModule.MONETIZATION_PRICING,
		regionalPricing = LocalizationStringsModule.MONETIZATION_REGIONAL_PRICING,
		loading = LocalizationStringsModule.MONETIZATION_LOADING,
		loadErrorTitle = LocalizationStringsModule.BUILD_ELIGIBILITY_ERROR_TITLE,
		loadErrorDescription = LocalizationStringsModule.CHAT_ERROR_UPSTREAM_UNAVAILABLE,
		updateError = LocalizationStringsModule.CHAT_DEFAULT_FAILURE,
		retry = LocalizationStringsModule.MONETIZATION_RETRY,
		availableForPurchase = LocalizationStringsModule.MONETIZATION_AVAILABLE_FOR_PURCHASE,
		edit = LocalizationStringsModule.MONETIZATION_EDIT,
		editProduct = LocalizationStringsModule.MONETIZATION_EDIT_PRODUCT,
		name = LocalizationStringsModule.MONETIZATION_NAME,
		description = LocalizationStringsModule.MONETIZATION_DESCRIPTION,
		price = LocalizationStringsModule.MONETIZATION_PRICE,
		cancel = LocalizationStringsModule.MONETIZATION_CANCEL,
		save = LocalizationStringsModule.MONETIZATION_SAVE,
		nameRequiredError = LocalizationStringsModule.MONETIZATION_NAME_REQUIRED_ERROR,
		nameLengthError = LocalizationStringsModule.MONETIZATION_NAME_LENGTH_ERROR,
		descriptionLengthError = LocalizationStringsModule.MONETIZATION_DESCRIPTION_LENGTH_ERROR,
		priceError = LocalizationStringsModule.MONETIZATION_PRICE_ERROR,
		priceRequiredForSale = LocalizationStringsModule.MONETIZATION_PRICE_REQUIRED_FOR_SALE,
		moderationError = LocalizationStringsModule.MONETIZATION_MODERATION_ERROR,
		kindPriceRequiredForSale = if FFlagBuildExperienceMonetizationManageKindsModule then LocalizationStringsModule.MONETIZATION_PRICE_REQUIRED_FOR_KIND_SALE else nil,
		kindPriceRequiredForRegionalPricing = if FFlagBuildExperienceMonetizationKindRegionalPricingModule then LocalizationStringsModule.MONETIZATION_PRICE_REQUIRED_FOR_REGIONAL_PRICING else nil
	})
end

return function(p3)
	-- upvalues: useMonetizationLocalization (copy), T (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), FFlagBuildExperienceMonetizationProductEditingModule (copy), ReactModule (copy), Data1 (copy), useOptionsState (copy), FFlagBuildExperienceMonetizationMultiKindModule (copy), noop (copy), applyProductOverrides (copy), Data (copy), useManageProductState (copy), SendBuildExperienceEventModule (copy), clearReadBackOverrides (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), GetProductKindCapabilitiesModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy), FormatErrorModule (copy), resolveProductEditSubmit (copy), validateProductEdit (copy), applyProductEditResult (copy), FFlagBuildCheckGamePermissionsModule (copy), FFlagBuildExperienceDeveloperProductContextModule (copy), UseOnScreenKeyboardHeightModule (copy), GetBuildPromptDraftStoreModule (copy), productResourceUrl (copy), FFlagBuildExperienceComposerDictationModule (copy), UseDictationTelemetryGranularityModule (copy), FFlagBuildExperienceDeveloperProductContextModule1 (copy), FFlagBuildChatLimitAndroidComposerTextModule (copy), LimitComposerTextModule (copy), FFlagBuildExperienceSingleLineComposerModule (copy), getRegionalPricingViewState (copy), getKindEditState (copy), productIdentity (copy), canManageProduct (copy), canDescribeKindProduct (copy), isProductMutationDisabled (copy), sendMonetizationEvent (copy), getKindRegionalPricingCapabilities (copy), canEditKindProduct (copy), canEditProductName (copy), trim (copy), getEditTelemetryParameters (copy)
	local UseMonetizationLocalizationResult = useMonetizationLocalization()
	local Products = p3.products or T
	local InitialMode = if FFlagBuildExperienceMonetizationNativeUIModule or p3.initialMode ~= "options" then p3.initialMode else nil
	local Product = if InitialMode == "detail" or FFlagBuildExperienceMonetizationProductEditingModule and InitialMode == "edit" then Products[1] else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p3 (copy)
		return {
			messageId = nil,
			turnId = nil,
			chatOpenId = nil,
			universeId = p3.universeId,
			placeId = p3.placeId,
			conversationId = p3.sessionId
		}
	end, {
		p3.placeId or 0,
		p3.sessionId or "",
		p3.universeId or 0
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		return {}
	end, { p3.universeId or 0 })
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), UseMemoResult1 (copy)
		UseRefResult.current = UseMemoResult1
		
		return function()
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval)
			if UseRefResult.current == UseMemoResult1 then
				UseRefResult.current = nil
			end
		end
	end, { UseMemoResult1 })
	local UseOptionsStateResult = if FFlagBuildExperienceMonetizationNativeUIModule then useOptionsState(p3, Products, UseMemoResult, UseRefResult, UseMemoResult1) else Data1
	local NoFFlagBuildExperienceMonetizationMultiKindModule: boolean = not FFlagBuildExperienceMonetizationMultiKindModule or p3.permissionLoadStatus == "Ready" and p3.permissionCanMonetize == true
	local Catalog: string = if #Products > 0 then "catalog" else "empty"
	local UseStateResult, UseStateResult2 = ReactModule.useState(InitialMode or Catalog)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Product)
	local v2 = nil
	local Callback1 = noop
	local T1 = {}
	local Callback = noop
	
	if FFlagBuildExperienceMonetizationMultiKindModule then
		v2, Callback1 = ReactModule.useState(if Product == nil then nil else productIdentity(Product))
		T1, Callback = ReactModule.useState({})
	end
	local v3 = nil
	if FFlagBuildExperienceMonetizationMultiKindModule then
		local v4 = v2
		
		if v4 == nil then
			v3 = nil
		else
			v3 = nil
			
			for _, Product1 in Products do
				if productIdentity(Product1) == v4 then
					v3 = Product1
					break
				end
			end
		end
	else
		v3 = nil
	end
	local ApplyProductOverridesResult = if FFlagBuildExperienceMonetizationMultiKindModule then if v3 == nil then nil else applyProductOverrides(v3, if v2 == nil then nil else T1[v2]) else UseStateResult1
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(false)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseManageProductStateResult = if FFlagBuildExperienceMonetizationProductEditingModule then useManageProductState(Product) else Data
	local SelectedProductIdRef = UseManageProductStateResult.selectedProductIdRef
	local IsProductSaleStatusPending = UseManageProductStateResult.isProductSaleStatusPending
	local SetIsProductSaleStatusPendingFunction = UseManageProductStateResult.setIsProductSaleStatusPending
	local ProductSaleStatusError = UseManageProductStateResult.productSaleStatusError
	local SetProductSaleStatusErrorFunction = UseManageProductStateResult.setProductSaleStatusError
	local IsProductEditPending = UseManageProductStateResult.isProductEditPending
	local SetIsProductEditPendingFunction = UseManageProductStateResult.setIsProductEditPending
	local ProductEditError = UseManageProductStateResult.productEditError
	local SetProductEditErrorFunction = UseManageProductStateResult.setProductEditError
	local EditName = UseManageProductStateResult.editName
	local SetEditNameFunction = UseManageProductStateResult.setEditName
	local EditDescription = UseManageProductStateResult.editDescription
	local SetEditDescriptionFunction = UseManageProductStateResult.setEditDescription
	local EditPrice = UseManageProductStateResult.editPrice
	local SetEditPriceFunction = UseManageProductStateResult.setEditPrice
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult1 (copy), UseStateResult2 (copy), InitialMode (copy), Catalog (copy), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback1 (ref), Product (copy), Callback (ref), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_3 (copy), FFlagBuildExperienceMonetizationProductEditingModule (upval), SelectedProductIdRef (copy), SetIsProductSaleStatusPendingFunction (copy), SetProductSaleStatusErrorFunction (copy), SetIsProductEditPendingFunction (copy), SetProductEditErrorFunction (copy), SetEditNameFunction (copy), SetEditDescriptionFunction (copy), SetEditPriceFunction (copy), productIdentity (upval)
		UseRefResult1.current = nil
		UseStateResult2(InitialMode or Catalog)
		
		if FFlagBuildExperienceMonetizationMultiKindModule then
			Callback1(if Product == nil then nil else productIdentity(Product))
			Callback({})
		else
			UseStateResult2_1(Product)
		end
		UseStateResult2_2(false)
		UseStateResult2_3(false)
		
		if FFlagBuildExperienceMonetizationProductEditingModule then
			SelectedProductIdRef.current = if Product == nil then nil else productIdentity(Product)
			SetIsProductSaleStatusPendingFunction(false)
			SetProductSaleStatusErrorFunction(false)
			SetIsProductEditPendingFunction(false)
			SetProductEditErrorFunction(nil)
			SetEditNameFunction(if Product == nil then "" else Product.name)
			SetEditDescriptionFunction(if Product == nil then "" else Product.description)
			SetEditPriceFunction(if Product == nil or Product.priceInRobux == nil then "" else tostring(Product.priceInRobux))
		end
	end, { p3.universeId or 0 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), SendBuildExperienceEventModule (upval), sendMonetizationEvent (upval)
		local Config = { source = "monetization_page" }
		sendMonetizationEvent("MONETIZATION_ENTRY_CLICK", UseMemoResult, Config)
		SendBuildExperienceEventModule("MONETIZATION_PAGE_IMPRESSION", UseMemoResult)
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: InitialMode (copy), UseStateResult (copy), Catalog (copy), UseStateResult2 (copy)
		if InitialMode == nil and (UseStateResult == "catalog" or UseStateResult == "empty") and UseStateResult ~= Catalog then
			UseStateResult2(Catalog)
		end
	end, { Catalog, InitialMode, UseStateResult })
	
	if FFlagBuildExperienceMonetizationMultiKindModule then
		ReactModule.useEffect(function()
			-- upvalues: v2 (ref), Products (copy), SelectedProductIdRef (copy), Callback1 (ref), UseStateResult2 (copy), Catalog (copy), clearReadBackOverrides (upval), T1 (ref), Callback (ref), productIdentity (upval)
			if v2 ~= nil then
				local v5 = v2
				local v6 = nil
				
				if v5 == nil then
					v6 = nil
				else
					v6 = nil
					
					for _, Product in Products do
						if productIdentity(Product) == v5 then
							v6 = Product
							break
						end
					end
				end
				if v6 == nil then
					SelectedProductIdRef.current = nil
					Callback1(nil)
					UseStateResult2(Catalog)
				end
			end
			clearReadBackOverrides(Products, T1, Callback)
		end, { Catalog, T1, Products, v2 })
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), UseStateResult (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceMonetizationProductEditingModule (upval), IsProductEditPending (copy), UseRefResult1 (copy), SetProductEditErrorFunction (copy), UseStateResult2 (copy), SelectedProductIdRef (copy), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback1 (ref), UseStateResult2_1 (copy), Catalog (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), InitialMode (copy), p3 (copy), sendMonetizationEvent (upval)
		local Data = { mode = tostring(UseStateResult) }
		sendMonetizationEvent("MONETIZATION_CLOSE_CLICK", UseMemoResult, Data)
		if not FFlagBuildExperienceMonetizationProductEditingModule or UseStateResult ~= "edit" then
			if UseStateResult == "detail" then
				if FFlagBuildExperienceMonetizationProductEditingModule then
					SelectedProductIdRef.current = nil
				end
				if FFlagBuildExperienceMonetizationMultiKindModule then
					Callback1(nil)
				else
					UseStateResult2_1(nil)
				end
				UseStateResult2(Catalog)
			elseif FFlagBuildExperienceMonetizationNativeUIModule and UseStateResult == "options" and InitialMode ~= "options" then
				UseStateResult2(Catalog)
			else
				p3.onClose()
			end
		elseif not IsProductEditPending and UseRefResult1.current == nil then
			SetProductEditErrorFunction(nil)
			UseStateResult2("detail")
		end
	end, {
		Catalog,
		if FFlagBuildExperienceMonetizationProductEditingModule then IsProductEditPending else nil,
		UseStateResult, InitialMode, p3.onClose, UseMemoResult,
		SetProductEditErrorFunction
	})
	local UseResult1 = ReactModule.useCallback(function(p4)
		-- upvalues: Products (copy), FFlagBuildExperienceMonetizationMultiKindModule (upval), UseMemoResult (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceMonetizationProductEditingModule (upval), UseStateResult2_3 (copy), SetProductSaleStatusErrorFunction (copy), SetProductEditErrorFunction (copy), SelectedProductIdRef (copy), Callback1 (ref), UseStateResult2_1 (copy), UseStateResult2 (copy), sendMonetizationEvent (upval), productIdentity (upval)
		for _, Product in Products do
			if productIdentity(Product) == p4 then
				local Data = { productId = Product.id }
				
				if FFlagBuildExperienceMonetizationMultiKindModule then
					Data.productKind = Product.productKind
				end
				sendMonetizationEvent("MONETIZATION_PRODUCT_CLICK", UseMemoResult, Data)
				if FFlagBuildExperienceMonetizationProductEditingModule then
					UseStateResult2_3(false)
					SetProductSaleStatusErrorFunction(false)
					SetProductEditErrorFunction(nil)
				end
				if FFlagBuildExperienceMonetizationProductEditingModule then
					SelectedProductIdRef.current = productIdentity(Product)
				end
				if FFlagBuildExperienceMonetizationMultiKindModule then
					Callback1(p4)
				else
					UseStateResult2_1(Product)
				end
				UseStateResult2("detail")
				break
			end
		end
	end, {
		Products,
		SetProductEditErrorFunction,
		SetProductSaleStatusErrorFunction,
		UseMemoResult
	})
	
	local function UseResult2() end
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2("options")
		end, {})
	end
	local UseResult3 = ReactModule.useCallback(function(IsManagedPricingEnabled)
		-- upvalues: ApplyProductOverridesResult (copy), p3 (copy), FFlagBuildExperienceMonetizationManageKindsModule (upval), GetProductKindCapabilitiesModule (upval), FFlagBuildExperienceMonetizationKindRegionalPricingModule (upval), UseRefResult (copy), UseMemoResult1 (copy), UseRefResult1 (copy), NoFFlagBuildExperienceMonetizationMultiKindModule (copy), UseStateResult3 (copy), FFlagBuildExperienceMonetizationProductEditingModule (upval), IsProductSaleStatusPending (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), UseStateResult2_3 (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (ref), UseStateResult2_1 (copy), UseStateResult2_2 (copy), FormatErrorModule (upval), SelectedProductIdRef (copy), sendMonetizationEvent (upval), getKindRegionalPricingCapabilities (upval), isProductMutationDisabled (upval), productIdentity (upval)
		local Number = if ApplyProductOverridesResult == nil then nil else tonumber(ApplyProductOverridesResult.id)
		local OnUpdateProductManagedPricingFunction = p3.onUpdateProductManagedPricing
		local KindRegionalPricingCapabilities = getKindRegionalPricingCapabilities(ApplyProductOverridesResult)
		local OnUpdateProductKindManagedPricingFunction = p3.onUpdateProductKindManagedPricing
		
		if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= nil or ApplyProductOverridesResult == nil or (ApplyProductOverridesResult == nil or not (if ApplyProductOverridesResult.productKind == nil then ApplyProductOverridesResult.canManage ~= false else ApplyProductOverridesResult.productKind == "DeveloperProduct" and ApplyProductOverridesResult.canManage ~= false)) and KindRegionalPricingCapabilities == nil or not NoFFlagBuildExperienceMonetizationMultiKindModule or ((if KindRegionalPricingCapabilities == nil then Number == nil or OnUpdateProductManagedPricingFunction == nil else OnUpdateProductKindManagedPricingFunction == nil) or UseStateResult3 or FFlagBuildExperienceMonetizationProductEditingModule and IsProductSaleStatusPending) or isProductMutationDisabled(ApplyProductOverridesResult) then return end
		if FFlagBuildExperienceMonetizationNativeUIModule and IsManagedPricingEnabled and ApplyProductOverridesResult.priceInRobux == nil then
			UseStateResult2_3(true)
			
			return
		end
		local Current = {}
		UseRefResult1.current = Current
		local ProductKind = if KindRegionalPricingCapabilities == nil then nil else ApplyProductOverridesResult.productKind
		local Data = {
			isEnabled = tostring(IsManagedPricingEnabled),
			productId = ApplyProductOverridesResult.id,
			productKind = ProductKind
		}
		sendMonetizationEvent("MONETIZATION_MANAGED_PRICING_CLICK", UseMemoResult, Data)
		local Copy = table.clone(ApplyProductOverridesResult)
		Copy.isManagedPricingEnabled = IsManagedPricingEnabled
		
		if FFlagBuildExperienceMonetizationMultiKindModule then
			local Str = "managedPricing"
			Callback(function(Tbl)
				-- upvalues: Copy (copy), Str (copy)
				local v5 = productIdentity(Copy)
				local Copy1 = table.clone(Tbl[v5] or {})
				Copy1[Str] = Copy
				local Copy11 = table.clone(Tbl)
				Copy11[v5] = Copy1
				
				return Copy11
			end)
		else
			UseStateResult2_1(Copy)
		end
		UseStateResult2_3(false)
		UseStateResult2_2(true);
		(if KindRegionalPricingCapabilities == nil then OnUpdateProductManagedPricingFunction(Number, IsManagedPricingEnabled) else OnUpdateProductKindManagedPricingFunction(ApplyProductOverridesResult.productKind, ApplyProductOverridesResult.id, IsManagedPricingEnabled)):andThen(function()
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), UseMemoResult (upval), ApplyProductOverridesResult (copy), ProductKind (copy), SendBuildExperienceEventModule (upval)
			if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
			local Data = {
				action = "managed_pricing",
				productId = ApplyProductOverridesResult.id,
				productKind = ProductKind
			}
			
			if Data == nil then
				SendBuildExperienceEventModule("MONETIZATION_PRODUCT_UPDATE_SUCCESS", UseMemoResult)
			else
				SendBuildExperienceEventModule("MONETIZATION_PRODUCT_UPDATE_SUCCESS", UseMemoResult, Data)
			end
		end):catch(function(Err)
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), ApplyProductOverridesResult (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), FormatErrorModule (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (upval), UseMemoResult (upval), ProductKind (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceMonetizationProductEditingModule (upval), SelectedProductIdRef (upval), UseStateResult2_1 (upval), UseStateResult2_3 (upval), sendMonetizationEvent (upval), productIdentity (upval)
			if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
			if FFlagBuildExperienceMonetizationNativeUIModule then
				warn(`[{ApplyProductOverridesResult.productKind or "DeveloperProduct"}] action=managed_pricing productId={ApplyProductOverridesResult.id} failed={string.sub(string.gsub(FormatErrorModule(Err), "[\r\n]+", " "), 1, 200)}`)
			end
			if FFlagBuildExperienceMonetizationMultiKindModule then
				local ProductIdentityResult = productIdentity(ApplyProductOverridesResult)
				local Str = "managedPricing"
				Callback(function(Tbl)
					-- upvalues: ProductIdentityResult (copy), Str (copy)
					if (Tbl[ProductIdentityResult] or {})[Str] == nil then
						return Tbl
					end
					local Copy = table.clone(Tbl[ProductIdentityResult])
					Copy[Str] = nil
					local Copy1 = table.clone(Tbl)
					Copy1[ProductIdentityResult] = Copy
					
					if next(Copy) == nil then
						Copy1[ProductIdentityResult] = nil
					end
					return Copy1
				end)
			end
			local Data = {
				action = "managed_pricing",
				productId = ApplyProductOverridesResult.id,
				productKind = ProductKind
			}
			sendMonetizationEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", UseMemoResult, Data)
			if not FFlagBuildExperienceMonetizationProductEditingModule or SelectedProductIdRef.current == productIdentity(ApplyProductOverridesResult) then
				if not FFlagBuildExperienceMonetizationMultiKindModule then
					UseStateResult2_1(ApplyProductOverridesResult)
				end
				UseStateResult2_3(true)
			end
		end):finally(function()
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), UseStateResult2_2 (upval)
			if UseRefResult.current == UseMemoResult1 and UseRefResult1.current == Current then
				UseRefResult1.current = nil
				UseStateResult2_2(false)
			end
		end)
	end, {
		NoFFlagBuildExperienceMonetizationMultiKindModule, UseStateResult3,
		if FFlagBuildExperienceMonetizationProductEditingModule then IsProductSaleStatusPending else nil,
		p3.onUpdateProductManagedPricing, ApplyProductOverridesResult, UseMemoResult,
		UseMemoResult1, p3.onUpdateProductKindManagedPricing or false
	})
	local UseResult4 = ReactModule.useCallback(function(IsForSale)
		-- upvalues: ApplyProductOverridesResult (copy), p3 (copy), FFlagBuildExperienceMonetizationManageKindsModule (upval), GetProductKindCapabilitiesModule (upval), FFlagBuildExperienceMonetizationProductEditingModule (upval), UseRefResult (copy), UseMemoResult1 (copy), UseRefResult1 (copy), NoFFlagBuildExperienceMonetizationMultiKindModule (copy), IsProductSaleStatusPending (copy), UseStateResult3 (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), SetProductSaleStatusErrorFunction (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (ref), UseStateResult2_1 (copy), SetIsProductSaleStatusPendingFunction (copy), FormatErrorModule (upval), SelectedProductIdRef (copy), sendMonetizationEvent (upval), isProductMutationDisabled (upval), productIdentity (upval)
		local Number = if ApplyProductOverridesResult == nil then nil else tonumber(ApplyProductOverridesResult.id)
		local OnUpdateProductSaleStatusFunction = p3.onUpdateProductSaleStatus
		local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil
		local OnUpdateProductKindSaleStatusFunction = p3.onUpdateProductKindSaleStatus
		
		if not FFlagBuildExperienceMonetizationProductEditingModule or UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= nil or ApplyProductOverridesResult == nil or (ApplyProductOverridesResult == nil or not (if ApplyProductOverridesResult.productKind == nil then ApplyProductOverridesResult.canManage ~= false else ApplyProductOverridesResult.productKind == "DeveloperProduct" and ApplyProductOverridesResult.canManage ~= false)) and ProductKindCapabilitiesModule == nil or not NoFFlagBuildExperienceMonetizationMultiKindModule or ((if ProductKindCapabilitiesModule == nil then Number == nil or OnUpdateProductSaleStatusFunction == nil else OnUpdateProductKindSaleStatusFunction == nil) or IsProductSaleStatusPending or UseStateResult3) or isProductMutationDisabled(ApplyProductOverridesResult) then return end
		if FFlagBuildExperienceMonetizationNativeUIModule and IsForSale and ApplyProductOverridesResult.priceInRobux == nil and (ProductKindCapabilitiesModule == nil or ProductKindCapabilitiesModule.priceRequiredForSale) then
			SetProductSaleStatusErrorFunction(true)
			
			return
		end
		local Current = {}
		UseRefResult1.current = Current
		local ProductKind = if ProductKindCapabilitiesModule == nil then nil else ApplyProductOverridesResult.productKind
		local Data = {
			isEnabled = tostring(IsForSale),
			productId = ApplyProductOverridesResult.id,
			productKind = ProductKind
		}
		sendMonetizationEvent("MONETIZATION_SALE_STATUS_CLICK", UseMemoResult, Data)
		local Copy = table.clone(ApplyProductOverridesResult)
		Copy.isForSale = IsForSale
		
		if FFlagBuildExperienceMonetizationMultiKindModule then
			local Str = "saleStatus"
			Callback(function(Tbl)
				-- upvalues: Copy (copy), Str (copy)
				local v5 = productIdentity(Copy)
				local Copy1 = table.clone(Tbl[v5] or {})
				Copy1[Str] = Copy
				local Copy11 = table.clone(Tbl)
				Copy11[v5] = Copy1
				
				return Copy11
			end)
		else
			UseStateResult2_1(Copy)
		end
		SetProductSaleStatusErrorFunction(false)
		SetIsProductSaleStatusPendingFunction(true);
		(if ProductKindCapabilitiesModule == nil then OnUpdateProductSaleStatusFunction(Number, IsForSale) else OnUpdateProductKindSaleStatusFunction(ApplyProductOverridesResult.productKind, ApplyProductOverridesResult.id, IsForSale)):andThen(function()
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), UseMemoResult (upval), ApplyProductOverridesResult (copy), ProductKind (copy), SendBuildExperienceEventModule (upval)
			if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
			local Data = {
				action = "sale_status",
				productId = ApplyProductOverridesResult.id,
				productKind = ProductKind
			}
			
			if Data == nil then
				SendBuildExperienceEventModule("MONETIZATION_PRODUCT_UPDATE_SUCCESS", UseMemoResult)
			else
				SendBuildExperienceEventModule("MONETIZATION_PRODUCT_UPDATE_SUCCESS", UseMemoResult, Data)
			end
		end):catch(function(Err)
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), ApplyProductOverridesResult (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), FormatErrorModule (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (upval), UseMemoResult (upval), ProductKind (copy), SendBuildExperienceEventModule (upval), SelectedProductIdRef (upval), UseStateResult2_1 (upval), SetProductSaleStatusErrorFunction (upval), sendMonetizationEvent (upval), productIdentity (upval)
			if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
			if FFlagBuildExperienceMonetizationNativeUIModule then
				warn(`[{ApplyProductOverridesResult.productKind or "DeveloperProduct"}] action=sale_status productId={ApplyProductOverridesResult.id} failed={string.sub(string.gsub(FormatErrorModule(Err), "[\r\n]+", " "), 1, 200)}`)
			end
			if FFlagBuildExperienceMonetizationMultiKindModule then
				local ProductIdentityResult = productIdentity(ApplyProductOverridesResult)
				local Str = "saleStatus"
				Callback(function(Tbl)
					-- upvalues: ProductIdentityResult (copy), Str (copy)
					if (Tbl[ProductIdentityResult] or {})[Str] == nil then
						return Tbl
					end
					local Copy = table.clone(Tbl[ProductIdentityResult])
					Copy[Str] = nil
					local Copy1 = table.clone(Tbl)
					Copy1[ProductIdentityResult] = Copy
					
					if next(Copy) == nil then
						Copy1[ProductIdentityResult] = nil
					end
					return Copy1
				end)
			end
			local Data = {
				action = "sale_status",
				productId = ApplyProductOverridesResult.id,
				productKind = ProductKind
			}
			sendMonetizationEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", UseMemoResult, Data)
			if SelectedProductIdRef.current == productIdentity(ApplyProductOverridesResult) then
				if not FFlagBuildExperienceMonetizationMultiKindModule then
					UseStateResult2_1(ApplyProductOverridesResult)
				end
				SetProductSaleStatusErrorFunction(true)
			end
		end):finally(function()
			-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), SetIsProductSaleStatusPendingFunction (upval)
			if UseRefResult.current == UseMemoResult1 and UseRefResult1.current == Current then
				UseRefResult1.current = nil
				SetIsProductSaleStatusPendingFunction(false)
			end
		end)
	end, {
		NoFFlagBuildExperienceMonetizationMultiKindModule, UseStateResult3,
		IsProductSaleStatusPending, p3.onUpdateProductSaleStatus,
		ApplyProductOverridesResult, SetIsProductSaleStatusPendingFunction,
		SetProductSaleStatusErrorFunction, UseMemoResult, UseMemoResult1,
		p3.onUpdateProductKindSaleStatus or false
	})
	local OnUpdateProductKind = p3.onUpdateProductKind or false
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: ApplyProductOverridesResult (copy), FFlagBuildExperienceMonetizationProductEditingModule (upval), p3 (copy), FFlagBuildExperienceMonetizationManageKindsModule (upval), GetProductKindCapabilitiesModule (upval), NoFFlagBuildExperienceMonetizationMultiKindModule (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), SetEditNameFunction (copy), SetEditDescriptionFunction (copy), SetEditPriceFunction (copy), SetProductEditErrorFunction (copy), UseStateResult2 (copy), sendMonetizationEvent (upval), canEditKindProduct (upval), isProductMutationDisabled (upval), getEditTelemetryParameters (upval)
		if not FFlagBuildExperienceMonetizationProductEditingModule or ApplyProductOverridesResult == nil or ((ApplyProductOverridesResult == nil or not (if ApplyProductOverridesResult.productKind == nil then ApplyProductOverridesResult.canManage ~= false else ApplyProductOverridesResult.productKind == "DeveloperProduct" and ApplyProductOverridesResult.canManage ~= false)) and (not FFlagBuildExperienceMonetizationProductEditingModule or (if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil) == nil) or p3.onUpdateProductKind == nil and canEditKindProduct(ApplyProductOverridesResult) or not NoFFlagBuildExperienceMonetizationMultiKindModule) or isProductMutationDisabled(ApplyProductOverridesResult) then return end
		sendMonetizationEvent("MONETIZATION_EDIT_CLICK", UseMemoResult, getEditTelemetryParameters(ApplyProductOverridesResult))
		SetEditNameFunction(ApplyProductOverridesResult.name)
		SetEditDescriptionFunction(ApplyProductOverridesResult.description)
		SetEditPriceFunction(if ApplyProductOverridesResult.priceInRobux == nil then "" else tostring(ApplyProductOverridesResult.priceInRobux))
		SetProductEditErrorFunction(nil)
		UseStateResult2("edit")
	end, {
		NoFFlagBuildExperienceMonetizationMultiKindModule, OnUpdateProductKind,
		ApplyProductOverridesResult, SetEditDescriptionFunction, SetEditNameFunction,
		SetEditPriceFunction, SetProductEditErrorFunction, UseMemoResult
	})
	local UseResult6 = ReactModule.useCallback(function(p5)
		-- upvalues: SetEditNameFunction (copy), SetProductEditErrorFunction (copy)
		SetEditNameFunction(p5)
		SetProductEditErrorFunction(nil)
	end, {})
	local UseResult7 = ReactModule.useCallback(function(p5)
		-- upvalues: SetEditDescriptionFunction (copy), SetProductEditErrorFunction (copy)
		SetEditDescriptionFunction(p5)
		SetProductEditErrorFunction(nil)
	end, {})
	local UseResult8 = ReactModule.useCallback(function(p5)
		-- upvalues: SetEditPriceFunction (copy), SetProductEditErrorFunction (copy)
		SetEditPriceFunction(p5)
		SetProductEditErrorFunction(nil)
	end, {})
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: IsProductEditPending (copy), UseRefResult1 (copy), ApplyProductOverridesResult (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), SetProductEditErrorFunction (copy), UseStateResult2 (copy), sendMonetizationEvent (upval)
		if IsProductEditPending or UseRefResult1.current ~= nil then return end
		local Data = if ApplyProductOverridesResult == nil then nil else { productId = ApplyProductOverridesResult.id }
		sendMonetizationEvent("MONETIZATION_EDIT_CANCEL_CLICK", UseMemoResult, Data)
		SetProductEditErrorFunction(nil)
		UseStateResult2("detail")
	end, {
		IsProductEditPending,
		ApplyProductOverridesResult,
		UseMemoResult
	})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: ApplyProductOverridesResult (copy), resolveProductEditSubmit (upval), p3 (copy), FFlagBuildExperienceMonetizationProductEditingModule (upval), UseRefResult (copy), UseMemoResult1 (copy), UseRefResult1 (copy), FFlagBuildExperienceMonetizationManageKindsModule (upval), GetProductKindCapabilitiesModule (upval), NoFFlagBuildExperienceMonetizationMultiKindModule (copy), IsProductEditPending (copy), UseMemoResult (copy), SendBuildExperienceEventModule (upval), EditName (copy), validateProductEdit (upval), EditDescription (copy), EditPrice (copy), UseMonetizationLocalizationResult (copy), SetProductEditErrorFunction (copy), SetIsProductEditPendingFunction (copy), applyProductEditResult (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (ref), UseStateResult2_1 (copy), UseStateResult2_3 (copy), SetProductSaleStatusErrorFunction (copy), SelectedProductIdRef (copy), UseStateResult2 (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), FormatErrorModule (upval), sendMonetizationEvent (upval), canEditProductName (upval), canEditKindProduct (upval), trim (upval), productIdentity (upval)
		local ResolveProductEditSubmitResult = if ApplyProductOverridesResult == nil then nil else resolveProductEditSubmit(p3, ApplyProductOverridesResult)
		
		if not FFlagBuildExperienceMonetizationProductEditingModule or UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= nil or ApplyProductOverridesResult == nil or ((ApplyProductOverridesResult == nil or not (if ApplyProductOverridesResult.productKind == nil then ApplyProductOverridesResult.canManage ~= false else ApplyProductOverridesResult.productKind == "DeveloperProduct" and ApplyProductOverridesResult.canManage ~= false)) and (not FFlagBuildExperienceMonetizationProductEditingModule or (if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil) == nil) or not NoFFlagBuildExperienceMonetizationMultiKindModule or ResolveProductEditSubmitResult == nil or IsProductEditPending) then return end
		local Tbl = { productId = ApplyProductOverridesResult.id }
		
		if canEditKindProduct(ApplyProductOverridesResult) and ApplyProductOverridesResult.productKind ~= nil then
			Tbl.productKind = ApplyProductOverridesResult.productKind
		end
		sendMonetizationEvent("MONETIZATION_EDIT_SAVE_CLICK", UseMemoResult, Tbl)
		local CanEditProductName = canEditProductName(ApplyProductOverridesResult)
		local TrimResult = if CanEditProductName then trim(EditName) else nil
		local ValidateProductEditResult, ValidateProductEditResult2 = validateProductEdit(ApplyProductOverridesResult, TrimResult, EditDescription, EditPrice, UseMonetizationLocalizationResult)
		
		if ValidateProductEditResult == nil then
			local Current = {}
			UseRefResult1.current = Current
			SetProductEditErrorFunction(nil)
			SetIsProductEditPendingFunction(true)
			ResolveProductEditSubmitResult({
				name = TrimResult,
				description = EditDescription,
				priceInRobux = ValidateProductEditResult2
			}):andThen(function(Result)
				-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), Tbl (copy), UseMemoResult (upval), SendBuildExperienceEventModule (upval), applyProductEditResult (upval), ApplyProductOverridesResult (copy), TrimResult (copy), EditDescription (upval), ValidateProductEditResult2 (copy), FFlagBuildExperienceMonetizationMultiKindModule (upval), Callback (upval), UseStateResult2_1 (upval), UseStateResult2_3 (upval), SetProductSaleStatusErrorFunction (upval), SetProductEditErrorFunction (upval), UseMonetizationLocalizationResult (upval), SelectedProductIdRef (upval), UseStateResult2 (upval), sendMonetizationEvent (upval), productIdentity (upval)
				if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
				local Copy = table.clone(Tbl)
				Copy.action = "product_details"
				sendMonetizationEvent("MONETIZATION_PRODUCT_UPDATE_SUCCESS", UseMemoResult, Copy)
				local ApplyProductEditResultResult, ApplyProductEditResultResult2 = applyProductEditResult(ApplyProductOverridesResult, Result, TrimResult, EditDescription, ValidateProductEditResult2)
				
				if FFlagBuildExperienceMonetizationMultiKindModule then
					local Str = "details"
					Callback(function(Tbl)
						-- upvalues: ApplyProductEditResultResult (copy), Str (copy)
						local v5 = productIdentity(ApplyProductEditResultResult)
						local Copy1 = table.clone(Tbl[v5] or {})
						Copy1[Str] = ApplyProductEditResultResult
						local Copy11 = table.clone(Tbl)
						Copy11[v5] = Copy1
						
						return Copy11
					end)
				else
					UseStateResult2_1(ApplyProductEditResultResult)
				end
				UseStateResult2_3(false)
				SetProductSaleStatusErrorFunction(false)
				
				if ApplyProductEditResultResult2 then
					SetProductEditErrorFunction(UseMonetizationLocalizationResult.moderationError)
					
					return
				end
				if not FFlagBuildExperienceMonetizationMultiKindModule or SelectedProductIdRef.current == productIdentity(ApplyProductOverridesResult) then
					UseStateResult2("detail")
				end
			end):catch(function(Err)
				-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), ApplyProductOverridesResult (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), FormatErrorModule (upval), Tbl (copy), UseMemoResult (upval), SendBuildExperienceEventModule (upval), SetProductEditErrorFunction (upval), UseMonetizationLocalizationResult (upval), sendMonetizationEvent (upval)
				if UseRefResult.current ~= UseMemoResult1 or UseRefResult1.current ~= Current then return end
				if FFlagBuildExperienceMonetizationNativeUIModule then
					warn(`[{ApplyProductOverridesResult.productKind or "DeveloperProduct"}] action=product_details productId={ApplyProductOverridesResult.id} failed={string.sub(string.gsub(FormatErrorModule(Err), "[\r\n]+", " "), 1, 200)}`)
				end
				local Copy = table.clone(Tbl)
				Copy.action = "product_details"
				sendMonetizationEvent("MONETIZATION_PRODUCT_UPDATE_FAILURE", UseMemoResult, Copy)
				SetProductEditErrorFunction(UseMonetizationLocalizationResult.updateError)
			end):finally(function()
				-- upvalues: UseRefResult (upval), UseMemoResult1 (upval), UseRefResult1 (upval), Current (copy), SetIsProductEditPendingFunction (upval)
				if UseRefResult.current == UseMemoResult1 and UseRefResult1.current == Current then
					UseRefResult1.current = nil
					SetIsProductEditPendingFunction(false)
				end
			end)
		else
			SetProductEditErrorFunction(ValidateProductEditResult)
		end
	end, {
		NoFFlagBuildExperienceMonetizationMultiKindModule, EditDescription, EditName,
		EditPrice, IsProductEditPending,
		UseMonetizationLocalizationResult.descriptionLengthError,
		UseMonetizationLocalizationResult.moderationError,
		UseMonetizationLocalizationResult.nameLengthError,
		UseMonetizationLocalizationResult.nameRequiredError,
		UseMonetizationLocalizationResult.priceError,
		UseMonetizationLocalizationResult.updateError, p3.onUpdateProduct,
		OnUpdateProductKind, ApplyProductOverridesResult,
		SetIsProductEditPendingFunction, SetProductEditErrorFunction,
		SetProductSaleStatusErrorFunction, UseMemoResult, UseMemoResult1
	})
	local OnComposerActivated = p3.onComposerActivated or p3.onClose
	local IsCanEditOnBuild = p3.canEditOnBuild ~= false
	local IsPermissionCanMonetize: boolean = if FFlagBuildCheckGamePermissionsModule and p3.permissionLoadStatus ~= nil then p3.permissionLoadStatus == "Ready" and p3.permissionCanMonetize == true else NoFFlagBuildExperienceMonetizationMultiKindModule
	local ChatActions = nil
	local v5 = nil
	
	if FFlagBuildExperienceDeveloperProductContextModule then
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding("")
		local UseRefResult2 = ReactModule.useRef(nil)
		v5 = UseOnScreenKeyboardHeightModule()
		ReactModule.useEffect(function()
			-- upvalues: UseBindingResult2 (copy)
			UseBindingResult2("")
		end, {
			p3.universeId or 0,
			p3.sessionId or "",
			if ApplyProductOverridesResult == nil then "" else ApplyProductOverridesResult.id,
			UseBindingResult2
		})
		local UseResult11 = ReactModule.useCallback(function(): boolean
			-- upvalues: UseBindingResult (copy), UseStateResult (copy), ApplyProductOverridesResult (copy), p3 (copy), GetBuildPromptDraftStoreModule (upval), productResourceUrl (upval), UseBindingResult2 (copy), UseRefResult2 (copy), OnComposerActivated (copy), trim (upval)
			local TrimResult: string = trim(UseBindingResult:getValue())
			
			if TrimResult == "" or UseStateResult ~= "detail" or ApplyProductOverridesResult == nil or p3.universeId == nil then
				return false
			end
			GetBuildPromptDraftStoreModule().queueDraft({
				autoSend = true,
				universeId = p3.universeId,
				sessionId = p3.sessionId,
				text = TrimResult,
				resourceAttachments = {
					{
						type = "resource_link",
						mimeType = "application/json",
						name = ApplyProductOverridesResult.name,
						uri = productResourceUrl(p3.universeId, ApplyProductOverridesResult)
					}
				}
			})
			UseBindingResult2("")
			
			if UseRefResult2.current ~= nil then
				UseRefResult2.current.releaseFocus()
			end
			OnComposerActivated()
			
			return true
		end, {
			UseBindingResult, OnComposerActivated, UseStateResult, p3.sessionId,
			p3.universeId, ApplyProductOverridesResult, UseBindingResult2
		})
		local UseDictationTelemetryGranularityModuleResult = if FFlagBuildExperienceComposerDictationModule then UseDictationTelemetryGranularityModule(p3.universeId, p3.placeId, p3.sessionId) else nil
		ChatActions = if UseStateResult == "detail" and ApplyProductOverridesResult ~= nil and ((canManageProduct(ApplyProductOverridesResult) or canDescribeKindProduct(ApplyProductOverridesResult)) and p3.universeId ~= nil) then {
			isAssistantResponding = false,
			canSendWhileResponding = false,
			allowImageAttachments = false,
			tracksExternalText = true,
			composerText = UseBindingResult,
			onComposerChanged = if FFlagBuildChatLimitAndroidComposerTextModule then function(p5)
				-- upvalues: UseBindingResult2 (copy), LimitComposerTextModule (upval)
				UseBindingResult2(LimitComposerTextModule(p5))
			end else UseBindingResult2,
			placeholder = UseMonetizationLocalizationResult.composerPlaceholder,
			textBoxRef = UseRefResult2,
			isSingleLine = if FFlagBuildExperienceSingleLineComposerModule then true else nil,
			onSend = UseResult11,
			onStop = function() end,
			isReadOnly = not IsCanEditOnBuild,
			dictationSurface = if FFlagBuildExperienceComposerDictationModule then "monetization_detail" else nil,
			getDictationTelemetryGranularity = UseDictationTelemetryGranularityModuleResult,
			isDictationSurfaceVisible = p3.isDictationSurfaceVisible
		} else nil
	end
	local UseResult12 = ReactModule.useCallback(function()
		-- upvalues: IsPermissionCanMonetize (ref), UseMemoResult (copy), SendBuildExperienceEventModule (upval), p3 (copy), GetBuildPromptDraftStoreModule (upval), UseMonetizationLocalizationResult (copy), OnComposerActivated (copy)
		if not IsPermissionCanMonetize then return end
		SendBuildExperienceEventModule("MONETIZATION_CREATE_CLICK", UseMemoResult)
		
		if p3.onCreateProduct == nil then
			GetBuildPromptDraftStoreModule().queueDraft({
				universeId = p3.universeId,
				sessionId = p3.sessionId,
				text = UseMonetizationLocalizationResult.createProductPrompt
			})
			OnComposerActivated()
		else
			p3.onCreateProduct()
		end
	end, {
		OnComposerActivated, UseMonetizationLocalizationResult.createProductPrompt,
		IsPermissionCanMonetize, p3.onCreateProduct, p3.sessionId, p3.universeId,
		UseMemoResult
	})
	local UseResult13 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), SendBuildExperienceEventModule (upval), p3 (copy)
		SendBuildExperienceEventModule("MONETIZATION_RETRY_CLICK", UseMemoResult)
		
		if p3.onRetryCatalog ~= nil then
			p3.onRetryCatalog()
		end
	end, { p3.onRetryCatalog, UseMemoResult })
	local UseResult14 = if FFlagBuildExperienceMonetizationMultiKindModule then ReactModule.useCallback(function(p5)
		-- upvalues: UseMemoResult (copy), SendBuildExperienceEventModule (upval), p3 (copy), sendMonetizationEvent (upval)
		local Data = { catalogKind = tostring(p5) }
		sendMonetizationEvent("MONETIZATION_RETRY_CLICK", UseMemoResult, Data)
		if p3.onRetryCatalogSource ~= nil then
			p3.onRetryCatalogSource(p5)
		end
	end, { p3.onRetryCatalogSource, UseMemoResult }) else nil
	local ProductKindCapabilitiesModule = if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil
	local PriceInRobux = if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.priceInRobux
	local RegionalPricingViewState = getRegionalPricingViewState(p3, ApplyProductOverridesResult, NoFFlagBuildExperienceMonetizationMultiKindModule, UseStateResult4, UseMonetizationLocalizationResult)
	local KindEditState = getKindEditState(ApplyProductOverridesResult, NoFFlagBuildExperienceMonetizationMultiKindModule, p3)
	local Data2 = {
		mode = UseStateResult,
		keyboardHeight = if FFlagBuildExperienceDeveloperProductContextModule then if UseStateResult == "detail" then v5 else 0 else nil,
		chatActions = ChatActions,
		products = Products,
		catalogSources = p3.catalogSources,
		showOptions = FFlagBuildExperienceMonetizationNativeUIModule and p3.showOptions == true,
		optionsLoadStatus = UseOptionsStateResult.loadStatus,
		canMonetize = UseOptionsStateResult.canMonetize,
		canCreateProduct = IsPermissionCanMonetize,
		canChangeManagedPricing = UseOptionsStateResult.canChangeManagedPricing,
		managedPricingState = UseOptionsStateResult.managedPricingState,
		managedPricingSupportingText = UseOptionsStateResult.managedPricingSupportingText,
		shopButtonEnabled = UseOptionsStateResult.shopButtonEnabled,
		isOptionsManagedPricingPending = UseOptionsStateResult.isManagedPricingPending,
		isShopButtonPending = UseOptionsStateResult.isShopButtonPending,
		managedPricingError = UseOptionsStateResult.managedPricingError,
		shopButtonError = UseOptionsStateResult.shopButtonError,
		showManagedPricingAcknowledgement = UseOptionsStateResult.showAcknowledgement,
		disableDialogPortal = p3.disableDialogPortal,
		selectedProduct = ApplyProductOverridesResult
	}
	local IsProductDisabled = true
	
	if p3.isProductDisabled ~= true then
		local CanManageProduct: boolean = canManageProduct(ApplyProductOverridesResult)
		IsProductDisabled = if CanManageProduct then isProductMutationDisabled(ApplyProductOverridesResult) else (if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil) ~= nil and isProductMutationDisabled(ApplyProductOverridesResult)
	end
	Data2.isProductDisabled = IsProductDisabled
	Data2.isProductManagedPricingPending = UseStateResult3
	Data2.isProductSaleStatusPending = IsProductSaleStatusPending
	Data2.isProductEditPending = IsProductEditPending
	Data2.canUpdateProductManagedPricing = RegionalPricingViewState.canUpdate
	Data2.canManageProduct = FFlagBuildExperienceMonetizationProductEditingModule and (ApplyProductOverridesResult ~= nil and ((if ApplyProductOverridesResult.productKind == nil then ApplyProductOverridesResult.canManage ~= false else ApplyProductOverridesResult.productKind == "DeveloperProduct" and ApplyProductOverridesResult.canManage ~= false) and (NoFFlagBuildExperienceMonetizationMultiKindModule and (p3.onUpdateProductSaleStatus ~= nil and p3.onUpdateProduct ~= nil))))
	Data2.canChangeKindManagedPricing = RegionalPricingViewState.canChangeKind
	Data2.canEditKindProduct = KindEditState.canEdit
	Data2.canEditName = KindEditState.canEditName
	Data2.canEditPrice = KindEditState.canEditPrice
	Data2.canChangeSaleStatus = if FFlagBuildExperienceMonetizationManageKindsModule then NoFFlagBuildExperienceMonetizationMultiKindModule and ((if FFlagBuildExperienceMonetizationManageKindsModule then GetProductKindCapabilitiesModule(if ApplyProductOverridesResult == nil then nil else ApplyProductOverridesResult.productKind) else nil) ~= nil and p3.onUpdateProductKindSaleStatus ~= nil) else nil
	Data2.productManagedPricingError = UseStateResult4
	Data2.productManagedPricingErrorLabel = RegionalPricingViewState.errorLabel
	Data2.productSaleStatusError = ProductSaleStatusError ~= false
	Data2.productSaleStatusErrorLabel = if FFlagBuildExperienceMonetizationManageKindsModule and ProductSaleStatusError and ProductKindCapabilitiesModule ~= nil then if ProductKindCapabilitiesModule.priceRequiredForSale and PriceInRobux == nil then UseMonetizationLocalizationResult.kindPriceRequiredForSale else UseMonetizationLocalizationResult.updateError else nil
	Data2.productEditError = ProductEditError
	Data2.editName = EditName
	Data2.editDescription = EditDescription
	Data2.editPrice = EditPrice
	Data2.catalogStatus = p3.catalogStatus or "Ready"
	Data2.emptyTitle = UseMonetizationLocalizationResult.emptyTitle
	Data2.emptyDescription = UseMonetizationLocalizationResult.emptyDescription
	Data2.onClose = UseResult
	Data2.onOpenCreate = UseResult12
	Data2.onOpenOptions = UseResult2
	Data2.onManagedPricingChanged = UseOptionsStateResult.onManagedPricingChanged
	Data2.onShopButtonChanged = UseOptionsStateResult.onShopButtonChanged
	Data2.onConfirmManagedPricing = UseOptionsStateResult.onConfirmManagedPricing
	Data2.onCancelManagedPricing = UseOptionsStateResult.onCancelManagedPricing
	Data2.onRetryOptions = UseOptionsStateResult.onRetry
	Data2.onProductActivated = UseResult1
	Data2.onProductManagedPricingChanged = UseResult3
	Data2.onProductSaleStatusChanged = UseResult4
	Data2.onOpenProductEdit = UseResult5
	Data2.onEditNameChanged = UseResult6
	Data2.onEditDescriptionChanged = UseResult7
	Data2.onEditPriceChanged = UseResult8
	Data2.onCancelProductEdit = UseResult9
	Data2.onSaveProductEdit = UseResult10
	Data2.onRetryCatalog = UseResult13
	Data2.onRetryCatalogSource = UseResult14
	Data2.labels = {
		title = UseMonetizationLocalizationResult.title,
		options = UseOptionsStateResult.labels.options,
		pricingOptions = UseOptionsStateResult.labels.pricingOptions,
		pricingOptionsDescription = UseOptionsStateResult.labels.pricingOptionsDescription,
		managedPricing = UseOptionsStateResult.labels.managedPricing,
		managedPricingDescription = UseOptionsStateResult.labels.managedPricingDescription,
		shopUI = UseOptionsStateResult.labels.shopUI,
		shopButton = UseOptionsStateResult.labels.shopButton,
		shopButtonDescription = UseOptionsStateResult.labels.shopButtonDescription,
		optionsLoadError = UseOptionsStateResult.labels.optionsLoadError,
		permissionDenied = UseOptionsStateResult.labels.permissionDenied,
		mixed = UseOptionsStateResult.labels.mixed,
		unavailable = UseOptionsStateResult.labels.unavailable,
		noEligibleProducts = UseOptionsStateResult.labels.noEligibleProducts,
		optionsUpdateError = UseOptionsStateResult.labels.optionsUpdateError,
		partialUpdateError = UseOptionsStateResult.labels.partialUpdateError,
		acknowledgementTitle = UseOptionsStateResult.labels.acknowledgementTitle,
		acknowledgementDescription = UseOptionsStateResult.labels.acknowledgementDescription,
		agree = UseOptionsStateResult.labels.agree,
		emptyCreateProduct = UseMonetizationLocalizationResult.emptyCreateProduct,
		pricing = UseMonetizationLocalizationResult.pricing,
		regionalPricing = UseMonetizationLocalizationResult.regionalPricing,
		loading = UseMonetizationLocalizationResult.loading,
		loadErrorTitle = UseMonetizationLocalizationResult.loadErrorTitle,
		loadErrorDescription = UseMonetizationLocalizationResult.loadErrorDescription,
		retry = UseMonetizationLocalizationResult.retry,
		updateError = UseMonetizationLocalizationResult.updateError,
		availableForPurchase = UseMonetizationLocalizationResult.availableForPurchase,
		edit = UseMonetizationLocalizationResult.edit,
		editProduct = UseMonetizationLocalizationResult.editProduct,
		name = UseMonetizationLocalizationResult.name,
		description = UseMonetizationLocalizationResult.description,
		price = UseMonetizationLocalizationResult.price,
		priceError = UseMonetizationLocalizationResult.priceError,
		priceRequiredForSale = UseMonetizationLocalizationResult.priceRequiredForSale,
		cancel = UseMonetizationLocalizationResult.cancel,
		save = UseMonetizationLocalizationResult.save
	}
	
	return Data2
end