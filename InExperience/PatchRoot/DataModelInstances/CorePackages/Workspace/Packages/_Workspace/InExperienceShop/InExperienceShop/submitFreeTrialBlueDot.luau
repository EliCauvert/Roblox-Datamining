-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SignalsModule = require(Parent.Signals)
local NotificationsOrchestratorModule = require(Parent.NotificationsOrchestrator)
local InExperienceOffersModule = require(Parent.InExperienceOffers)
local GetInExperienceShopStoreModule = require(InExperienceShop.Stores.getInExperienceShopStore)
local GetShopGlobalIconStoreModule = require(InExperienceShop.Stores.GetShopGlobalIconStore)
local FIntMaxTrialBlueDotImpressionsModule = require(InExperienceShop.Flags.FIntMaxTrialBlueDotImpressions)
local FIntMaxRedeemedTrialBlueDotImpressionsModule = require(InExperienceShop.Flags.FIntMaxRedeemedTrialBlueDotImpressions)
local FStringAvailableTrialBlueDotLifecycleKeyModule = require(InExperienceShop.Flags.FStringAvailableTrialBlueDotLifecycleKey)
local FStringRedeemedTrialBlueDotLifecycleKeyModule = require(InExperienceShop.Flags.FStringRedeemedTrialBlueDotLifecycleKey)
local FIntTrialBlueDotCooldownSecondsModule = require(InExperienceShop.Flags.FIntTrialBlueDotCooldownSeconds)
local FIntRedeemedTrialBlueDotCooldownSecondsModule = require(InExperienceShop.Flags.FIntRedeemedTrialBlueDotCooldownSeconds)
local FFlagEnableExperienceShopGlobalIconModule = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagTrialNotificationBlueDotOnStudioModule = require(InExperienceShop.Flags.FFlagTrialNotificationBlueDotOnStudio)
local FFlagEnableActiveFreeTrialBlueDotModule = require(InExperienceShop.Flags.FFlagEnableActiveFreeTrialBlueDot)
local FFlagEnableRedeemedFreeTrialBlueDotModule = require(InExperienceShop.Flags.FFlagEnableRedeemedFreeTrialBlueDot)
local HasRedeemedTrialWithinWindowModule = require(InExperienceShop.Utils.hasRedeemedTrialWithinWindow)
local _ = require(InExperienceShop.Types)
local Active = {
	lifecycleKey = FStringRedeemedTrialBlueDotLifecycleKeyModule,
	maxImpressions = FIntMaxRedeemedTrialBlueDotImpressionsModule,
	cooldownSeconds = FIntRedeemedTrialBlueDotCooldownSecondsModule
}
local Data = {
	available = {
		lifecycleKey = FStringAvailableTrialBlueDotLifecycleKeyModule,
		maxImpressions = FIntMaxTrialBlueDotImpressionsModule,
		cooldownSeconds = FIntTrialBlueDotCooldownSecondsModule
	},
	active = Active,
	redeemed = Active
}

local function asBlueDotSlot(p1)
	return p1
end

local function asTrialKind(p1)
	return p1
end

local Effect = nil
local v1 = nil
local Signal, Signal2 = SignalsModule.createSignal(nil)
local Handle = nil
local Handle1 = nil

local function trialKind(p1) --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagEnableActiveFreeTrialBlueDotModule (copy), FFlagEnableRedeemedFreeTrialBlueDotModule (copy), HasRedeemedTrialWithinWindowModule (copy)
	return if FFlagEnableActiveFreeTrialBlueDotModule and next(p1.active) ~= nil then "active" elseif FFlagEnableRedeemedFreeTrialBlueDotModule and HasRedeemedTrialWithinWindowModule(p1.redeemed) then "redeemed" elseif next(p1.available) == nil then nil else "available"
end

local function chooseSlot(p1)
	-- upvalues: InExperienceOffersModule (copy), FFlagEnableExperienceShopGlobalIconModule (copy), GetShopGlobalIconStoreModule (copy), GetInExperienceShopStoreModule (copy)
	local IsShopAvailable = InExperienceOffersModule.getOffersStore(false).getIsShopAvailable(p1)
	
	if not FFlagEnableExperienceShopGlobalIconModule then
		return if IsShopAvailable then "HamburgerBlueDot" else nil
	elseif GetShopGlobalIconStoreModule(false).getEnabled(p1) then
		return "ShopIconBlueDot"
	else
		local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
		
		return if InExperienceShopStoreModule.getLoading(p1) or InExperienceShopStoreModule.getGlobalIconBackendEnabled(p1) then nil elseif IsShopAvailable then "HamburgerBlueDot" else nil
	end
end

local function submitBlueDot(SlotId, p1)
	-- upvalues: NotificationsOrchestratorModule (copy), Data (copy), FFlagTrialNotificationBlueDotOnStudioModule (copy)
	local Lifecycle = NotificationsOrchestratorModule.getSlotConfig(SlotId).lifecycle
	local Entry = Data[p1]
	
	return NotificationsOrchestratorModule.submit({
		priority = 0,
		source = "GamePassFreeTrialBlueDot",
		slotId = SlotId,
		lifecycleKey = Entry.lifecycleKey,
		lifecyclePolicy = {
			frequency = {
				window = "forever",
				maxImpressions = Entry.maxImpressions,
				cooldownSeconds = Entry.cooldownSeconds
			},
			visibility = if Lifecycle == nil then nil else Lifecycle.visibility
		},
		slotDisplayPayload = if SlotId == "ShopIconBlueDot" then { slot = "ShopIconBlueDot" } else { slot = "HamburgerBlueDot" },
		enableOnStudio = FFlagTrialNotificationBlueDotOnStudioModule
	})
end

local function isActiveNotification(SlotId, p1): boolean --[[ Line: 140 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy)
	local SignalResult = Signal(p1)
	local v2 = NotificationsOrchestratorModule.getActiveForSlot(SlotId)(p1)
	
	return SignalResult ~= nil and (SignalResult.slotId == SlotId and (v2 ~= nil and (v2.payload.slot == SlotId and v2.handle == SignalResult.handle)))
end

local function activeHandle()
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), isActiveNotification (copy)
	local SignalResult = Signal(false)
	
	if SignalResult ~= nil then
		local SlotId = SignalResult.slotId
		
		if isActiveNotification(SlotId, false) then
			return SignalResult.handle
		end
	end
	return nil
end

local function isTrialBlueDotShowing(p1): boolean
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), isActiveNotification (copy)
	local SignalResult = Signal(p1)
	
	if SignalResult == nil then
		return false
	else
		local SlotId = SignalResult.slotId
		
		return isActiveNotification(SlotId, p1)
	end
end

local function isShowingOnSlot(p1, p2): boolean
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), isActiveNotification (copy)
	return isActiveNotification(p1, p2)
end

local function report(ActivatedInfo)
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), Handle (ref), Handle1 (ref), isActiveNotification (copy)
	local SignalResult = Signal(false)
	local SignalResult1 = Signal(false)
	local Flag = false
	local Handle2 = nil
	
	if SignalResult1 == nil then
		Flag = true
	else
		local SlotId = SignalResult1.slotId
		
		if isActiveNotification(SlotId, false) then
			Handle2 = SignalResult1.handle
		else
			Flag = true
		end
	end
	if Flag then
		Handle2 = nil
	end
	if SignalResult == nil or Handle2 == nil then return end
	if ActivatedInfo.type == "mounted" then
		if Handle == Handle2 then return end
		Handle = Handle2
	elseif ActivatedInfo.type == "viewed" then
		if Handle1 == Handle2 then return end
		Handle1 = Handle2
	end
	NotificationsOrchestratorModule.report(SignalResult.slotId, Handle2, ActivatedInfo)
end

local Flag = false

local function submitFreeTrialBlueDot()
	-- upvalues: v1 (ref), GetInExperienceShopStoreModule (copy), Effect (ref), SignalsModule (copy), Flag (ref), FFlagEnableActiveFreeTrialBlueDotModule (copy), FFlagEnableRedeemedFreeTrialBlueDotModule (copy), HasRedeemedTrialWithinWindowModule (copy), chooseSlot (copy), Signal2 (copy), submitBlueDot (copy), isTrialBlueDotShowing (copy), trialKind (copy)
	local v2 = v1
	
	if v2 == nil then
		local Enabled = false
		local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
		Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceShopStoreModule (copy), Flag (upval), Enabled (ref), FFlagEnableActiveFreeTrialBlueDotModule (upval), FFlagEnableRedeemedFreeTrialBlueDotModule (upval), HasRedeemedTrialWithinWindowModule (upval), chooseSlot (upval), Signal2 (upval), submitBlueDot (upval), trialKind (upval)
			local TrialAvailabilities = InExperienceShopStoreModule.getTrialAvailabilities(p1)
			
			if Flag or Enabled then return end
			local v3 = trialKind(TrialAvailabilities)
			
			if v3 == nil then return end
			local SlotId = chooseSlot(p1)
			
			if SlotId ~= nil then
				Enabled = true
				Signal2({ slotId = SlotId, handle = submitBlueDot(SlotId, v3) })
			end
		end)
		v1 = isTrialBlueDotShowing
		
		return isTrialBlueDotShowing
	else
		return v2
	end
end

return (setmetatable({
	reportMounted = function()
		-- upvalues: report (copy)
		report({ type = "mounted" })
	end,
	reportViewed = function()
		-- upvalues: report (copy)
		report({ type = "viewed" })
	end,
	reportActivated = function()
		-- upvalues: NotificationsOrchestratorModule (copy), report (copy)
		if NotificationsOrchestratorModule.Flags.FFlagEnableNotificationsOrchestratorUnifiedLogging then
			report({ type = "activated" })
		end
	end,
	dismiss = function()
		-- upvalues: Flag (ref), report (copy)
		Flag = true
		report({ type = "dismissed", reason = "activated" })
	end,
	isHamburgerBlueDotShowing = function(p1): boolean
		-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), isActiveNotification (copy)
		return isActiveNotification("HamburgerBlueDot", p1)
	end,
	isShopIconBlueDotShowing = function(p1): boolean
		-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), isActiveNotification (copy)
		return isActiveNotification("ShopIconBlueDot", p1)
	end
}, {
	__call = function(_)
		-- upvalues: v1 (ref), GetInExperienceShopStoreModule (copy), Effect (ref), SignalsModule (copy), Flag (ref), FFlagEnableActiveFreeTrialBlueDotModule (copy), FFlagEnableRedeemedFreeTrialBlueDotModule (copy), HasRedeemedTrialWithinWindowModule (copy), chooseSlot (copy), Signal2 (copy), submitBlueDot (copy), isTrialBlueDotShowing (copy)
		local v2 = v1
		
		if v2 == nil then
			local Enabled = false
			local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
			Effect = SignalsModule.createEffect(function(p1)
				-- upvalues: InExperienceShopStoreModule (copy), Flag (upval), Enabled (ref), FFlagEnableActiveFreeTrialBlueDotModule (upval), FFlagEnableRedeemedFreeTrialBlueDotModule (upval), HasRedeemedTrialWithinWindowModule (upval), chooseSlot (upval), Signal2 (upval), submitBlueDot (upval)
				local TrialAvailabilities = InExperienceShopStoreModule.getTrialAvailabilities(p1)
				
				if Flag or Enabled then return end
				local v3 = trialKind(TrialAvailabilities)
				
				if v3 == nil then return end
				local SlotId = chooseSlot(p1)
				
				if SlotId ~= nil then
					Enabled = true
					Signal2({ slotId = SlotId, handle = submitBlueDot(SlotId, v3) })
				end
			end)
			v1 = isTrialBlueDotShowing
			
			return isTrialBlueDotShowing
		else
			return v2
		end
	end
}))