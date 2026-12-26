-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration.DeveloperProduct)
local DeveloperSubscriptionModule = require(Parent.DataHydration.DeveloperSubscription)
local GamePassConfigModule = require(Parent.DataHydration.GamePassConfig)
local GamePermissionsModule = require(Parent.DataHydration.GamePermissions)
local _ = require(Parent.DataHydration.MonetizationOptions)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local LocalizationModule = require(Parent.Localization)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateManageDevProductStoreModule = require(BuildExperience.Chat.createManageDevProductStore)
local CreateManageMonetizationOptionsStoreModule = require(BuildExperience.Chat.createManageMonetizationOptionsStore)
local MonetizationPageViewModule = require(script.Parent.MonetizationPageView)
local GetProductKindCapabilitiesModule = require(script.Parent.getProductKindCapabilities)
local MapDeveloperProductsToMonetizationProductsModule = require(script.Parent.mapDeveloperProductsToMonetizationProducts)
local MapMonetizationCatalogModule = require(script.Parent.mapMonetizationCatalog)
local UseMonetizationPageViewModelModule = require(script.Parent.useMonetizationPageViewModel)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationMultiKindModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceMonetizationProductEditingModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationProductEditing)
local FFlagBuildExperienceMonetizationManageKindsModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationManageKinds)
local FFlagBuildExperienceMonetizationKindRegionalPricingModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)
local FFlagBuildExperienceDevProductModerationReadbackModule = require(BuildExperience.Flags.FFlagBuildExperienceDevProductModerationReadback)
local FFlagBuildExperienceManageDevProductModule1 = FFlagBuildExperienceManageDevProductModule or FFlagBuildExperienceMonetizationNativeUIModule

local function normalizeSourceStatus(UseSignalStateResult, IsIsIncomplete): string --[[ Line: 93 | Recovered 3 calls inlined by the compiler ]]
	return if IsIsIncomplete or UseSignalStateResult == "Failed" then "Failed" elseif UseSignalStateResult == "Ready" then "Ready" else "NotReady"
end

local Signal = SignalsModule.createSignal(nil)
local Signal1 = SignalsModule.createSignal(nil)
local Signal2 = SignalsModule.createSignal(nil)
local Signal3 = SignalsModule.createSignal(nil)
local Signal4 = SignalsModule.createSignal(nil)
local Signal5 = SignalsModule.createSignal(nil)
local Signal6 = SignalsModule.createSignal(nil)
local Ready = SignalsModule.createSignal("Ready")
local NotReady = SignalsModule.createSignal("NotReady")
local Computed = SignalsModule.createComputed(function()
	-- upvalues: CreateManageDevProductStoreModule (copy)
	return CreateManageDevProductStoreModule()
end)
local Computed1 = SignalsModule.createComputed(function()
	-- upvalues: CreateManageMonetizationOptionsStoreModule (copy)
	return CreateManageMonetizationOptionsStoreModule()
end)

local function combineCatalogStatus(List): string
	local Str = "Ready"
	
	for _, Value in List do
		if Value.status == "Failed" then
			return "Failed"
		elseif Value.status ~= "Ready" then
			Str = "NotReady"
		end
	end
	return Str
end

local function useMixedCatalog(p1, p2, UseSignalStateResult, UseSignalStateResult1, ProductLocalizationKeys, p3)
	-- upvalues: SignalsReactModule (copy), GamePassConfigModule (copy), DeveloperSubscriptionModule (copy), ReactModule (copy), Signal1 (copy), Ready (copy), Signal2 (copy), SendBuildExperienceEventModule (copy), GetProductKindCapabilitiesModule (copy), PromiseModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy), normalizeSourceStatus (copy)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(GamePassConfigModule.getGamePassConfigStore)
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(DeveloperSubscriptionModule.getDeveloperSubscriptionStore)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(UseSignalStateResult2.getAccountResetGeneration)
	local UseSignalStateResult5 = SignalsReactModule.useSignalState(UseSignalStateResult3.getAccountResetGeneration)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseSignalStateResult2 (copy)
		if p1.products == nil and p1.universeId ~= nil then
			return UseSignalStateResult2.fetchGamePasses(p1.universeId)
		else
			return nil
		end
	end, {
		UseSignalStateResult4,
		UseSignalStateResult2,
		p1.products ~= nil,
		p1.universeId or 0
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseSignalStateResult3 (copy)
		if p1.products == nil and p1.universeId ~= nil then
			return UseSignalStateResult3.fetchSubscriptions(p1.universeId)
		else
			return nil
		end
	end, {
		p1.products ~= nil,
		p1.universeId or 0,
		UseSignalStateResult5,
		UseSignalStateResult3
	})
	local UseSignalStateResult6 = SignalsReactModule.useSignalState(if UseMemoResult == nil then Signal1 else UseMemoResult.data)
	local UseSignalStateResult7 = SignalsReactModule.useSignalState(if UseMemoResult == nil then Ready else UseMemoResult.status)
	local UseSignalStateResult8 = SignalsReactModule.useSignalState(if UseMemoResult1 == nil then Signal2 else UseMemoResult1.data)
	local UseSignalStateResult9 = SignalsReactModule.useSignalState(if UseMemoResult1 == nil then Ready else UseMemoResult1.status)
	local HasNextPageToken: boolean = UseSignalStateResult ~= nil and UseSignalStateResult.nextPageToken ~= nil
	local IsIsIncomplete: boolean = UseSignalStateResult6 ~= nil and UseSignalStateResult6.isIncomplete == true
	local IsIsIncomplete1: boolean = UseSignalStateResult8 ~= nil and UseSignalStateResult8.isIncomplete == true
	local NormalizeSourceStatusResult: string = normalizeSourceStatus(UseSignalStateResult1, HasNextPageToken)
	local NormalizeSourceStatusResult1: string = normalizeSourceStatus(UseSignalStateResult7, IsIsIncomplete)
	local NormalizeSourceStatusResult2: string = normalizeSourceStatus(UseSignalStateResult9, IsIsIncomplete1)
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ProductLocalizationKeys (copy), NormalizeSourceStatusResult1 (copy), UseSignalStateResult6 (copy), IsIsIncomplete (copy), NormalizeSourceStatusResult (copy), UseSignalStateResult (copy), HasNextPageToken (copy), NormalizeSourceStatusResult2 (copy), UseSignalStateResult8 (copy), IsIsIncomplete1 (copy)
		return if p1.products == nil then {
			{
				kind = "GamePass",
				label = ProductLocalizationKeys.gamePassSection,
				status = NormalizeSourceStatusResult1,
				hasCachedProducts = UseSignalStateResult6 ~= nil and #UseSignalStateResult6.gamePasses > 0,
				isIncomplete = IsIsIncomplete
			},
			{
				kind = "DeveloperProduct",
				label = ProductLocalizationKeys.productSection,
				status = NormalizeSourceStatusResult,
				hasCachedProducts = UseSignalStateResult ~= nil and #UseSignalStateResult.developerProducts > 0,
				isIncomplete = HasNextPageToken
			},
			{
				kind = "Subscription",
				label = ProductLocalizationKeys.subscriptionSection,
				status = NormalizeSourceStatusResult2,
				hasCachedProducts = UseSignalStateResult8 ~= nil and #UseSignalStateResult8.developerSubscriptions > 0,
				isIncomplete = IsIsIncomplete1
			}
		} else {}
	end, {
		NormalizeSourceStatusResult, NormalizeSourceStatusResult1,
		if UseSignalStateResult == nil then 0 else #UseSignalStateResult.developerProducts,
		if UseSignalStateResult6 == nil then 0 else #UseSignalStateResult6.gamePasses,
		if UseSignalStateResult8 == nil then 0 else #UseSignalStateResult8.developerSubscriptions,
		HasNextPageToken, IsIsIncomplete, IsIsIncomplete1,
		ProductLocalizationKeys.gamePassSection,
		ProductLocalizationKeys.productSection,
		ProductLocalizationKeys.subscriptionSection, p1.products ~= nil,
		NormalizeSourceStatusResult2
	})
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), UseRefResult (copy), UseMemoResult2 (copy), SendBuildExperienceEventModule (upval)
		if UseRefResult1.current ~= p1.universeId then
			UseRefResult1.current = p1.universeId
			table.clear(UseRefResult.current)
		end
		for _, Value in UseMemoResult2 do
			if Value.status == "NotReady" then
				UseRefResult.current[Value.kind] = nil
			elseif UseRefResult.current[Value.kind] ~= Value.status then
				UseRefResult.current[Value.kind] = Value.status
				SendBuildExperienceEventModule(if Value.status == "Ready" then "MONETIZATION_CATALOG_LOAD_SUCCESS" else "MONETIZATION_CATALOG_LOAD_FAILURE", {
					universeId = p1.universeId,
					placeId = p1.placeId,
					conversationId = p1.sessionId
				}, {
					catalogKind = tostring(Value.kind),
					hasCachedProducts = tostring(Value.hasCachedProducts),
					isIncomplete = tostring(Value.isIncomplete)
				})
			end
		end
	end, { UseMemoResult2, p1.placeId, p1.sessionId, p1.universeId })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), p2 (copy), UseSignalStateResult2 (copy), UseSignalStateResult3 (copy)
		if p1.products == nil and p1.universeId ~= nil then
			p2.fetchProducts(p1.universeId)
			UseSignalStateResult2.fetchGamePasses(p1.universeId)
			UseSignalStateResult3.fetchSubscriptions(p1.universeId)
		end
	end, {
		p2,
		UseSignalStateResult2,
		p1.products,
		p1.universeId,
		UseSignalStateResult3
	})
	local UseResult1 = ReactModule.useCallback(function(p4)
		-- upvalues: p1 (copy), p2 (copy), UseSignalStateResult2 (copy), UseSignalStateResult3 (copy)
		if p1.products ~= nil or p1.universeId == nil then return end
		if p4 == "DeveloperProduct" then
			p2.fetchProducts(p1.universeId)
			
			return
		end
		if p4 == "GamePass" then
			UseSignalStateResult2.fetchGamePasses(p1.universeId)
			
			return
		end
		if p4 == "Subscription" then
			UseSignalStateResult3.fetchSubscriptions(p1.universeId)
		end
	end, {
		p2,
		UseSignalStateResult2,
		p1.products,
		p1.universeId,
		UseSignalStateResult3
	})
	local UseResult2 = ReactModule.useCallback(function(p4, p5, p6)
		-- upvalues: p1 (copy), GetProductKindCapabilitiesModule (upval), PromiseModule (upval), UseSignalStateResult2 (copy), p3 (copy), UseSignalStateResult3 (copy)
		local UniverseId = p1.universeId
		local ProductKindCapabilitiesModule = GetProductKindCapabilitiesModule(p4)
		
		if UniverseId == nil or ProductKindCapabilitiesModule == nil then
			return PromiseModule.reject("This product cannot be changed from here")
		elseif p4 == "GamePass" then
			local Number: number? = tonumber(p5)
			
			if Number == nil then
				return PromiseModule.reject("This product cannot be changed from here")
			elseif p6.isForSale == nil then
				local function write()
					-- upvalues: UseSignalStateResult2 (upval), UniverseId (copy), Number (copy), p6 (copy)
					return UseSignalStateResult2.update(UniverseId, Number, { isManagedPricingEnabled = p6.isManagedPricingEnabled })
				end
				
				return if p6.isManagedPricingEnabled == true then p3.ensureManagedPricingAccepted(UniverseId):andThen(write) else UseSignalStateResult2.update(UniverseId, Number, { isManagedPricingEnabled = p6.isManagedPricingEnabled })
			else
				return if p6.isForSale then UseSignalStateResult2.activate(UniverseId, Number) else UseSignalStateResult2.deactivate(UniverseId, Number)
			end
		elseif p6.isForSale == nil then
			return PromiseModule.reject("This product cannot be changed from here")
		else
			return if p6.isForSale then UseSignalStateResult3.activate(UniverseId, p5) else UseSignalStateResult3.deactivate(UniverseId, p5, false)
		end
	end, {
		UseSignalStateResult2,
		p3,
		p1.universeId or 0,
		UseSignalStateResult3
	})
	local UseResult3 = if FFlagBuildExperienceMonetizationManageKindsModule then ReactModule.useCallback(function(p4, p5, p6)
		-- upvalues: p1 (copy), PromiseModule (upval), UseSignalStateResult2 (copy), UseSignalStateResult3 (copy), DeveloperSubscriptionModule (upval)
		local UniverseId = p1.universeId
		
		if UniverseId == nil then
			return PromiseModule.reject("This product cannot be changed from here")
		elseif p4 == "GamePass" then
			local Number: number? = tonumber(p5)
			
			if Number == nil then
				return PromiseModule.reject("This product cannot be changed from here")
			else
				return UseSignalStateResult2.update(UniverseId, Number, {
					name = p6.name,
					description = p6.description,
					priceInRobux = p6.priceInRobux
				}, { acceptModeratedText = true })
			end
		elseif p4 == "Subscription" then
			return UseSignalStateResult3.update(UniverseId, p5, { description = p6.description }, { acceptModeratedText = true }):andThen(function(Result)
				-- upvalues: DeveloperSubscriptionModule (upval)
				return {
					name = Result.name,
					description = Result.description,
					priceInformation = if Result.currencyType == DeveloperSubscriptionModule.CurrencyType.Robux then { defaultPriceInRobux = Result.priceInRobux } else nil
				}
			end)
		else
			return PromiseModule.reject("This product cannot be changed from here")
		end
	end, {
		UseSignalStateResult2,
		p1.universeId or 0,
		UseSignalStateResult3
	}) else nil
	local OnUpdateSaleStatus = nil
	local OnUpdateManagedPricing = nil
	
	if FFlagBuildExperienceMonetizationManageKindsModule then
		OnUpdateSaleStatus = ReactModule.useCallback(function(p4, p5, IsForSale)
			-- upvalues: UseResult2 (copy)
			return UseResult2(p4, p5, { isForSale = IsForSale })
		end, { UseResult2 })
	end
	if FFlagBuildExperienceMonetizationKindRegionalPricingModule then
		OnUpdateManagedPricing = ReactModule.useCallback(function(p4, p5, IsManagedPricingEnabled)
			-- upvalues: UseResult2 (copy)
			return UseResult2(p4, p5, { isManagedPricingEnabled = IsManagedPricingEnabled })
		end, { UseResult2 })
	end
	local Data = {
		gamePassCatalog = UseSignalStateResult6,
		subscriptionCatalog = UseSignalStateResult8,
		catalogSources = UseMemoResult2
	}
	local Str = "Ready"
	local Status = nil
	
	for _, Value in UseMemoResult2 do
		if Value.status == "Failed" then
			Status = "Failed"
			Data.status = Status
			Data.onRetryAll = UseResult
			Data.onRetrySource = UseResult1
			Data.onUpdateSaleStatus = OnUpdateSaleStatus
			Data.onUpdateManagedPricing = OnUpdateManagedPricing
			Data.onUpdateProductDetails = UseResult3
			
			return Data
		elseif Value.status ~= "Ready" then
			Str = "NotReady"
		end
	end
	Status = Str
	Data.status = Status
	Data.onRetryAll = UseResult
	Data.onRetrySource = UseResult1
	Data.onUpdateSaleStatus = OnUpdateSaleStatus
	Data.onUpdateManagedPricing = OnUpdateManagedPricing
	Data.onUpdateProductDetails = UseResult3
	
	return Data
end

local function getProductLocalizationKeys()
	-- upvalues: LocalizationStringsModule (copy), FFlagBuildExperienceMonetizationMultiKindModule (copy)
	return {
		priceUnavailable = LocalizationStringsModule.MONETIZATION_PRICE_UNAVAILABLE,
		productType = LocalizationStringsModule.AGENT_DEV_PRODUCT_TITLE,
		productSection = if FFlagBuildExperienceMonetizationMultiKindModule then LocalizationStringsModule.MONETIZATION_DEVELOPER_PRODUCTS else nil,
		gamePassType = if FFlagBuildExperienceMonetizationMultiKindModule then LocalizationStringsModule.MONETIZATION_GAME_PASS else nil,
		gamePassSection = if FFlagBuildExperienceMonetizationMultiKindModule then LocalizationStringsModule.MONETIZATION_PASSES else nil,
		subscriptionType = if FFlagBuildExperienceMonetizationMultiKindModule then LocalizationStringsModule.AGENT_SUBSCRIPTION_TITLE else nil,
		subscriptionSection = if FFlagBuildExperienceMonetizationMultiKindModule then LocalizationStringsModule.MONETIZATION_SUBSCRIPTIONS else nil,
		onSale = LocalizationStringsModule.MONETIZATION_ON_SALE,
		offSale = LocalizationStringsModule.MONETIZATION_OFF_SALE
	}
end

local function useResultState(p4, p5)
	-- upvalues: SignalsReactModule (copy), NotReady (copy)
	return SignalsReactModule.useSignalState(if p4 == nil then p5 else p4.data), (SignalsReactModule.useSignalState(if p4 == nil then NotReady else p4.status))
end

return function(Tbl)
	-- upvalues: ReactModule (copy), LocalizationModule (copy), getProductLocalizationKeys (copy), Computed (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), Computed1 (copy), SignalsReactModule (copy), UniverseConfigurationModule (copy), Signal3 (copy), NotReady (copy), FFlagBuildCheckGamePermissionsModule (copy), GamePermissionsModule (copy), SignalsModule (copy), Signal4 (copy), Signal5 (copy), Signal6 (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceMonetizationMultiKindModule (copy), FFlagBuildExperienceManageDevProductModule1 (copy), Signal (copy), Ready (copy), useMixedCatalog (copy), LocalizationStringsModule (copy), MapMonetizationCatalogModule (copy), MapDeveloperProductsToMonetizationProductsModule (copy), FFlagBuildExperienceDevProductModerationReadbackModule (copy), PromiseModule (copy), UseGamePermissionsModule (copy), FFlagBuildExperienceMonetizationProductEditingModule (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy), UseMonetizationPageViewModelModule (copy), MonetizationPageViewModule (copy)
	local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
	local UseLocalizationResult = LocalizationModule.Hooks.useLocalization((getProductLocalizationKeys()))
	local ComputedResult = Computed()
	local v1 = nil
	local UseSignalStateResult = nil
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		v1 = Computed1()
		UseSignalStateResult = SignalsReactModule.useSignalState(UniverseConfigurationModule.getUniverseConfigurationStore)
	end
	local UseMemoResult = if FFlagBuildExperienceMonetizationNativeUIModule then ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (ref), Tbl (copy)
		if UseSignalStateResult == nil or Tbl.universeId == nil then
			return nil
		else
			return UseSignalStateResult.getAndFetchSummary(Tbl.universeId)
		end
	end, { Tbl.universeId, UseSignalStateResult }) else nil
	local UseSignalStateResult1 = nil
	local UseSignalStateResult2 = "NotReady"
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		UseSignalStateResult1, UseSignalStateResult2 = SignalsReactModule.useSignalState(if UseMemoResult == nil then Signal3 else UseMemoResult.data), SignalsReactModule.useSignalState(if UseMemoResult == nil then NotReady else UseMemoResult.status)
	end
	local UseMemoResult1 = if FFlagBuildExperienceMonetizationNativeUIModule then ReactModule.useMemo(function()
		-- upvalues: Tbl (copy), FFlagBuildCheckGamePermissionsModule (upval), GamePermissionsModule (upval), SignalsModule (upval), v1 (ref), UseSignalStateResult1 (ref)
		if Tbl.universeId == nil then
			return nil
		elseif FFlagBuildCheckGamePermissionsModule then
			local AndFetchUniversePermissions = GamePermissionsModule.getGamePermissionsStore().getAndFetchUniversePermissions(Tbl.universeId)
			
			return {
				data = SignalsModule.createComputed(function(p4)
					-- upvalues: AndFetchUniversePermissions (copy)
					local DataResult = AndFetchUniversePermissions.data(p4)
					
					return if DataResult == nil then nil else { canMonetize = DataResult.canMonetize }
				end),
				status = AndFetchUniversePermissions.status
			}
		elseif v1 == nil or UseSignalStateResult1 == nil then
			return nil
		else
			return v1.getAndFetchPermission(Tbl.universeId, UseSignalStateResult1.creatorType, UseSignalStateResult1.creatorTargetId)
		end
	end, { v1, Tbl.universeId, UseSignalStateResult1 }) else nil
	local UseSignalStateResult3 = nil
	local PermissionLoadStatus = "NotReady"
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		local NotReady1 = if UseMemoResult1 == nil then NotReady else UseMemoResult1.status
		UseSignalStateResult3 = SignalsReactModule.useSignalState(if UseMemoResult1 == nil then Signal4 else UseMemoResult1.data)
		PermissionLoadStatus = UseSignalStateFunction(NotReady1)
		
		if not FFlagBuildCheckGamePermissionsModule and UseSignalStateResult2 == "Failed" then
			PermissionLoadStatus = "Failed"
		end
	end
	local UseMemoResult2 = if FFlagBuildExperienceMonetizationNativeUIModule then ReactModule.useMemo(function()
		-- upvalues: v1 (ref), Tbl (copy)
		if v1 == nil or Tbl.universeId == nil then
			return nil
		else
			return v1.getAndFetchManagedPricing(Tbl.universeId)
		end
	end, { v1, Tbl.universeId }) else nil
	local UseMemoResult11 = if FFlagBuildExperienceMonetizationNativeUIModule then ReactModule.useMemo(function()
		-- upvalues: v1 (ref), Tbl (copy)
		if v1 == nil or Tbl.universeId == nil then
			return nil
		else
			return v1.getAndFetchShops(Tbl.universeId)
		end
	end, { v1, Tbl.universeId }) else nil
	local UseSignalStateResult4 = nil
	local UseSignalStateResult5 = nil
	local ManagedPricingLoadStatus = "NotReady"
	local ShopsLoadStatus = "NotReady"
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		local UseSignalStateFunction1 = SignalsReactModule.useSignalState
		local NotReady2 = if UseMemoResult2 == nil then NotReady else UseMemoResult2.status
		UseSignalStateResult4 = SignalsReactModule.useSignalState(if UseMemoResult2 == nil then Signal5 else UseMemoResult2.data)
		ManagedPricingLoadStatus = UseSignalStateFunction1(NotReady2)
		local UseSignalStateFunction2 = SignalsReactModule.useSignalState
		local NotReady3 = if UseMemoResult11 == nil then NotReady else UseMemoResult11.status
		UseSignalStateResult5 = SignalsReactModule.useSignalState(if UseMemoResult11 == nil then Signal6 else UseMemoResult11.data)
		ShopsLoadStatus = UseSignalStateFunction2(NotReady3)
	end
	if FFlagBuildExperienceMonetizationNativeUIModule then
		local UseRefResult = ReactModule.useRef({})
		local UseRefResult1 = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: Tbl (copy), UseRefResult1 (copy), UseRefResult (copy), SendBuildExperienceEventModule (upval), PermissionLoadStatus (ref), ManagedPricingLoadStatus (ref), ShopsLoadStatus (ref)
			if Tbl.universeId == nil then return end
			if UseRefResult1.current ~= Tbl.universeId then
				UseRefResult1.current = Tbl.universeId
				table.clear(UseRefResult.current)
			end
			local function reportStatus(Resource, ManagedPricingLoadStatus)
				-- upvalues: UseRefResult (upval), SendBuildExperienceEventModule (upval), Tbl (upval)
				if ManagedPricingLoadStatus ~= "NotReady" and UseRefResult.current[Resource] ~= ManagedPricingLoadStatus then
					UseRefResult.current[Resource] = ManagedPricingLoadStatus
					SendBuildExperienceEventModule(if ManagedPricingLoadStatus == "Ready" then "MONETIZATION_OPTIONS_LOAD_SUCCESS" else "MONETIZATION_OPTIONS_LOAD_FAILURE", {
						universeId = Tbl.universeId,
						placeId = Tbl.placeId,
						conversationId = Tbl.sessionId
					}, { resource = Resource })
				end
			end
			
			reportStatus("permission", PermissionLoadStatus)
			reportStatus("managed_pricing", ManagedPricingLoadStatus)
			reportStatus("shops", ShopsLoadStatus)
		end, {
			ManagedPricingLoadStatus, PermissionLoadStatus, Tbl.placeId, Tbl.sessionId,
			Tbl.universeId, ShopsLoadStatus
		})
	end
	local IsCanMonetize: boolean = if FFlagBuildExperienceMonetizationMultiKindModule then PermissionLoadStatus == "Ready" and (UseSignalStateResult3 ~= nil and UseSignalStateResult3.canMonetize == true) else not FFlagBuildExperienceMonetizationNativeUIModule or (PermissionLoadStatus ~= "Ready" or (UseSignalStateResult3 == nil or UseSignalStateResult3.canMonetize == true))
	local UseSignalStateResult6 = if FFlagBuildExperienceMonetizationMultiKindModule then SignalsReactModule.useSignalState(ComputedResult.getAccountResetGeneration) else 0
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: Tbl (copy), FFlagBuildExperienceManageDevProductModule1 (upval), ComputedResult (copy)
		return if Tbl.products == nil and Tbl.universeId ~= nil then if FFlagBuildExperienceManageDevProductModule1 then ComputedResult.fetchProducts(Tbl.universeId) else ComputedResult.getAndFetchProducts(Tbl.universeId) else nil
	end, if FFlagBuildExperienceMonetizationMultiKindModule then {
		UseSignalStateResult6,
		ComputedResult,
		Tbl.products ~= nil,
		Tbl.universeId or 0
	} else { ComputedResult, Tbl.products ~= nil, Tbl.universeId or 0 })
	local UseSignalStateResult7 = SignalsReactModule.useSignalState(if UseMemoResult3 == nil then Signal else UseMemoResult3.data)
	local UseSignalStateResult8 = SignalsReactModule.useSignalState(if UseMemoResult3 == nil then Ready else UseMemoResult3.status)
	local UseMixedCatalogResult = if FFlagBuildExperienceMonetizationMultiKindModule then useMixedCatalog(Tbl, ComputedResult, UseSignalStateResult7, UseSignalStateResult8, {
		productSection = UseLocalizationResult.productSection,
		gamePassSection = UseLocalizationResult.gamePassSection,
		subscriptionSection = UseLocalizationResult.subscriptionSection
	}, v1) else nil
	local GamePassCatalog = if UseMixedCatalogResult == nil then nil else UseMixedCatalogResult.gamePassCatalog
	local SubscriptionCatalog = if UseMixedCatalogResult == nil then nil else UseMixedCatalogResult.subscriptionCatalog
	local UseMemoResult21 = ReactModule.useMemo(function()
		-- upvalues: Tbl (copy), UseContextResult (copy), LocalizationStringsModule (upval), FFlagBuildExperienceMonetizationMultiKindModule (upval), MapMonetizationCatalogModule (upval), UseSignalStateResult7 (copy), GamePassCatalog (copy), SubscriptionCatalog (copy), UseLocalizationResult (copy), MapDeveloperProductsToMonetizationProductsModule (upval)
		if Tbl.products ~= nil then
			return Tbl.products
		end
		local function FormatDefaultProductName(p4)
			-- upvalues: UseContextResult (upval), LocalizationStringsModule (upval)
			return UseContextResult:Format(LocalizationStringsModule.MONETIZATION_DEFAULT_PRODUCT_NAME, { PRODUCT_ID = p4 })
		end
		
		if FFlagBuildExperienceMonetizationMultiKindModule then
			return MapMonetizationCatalogModule({
				developerProducts = UseSignalStateResult7,
				gamePasses = GamePassCatalog,
				subscriptions = SubscriptionCatalog
			}, {
				formatDefaultProductName = FormatDefaultProductName,
				priceUnavailable = UseLocalizationResult.priceUnavailable,
				developerProductType = UseLocalizationResult.productType,
				gamePassType = UseLocalizationResult.gamePassType,
				subscriptionType = UseLocalizationResult.subscriptionType,
				onSale = UseLocalizationResult.onSale,
				offSale = UseLocalizationResult.offSale
			})
		else
			return MapDeveloperProductsToMonetizationProductsModule(UseSignalStateResult7, {
				formatDefaultProductName = FormatDefaultProductName,
				priceUnavailable = UseLocalizationResult.priceUnavailable,
				productType = UseLocalizationResult.productType,
				onSale = UseLocalizationResult.onSale,
				offSale = UseLocalizationResult.offSale
			})
		end
	end, {
		UseSignalStateResult7, UseLocalizationResult, UseContextResult, Tbl.products,
		GamePassCatalog, SubscriptionCatalog
	})
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: FFlagBuildExperienceMonetizationMultiKindModule (upval), UseMemoResult3 (copy), UseSignalStateResult8 (copy), UseRefResult2 (copy), SendBuildExperienceEventModule (upval), Tbl (copy)
		if FFlagBuildExperienceMonetizationMultiKindModule or UseMemoResult3 == nil then return end
		if UseSignalStateResult8 == "NotReady" then
			UseRefResult2.current = nil
			
			return
		end
		if UseRefResult2.current ~= UseSignalStateResult8 then
			UseRefResult2.current = UseSignalStateResult8
			SendBuildExperienceEventModule(if UseSignalStateResult8 == "Ready" then "MONETIZATION_CATALOG_LOAD_SUCCESS" else "MONETIZATION_CATALOG_LOAD_FAILURE", {
				universeId = Tbl.universeId,
				placeId = Tbl.placeId,
				conversationId = Tbl.sessionId
			})
		end
	end, {
		UseMemoResult3,
		UseSignalStateResult8,
		Tbl.placeId,
		Tbl.sessionId,
		Tbl.universeId
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Tbl (copy), ComputedResult (copy)
		if Tbl.products == nil and Tbl.universeId ~= nil then
			ComputedResult.fetchProducts(Tbl.universeId)
		end
	end, { ComputedResult, Tbl.products, Tbl.universeId })
	local UseResult1 = if UseMixedCatalogResult == nil then UseResult else UseMixedCatalogResult.onRetryAll
	local OnRetrySource = if UseMixedCatalogResult == nil then nil else UseMixedCatalogResult.onRetrySource
	local UseResult2 = ReactModule.useCallback(function(p4, IsManagedPricingEnabled)
		-- upvalues: ComputedResult (copy), Tbl (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), v1 (ref)
		local function v130()
			-- upvalues: ComputedResult (upval), Tbl (upval), p4 (copy), IsManagedPricingEnabled (copy)
			return ComputedResult.update(Tbl.universeId, p4, { isManagedPricingEnabled = IsManagedPricingEnabled })
		end
		
		if FFlagBuildExperienceMonetizationNativeUIModule and IsManagedPricingEnabled then
			return v1.ensureManagedPricingAccepted(Tbl.universeId):andThen(v130)
		else
			return v130()
		end
	end, { ComputedResult, v1, Tbl.universeId })
	local UseResult21 = ReactModule.useCallback(function(p4, IsForSale)
		-- upvalues: ComputedResult (copy), Tbl (copy)
		return ComputedResult.update(Tbl.universeId, p4, { isForSale = IsForSale })
	end, { ComputedResult, Tbl.universeId })
	local UseResult3 = ReactModule.useCallback(function(p4, p5)
		-- upvalues: ComputedResult (copy), Tbl (copy), FFlagBuildExperienceDevProductModerationReadbackModule (upval)
		return ComputedResult.update(Tbl.universeId, p4, p5, FFlagBuildExperienceDevProductModerationReadbackModule)
	end, { ComputedResult, Tbl.universeId })
	local UseResult4 = nil
	local UseResult5 = nil
	local UseResult6 = nil
	local UseResult7 = nil
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		UseResult4 = ReactModule.useCallback(function()
			-- upvalues: v1 (ref), Tbl (copy)
			return v1.acceptManagedPricing(Tbl.universeId)
		end, { v1, Tbl.universeId })
		UseResult5 = ReactModule.useCallback(function(p4, p5)
			-- upvalues: ComputedResult (copy), Tbl (copy), v1 (ref), PromiseModule (upval)
			local function refreshProducts()
				-- upvalues: ComputedResult (upval), Tbl (upval)
				return ComputedResult.list(Tbl.universeId):catch(function()
					return nil
				end)
			end
			
			return v1.updateDeveloperProductsManagedPricing(Tbl.universeId, p4, p5):andThen(function(Result)
				-- upvalues: ComputedResult (upval), Tbl (upval)
				return ComputedResult.list(Tbl.universeId):catch(function()
					return nil
				end):andThen(function()
					-- upvalues: Result (copy)
					return Result
				end)
			end, function(p6)
				-- upvalues: ComputedResult (upval), Tbl (upval), PromiseModule (upval)
				return ComputedResult.list(Tbl.universeId):catch(function()
					return nil
				end):andThen(function()
					-- upvalues: PromiseModule (upval), p6 (copy)
					return PromiseModule.reject(p6)
				end)
			end)
		end, { ComputedResult, v1, Tbl.universeId })
		UseResult6 = ReactModule.useCallback(function(p4)
			-- upvalues: v1 (ref), Tbl (copy)
			return v1.setShopGlobalIcon(Tbl.universeId, p4)
		end, { v1, Tbl.universeId })
		UseResult7 = ReactModule.useCallback(function()
			-- upvalues: v1 (ref), Tbl (copy), FFlagBuildCheckGamePermissionsModule (upval), GamePermissionsModule (upval), UseSignalStateResult1 (ref), UseSignalStateResult2 (ref), UseSignalStateResult (ref)
			local v2 = v1
			v2.fetchManagedPricing(Tbl.universeId)
			v2.fetchShops(Tbl.universeId)
			
			if FFlagBuildCheckGamePermissionsModule then
				GamePermissionsModule.getGamePermissionsStore().fetchUniversePermissions(Tbl.universeId)
				
				return
			end
			if UseSignalStateResult1 == nil or UseSignalStateResult2 == "Failed" then
				UseSignalStateResult.fetchSummary(Tbl.universeId)
			else
				v2.fetchPermission(Tbl.universeId, UseSignalStateResult1.creatorType, UseSignalStateResult1.creatorTargetId)
			end
		end, {
			v1,
			Tbl.universeId,
			UseSignalStateResult1,
			UseSignalStateResult2,
			UseSignalStateResult
		})
	end
	local Copy = table.clone(Tbl)
	Copy.products = UseMemoResult21
	
	if FFlagBuildCheckGamePermissionsModule then
		Copy.canEditOnBuild = UseGamePermissionsModule({ universeId = Tbl.universeId }).canEditOnBuild
	end
	Copy.showOptions = FFlagBuildExperienceMonetizationNativeUIModule and (Tbl.showOptions == true or Tbl.universeId ~= nil)
	
	if FFlagBuildExperienceMonetizationNativeUIModule and Tbl.universeId ~= nil then
		Copy.managedPricingStatus = if UseSignalStateResult4 == nil then nil else UseSignalStateResult4.status
		Copy.shops = if UseSignalStateResult5 == nil then nil else UseSignalStateResult5.shops
		Copy.permissionCanMonetize = if UseSignalStateResult3 == nil then nil else UseSignalStateResult3.canMonetize
		Copy.managedPricingLoadStatus = ManagedPricingLoadStatus
		Copy.shopsLoadStatus = ShopsLoadStatus
		Copy.permissionLoadStatus = PermissionLoadStatus
		Copy.onAcceptManagedPricing = UseResult4
		Copy.onUpdateManagedPricing = UseResult5
		Copy.onSetShopButton = UseResult6
		Copy.onRetryOptions = UseResult7
	end
	if FFlagBuildExperienceMonetizationMultiKindModule then
		Copy.catalogSources = if Tbl.products == nil then UseMixedCatalogResult.catalogSources else nil
		Copy.onRetryCatalogSource = OnRetrySource
		Copy.catalogStatus = UseMixedCatalogResult.status
	elseif UseSignalStateResult8 == "Ready" then
		Copy.catalogStatus = "Ready"
	elseif UseSignalStateResult8 == "Failed" then
		Copy.catalogStatus = "Failed"
	else
		Copy.catalogStatus = "NotReady"
	end
	Copy.onRetryCatalog = UseResult1
	Copy.onUpdateProductManagedPricing = if Tbl.universeId == nil or not IsCanMonetize then nil else UseResult2
	
	if FFlagBuildExperienceMonetizationProductEditingModule and Tbl.universeId ~= nil and IsCanMonetize then
		Copy.onUpdateProductSaleStatus = UseResult21
		Copy.onUpdateProduct = UseResult3
		
		if FFlagBuildExperienceMonetizationManageKindsModule then
			Copy.onUpdateProductKindSaleStatus = UseMixedCatalogResult.onUpdateSaleStatus
			Copy.onUpdateProductKind = UseMixedCatalogResult.onUpdateProductDetails
		end
		if FFlagBuildExperienceMonetizationKindRegionalPricingModule then
			Copy.onUpdateProductKindManagedPricing = UseMixedCatalogResult.onUpdateManagedPricing
		end
	end
	return ReactModule.createElement(MonetizationPageViewModule, (UseMonetizationPageViewModelModule(Copy)))
end