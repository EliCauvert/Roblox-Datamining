-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local HttpService = game:GetService("HttpService")
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local FFlagEnablePlusReferralTelemetryModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralTelemetry)
local Parent = RobloxSubscriptionPurchaseApp.Parent
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry
local IsRobloxSubscriptionProductFreeTrialModule = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)
local _ = require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)
local RobloxPlusSheetKindModule = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local FFlagTTOnboardingSheetModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck

return function(Event_name)
	-- upvalues: RobloxSubscriptionStoreModule (copy), FFlagTTOnboardingSheetModule (copy), IsRobloxSubscriptionProductFreeTrialModule (copy), FFlagEnablePlusReferralTelemetryModule (copy), FFlagEnablePlusReferralEntrypointTelemetry (copy), RobloxPlusSheetKindModule (copy), HttpService (copy), FFlagPlusMembershipConfigChangeCheck (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local EntryContext = GetResult.getEntryContext()
	local RobloxSubscriptionProduct = GetResult.getRobloxSubscriptionProduct()
	local PaymentSessionId = GetResult.getPaymentSessionId()
	local PurchaseUIOptions = if FFlagTTOnboardingSheetModule then GetResult.getPurchaseUIOptions() else nil
	local Id = ""
	local Type = ""
	
	if RobloxSubscriptionProduct and RobloxSubscriptionProduct.ProductKey then
		Id = RobloxSubscriptionProduct.ProductKey.Id or ""
		Type = RobloxSubscriptionProduct.ProductKey.Type or ""
	end
	local LocalizedPriceDisplayString = RobloxSubscriptionProduct and RobloxSubscriptionProduct.LocalizedPriceDisplayString or ""
	local UniverseId = (EntryContext.metadata or {}).universeId
	
	if UniverseId == nil then
		local GameId: number = game.GameId
		
		if GameId > 0 then
			UniverseId = GameId
		end
	end
	local SurfaceName = EntryContext.surfaceName
	local Context = EntryContext.context
	local ClientSessionId = EntryContext.clientSessionId
	local ClientSessionIdType = if ClientSessionId then ClientSessionId.clientSessionIdType else nil
	local ClientSessionId1 = if ClientSessionId then ClientSessionId.clientSessionId else ""
	local Data = {
		event_name = Event_name,
		client_session_id_type = if ClientSessionIdType == nil then "" else ClientSessionIdType,
		client_session_id = ClientSessionId1,
		purchase_flow_uuid = ClientSessionId1,
		product_id = Id,
		product_type = Type,
		surface_name = if SurfaceName == nil then "" else tostring(SurfaceName),
		surface_context = if Context == nil then "" else tostring(Context),
		trial_status = IsRobloxSubscriptionProductFreeTrialModule(RobloxSubscriptionProduct),
		display_price = LocalizedPriceDisplayString,
		ingest_timestamp_milliseconds = DateTime.now().UnixTimestampMillis
	}
	
	if PaymentSessionId ~= "" then
		Data.payment_session_id = PaymentSessionId
	end
	if UniverseId ~= nil then
		Data.universe_id = UniverseId
	end
	if FFlagEnablePlusReferralTelemetryModule then
		local ReferrerId: number = GetResult.getReferrerId()
		
		if ReferrerId and ReferrerId > 0 then
			Data.referrer_id = tostring(ReferrerId)
		end
	end
	if FFlagEnablePlusReferralEntrypointTelemetry and EntryContext.entrypoint then
		Data.entrypoint = EntryContext.entrypoint
	end
	if FFlagTTOnboardingSheetModule and PurchaseUIOptions and PurchaseUIOptions.sheetKind == RobloxPlusSheetKindModule.TT then
		Data.event_metadata = HttpService:JSONEncode({ sheet_kind = PurchaseUIOptions.sheetKind })
	end
	if FFlagPlusMembershipConfigChangeCheck and GetResult.getPurchaseFlowOptions().includeUpgrades == true then
		local Data1 = if Data.event_metadata then HttpService:JSONDecode(Data.event_metadata) else {}
		Data1.include_upgrades = true
		Data.event_metadata = HttpService:JSONEncode(Data1)
	end
	return Data
end