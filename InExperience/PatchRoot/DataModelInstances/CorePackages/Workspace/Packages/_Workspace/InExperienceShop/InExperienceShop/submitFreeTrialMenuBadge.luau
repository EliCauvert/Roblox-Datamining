-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local LocalizationService = game:GetService("LocalizationService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SignalsModule = require(Parent.Signals)
local Localization = require(Parent.AppLocales).Localization
local NotificationsOrchestratorModule = require(Parent.NotificationsOrchestrator)
local GetInExperienceShopStoreModule = require(InExperienceShop.Stores.getInExperienceShopStore)
local FIntMaxTrialBadgeImpressionsModule = require(InExperienceShop.Flags.FIntMaxTrialBadgeImpressions)
local FStringTrialBadgeLifecycleKeyModule = require(InExperienceShop.Flags.FStringTrialBadgeLifecycleKey)
local FIntTrialBadgeCooldownSecondsModule = require(InExperienceShop.Flags.FIntTrialBadgeCooldownSeconds)
local FFlagTrialNotificationBadgeOnStudioModule = require(InExperienceShop.Flags.FFlagTrialNotificationBadgeOnStudio)
local FFlagEnableActiveFreeTrialShopMenuBadgeModule = require(InExperienceShop.Flags.FFlagEnableActiveFreeTrialShopMenuBadge)
local FFlagEnableRedeemedFreeTrialShopMenuBadgeModule = require(InExperienceShop.Flags.FFlagEnableRedeemedFreeTrialShopMenuBadge)
local _ = require(InExperienceShop.Types)
local Effect = nil
local v1 = nil
local Signal, Signal2 = SignalsModule.createSignal(nil)

local function hasTrialToBadge(p1): boolean --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagEnableActiveFreeTrialShopMenuBadgeModule (copy), FFlagEnableRedeemedFreeTrialShopMenuBadgeModule (copy)
	return next(p1.available) ~= nil or (FFlagEnableActiveFreeTrialShopMenuBadgeModule and next(p1.active) ~= nil or (FFlagEnableRedeemedFreeTrialShopMenuBadgeModule and next(p1.redeemed) ~= nil or false))
end

local function freeTrialLabel()
	-- upvalues: Localization (copy), LocalizationService (copy)
	return Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
end

local function shopMenuBadgeText(p1)
	-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy)
	local v2 = NotificationsOrchestratorModule.getActiveForSlot(NotificationsOrchestratorModule.SlotId.ShopMenuBadge)(p1)
	local SignalResult = Signal(p1)
	
	return if v2 == nil or v2.payload.slot ~= "ShopMenuBadge" or v2.handle ~= SignalResult then nil else v2.payload.text
end

local function activeHandle() --[[ Line: 58 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy)
	local v2 = NotificationsOrchestratorModule.getActiveForSlot(NotificationsOrchestratorModule.SlotId.ShopMenuBadge)(false)
	
	return if v2 == nil or v2.payload.slot ~= "ShopMenuBadge" or v2.handle ~= Signal(false) then nil else v2.handle
end

local function report(p1)
	-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy), activeHandle (copy)
	local ActiveHandleResult = activeHandle()
	
	if ActiveHandleResult ~= nil then
		NotificationsOrchestratorModule.report(NotificationsOrchestratorModule.SlotId.ShopMenuBadge, ActiveHandleResult, p1)
	end
end

local function submitFreeTrialMenuBadge()
	-- upvalues: v1 (ref), GetInExperienceShopStoreModule (copy), Effect (ref), SignalsModule (copy), FFlagEnableActiveFreeTrialShopMenuBadgeModule (copy), FFlagEnableRedeemedFreeTrialShopMenuBadgeModule (copy), Localization (copy), LocalizationService (copy), Signal2 (copy), NotificationsOrchestratorModule (copy), FFlagTrialNotificationBadgeOnStudioModule (copy), FStringTrialBadgeLifecycleKeyModule (copy), FIntMaxTrialBadgeImpressionsModule (copy), FIntTrialBadgeCooldownSecondsModule (copy), shopMenuBadgeText (copy), hasTrialToBadge (copy)
	local v2 = v1
	
	if v2 == nil then
		local Enabled = false
		local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
		Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceShopStoreModule (copy), Enabled (ref), FFlagEnableActiveFreeTrialShopMenuBadgeModule (upval), FFlagEnableRedeemedFreeTrialShopMenuBadgeModule (upval), Localization (upval), LocalizationService (upval), Signal2 (upval), NotificationsOrchestratorModule (upval), FFlagTrialNotificationBadgeOnStudioModule (upval), FStringTrialBadgeLifecycleKeyModule (upval), FIntMaxTrialBadgeImpressionsModule (upval), FIntTrialBadgeCooldownSecondsModule (upval), hasTrialToBadge (upval)
			local TrialAvailabilities = InExperienceShopStoreModule.getTrialAvailabilities(p1)
			
			if not Enabled and hasTrialToBadge(TrialAvailabilities) then
				Enabled = true
				Signal2(NotificationsOrchestratorModule.submit({
					priority = 0,
					source = "GamePassFreeTrial",
					slotId = NotificationsOrchestratorModule.SlotId.ShopMenuBadge,
					enableOnStudio = FFlagTrialNotificationBadgeOnStudioModule,
					lifecycleKey = FStringTrialBadgeLifecycleKeyModule,
					lifecyclePolicy = {
						frequency = {
							window = "forever",
							maxImpressions = FIntMaxTrialBadgeImpressionsModule,
							cooldownSeconds = FIntTrialBadgeCooldownSecondsModule
						}
					},
					slotDisplayPayload = {
						slot = "ShopMenuBadge",
						text = Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
					}
				}))
			end
		end)
		v1 = shopMenuBadgeText
		
		return shopMenuBadgeText
	else
		return v2
	end
end

return (setmetatable({
	reportMounted = function()
		-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy), activeHandle (copy)
		local MountedInfo = { type = "mounted" }
		local ActiveHandleResult = activeHandle()
		
		if ActiveHandleResult ~= nil then
			NotificationsOrchestratorModule.report(NotificationsOrchestratorModule.SlotId.ShopMenuBadge, ActiveHandleResult, MountedInfo)
		end
	end,
	reportViewed = function()
		-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy), activeHandle (copy)
		local ViewedInfo = { type = "viewed" }
		local ActiveHandleResult = activeHandle()
		
		if ActiveHandleResult ~= nil then
			NotificationsOrchestratorModule.report(NotificationsOrchestratorModule.SlotId.ShopMenuBadge, ActiveHandleResult, ViewedInfo)
		end
	end,
	reportActivated = function()
		-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy), activeHandle (copy)
		if not NotificationsOrchestratorModule.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging then return end
		local ActivatedInfo = { type = "activated" }
		local ActiveHandleResult = activeHandle()
		
		if ActiveHandleResult ~= nil then
			NotificationsOrchestratorModule.report(NotificationsOrchestratorModule.SlotId.ShopMenuBadge, ActiveHandleResult, ActivatedInfo)
		end
	end,
	dismiss = function()
		-- upvalues: NotificationsOrchestratorModule (copy), Signal (copy), activeHandle (copy)
		local DismissedInfo = { type = "dismissed", reason = "activated" }
		local ActiveHandleResult = activeHandle()
		
		if ActiveHandleResult ~= nil then
			NotificationsOrchestratorModule.report(NotificationsOrchestratorModule.SlotId.ShopMenuBadge, ActiveHandleResult, DismissedInfo)
		end
	end
}, {
	__call = function(_)
		-- upvalues: v1 (ref), GetInExperienceShopStoreModule (copy), Effect (ref), SignalsModule (copy), FFlagEnableActiveFreeTrialShopMenuBadgeModule (copy), FFlagEnableRedeemedFreeTrialShopMenuBadgeModule (copy), Localization (copy), LocalizationService (copy), Signal2 (copy), NotificationsOrchestratorModule (copy), FFlagTrialNotificationBadgeOnStudioModule (copy), FStringTrialBadgeLifecycleKeyModule (copy), FIntMaxTrialBadgeImpressionsModule (copy), FIntTrialBadgeCooldownSecondsModule (copy), shopMenuBadgeText (copy)
		local v2 = v1
		
		if v2 == nil then
			local Enabled = false
			local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
			Effect = SignalsModule.createEffect(function(p1)
				-- upvalues: InExperienceShopStoreModule (copy), Enabled (ref), FFlagEnableActiveFreeTrialShopMenuBadgeModule (upval), FFlagEnableRedeemedFreeTrialShopMenuBadgeModule (upval), Localization (upval), LocalizationService (upval), Signal2 (upval), NotificationsOrchestratorModule (upval), FFlagTrialNotificationBadgeOnStudioModule (upval), FStringTrialBadgeLifecycleKeyModule (upval), FIntMaxTrialBadgeImpressionsModule (upval), FIntTrialBadgeCooldownSecondsModule (upval)
				local TrialAvailabilities = InExperienceShopStoreModule.getTrialAvailabilities(p1)
				
				if not Enabled and hasTrialToBadge(TrialAvailabilities) then
					Enabled = true
					Signal2(NotificationsOrchestratorModule.submit({
						priority = 0,
						source = "GamePassFreeTrial",
						slotId = NotificationsOrchestratorModule.SlotId.ShopMenuBadge,
						enableOnStudio = FFlagTrialNotificationBadgeOnStudioModule,
						lifecycleKey = FStringTrialBadgeLifecycleKeyModule,
						lifecyclePolicy = {
							frequency = {
								window = "forever",
								maxImpressions = FIntMaxTrialBadgeImpressionsModule,
								cooldownSeconds = FIntTrialBadgeCooldownSecondsModule
							}
						},
						slotDisplayPayload = {
							slot = "ShopMenuBadge",
							text = Localization.new(LocalizationService.RobloxLocaleId):Format("Feature.InExperienceShop.Label.FreeTrial")
						}
					}))
				end
			end)
			v1 = shopMenuBadgeText
			
			return shopMenuBadgeText
		else
			return v2
		end
	end
}))