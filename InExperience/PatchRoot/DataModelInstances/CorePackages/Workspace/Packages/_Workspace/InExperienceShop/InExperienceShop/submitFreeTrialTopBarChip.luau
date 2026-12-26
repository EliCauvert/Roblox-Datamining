-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.4ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SignalsModule = require(Parent.Signals)
local NotificationsOrchestratorModule = require(Parent.NotificationsOrchestrator)
local MarketplaceUnifiedItemType = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedItemType
local GetInExperienceShopStoreModule = require(InExperienceShop.Stores.getInExperienceShopStore)
local FFlagEnableNotificationsBuyModalSurfaceModule = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)
local FFlagFreeTrialChipBuyAnimationModule = require(InExperienceShop.Flags.FFlagFreeTrialChipBuyAnimation)
local FFlagTrialNotificationTopBarChipOnStudioModule = require(InExperienceShop.Flags.FFlagTrialNotificationTopBarChipOnStudio)
local FIntFreeTrialUpsellTimerSecsModule = require(InExperienceShop.Flags.FIntFreeTrialUpsellTimerSecs)
local FIntFreeTrialUpsellAutoDismissAfterSecsModule = require(InExperienceShop.Flags.FIntFreeTrialUpsellAutoDismissAfterSecs)
local FreeTrialTopBarChip = NotificationsOrchestratorModule.SlotId.FreeTrialTopBarChip
local v1: (() -> ())? = nil
local Flag = false
local v2 = nil
local v3 = nil
local Signal, Signal2 = SignalsModule.createSignal(nil)
local Active, Active2 = SignalsModule.createSignal("active")
local Signal1 = nil
local Signal2_1 = nil
local Signal3 = nil
local Signal2_2 = nil

if FFlagFreeTrialChipBuyAnimationModule then
	Signal1, Signal2_1 = SignalsModule.createSignal(false)
	Signal3, Signal2_2 = SignalsModule.createSignal(nil)
else
	Signal1 = function(_): boolean
		return false
	end
	
	Signal2_1 = function(_) end
	
	Signal3 = function(_)
		return nil
	end
	
	Signal2_2 = function(_) end
end
local DelayedThread = nil
local DelayedThread1 = nil
local Count = 0
local Count1 = nil
local GamePassId = nil
local GamePassId1 = nil

local function cancelUpsellTimer() --[[ Line: 66 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: DelayedThread (ref)
	local DelayedThread1 = DelayedThread
	
	if DelayedThread1 ~= nil then
		task.cancel(DelayedThread1)
		DelayedThread = nil
	end
end

local function cancelBuyDismissTimer() --[[ Line: 74 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: DelayedThread1 (ref)
	local DelayedThread = DelayedThread1
	
	if DelayedThread ~= nil then
		task.cancel(DelayedThread)
		DelayedThread1 = nil
	end
end

local function isChipShowing(p1): boolean --[[ Line: 82 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy)
	local SignalResult = Signal(p1)
	
	if SignalResult == nil then
		return false
	else
		local v4 = NotificationsOrchestratorModule.getActiveForSlot(FreeTrialTopBarChip)(p1)
		
		return v4 ~= nil and (v4.payload.slot == "FreeTrialTopBarChip" and v4.handle == SignalResult)
	end
end

local function chipImage(p1)
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), FFlagFreeTrialChipBuyAnimationModule (copy), Signal1 (ref), Signal3 (ref), isChipShowing (copy)
	local IsChipShowing: boolean = isChipShowing(p1)
	if IsChipShowing then
		local v4 = NotificationsOrchestratorModule.getActiveForSlot(FreeTrialTopBarChip)(p1)
		
		return if v4 == nil or v4.payload.slot ~= "FreeTrialTopBarChip" then nil else v4.payload.image
	elseif FFlagFreeTrialChipBuyAnimationModule and Signal1(p1) then
		return Signal3(p1)
	else
		return nil
	end
end

local function report(DismissedInfo)
	-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), v2 (ref), v3 (ref), isChipShowing (copy)
	local IsChipShowing: boolean = isChipShowing(false)
	if not IsChipShowing then return end
	local SignalResult = Signal(false)
	
	if SignalResult == nil then return end
	if DismissedInfo.type == "mounted" then
		if v2 == SignalResult then return end
		v2 = SignalResult
	elseif DismissedInfo.type == "viewed" then
		if v3 == SignalResult then return end
		v3 = SignalResult
	end
	NotificationsOrchestratorModule.report(FreeTrialTopBarChip, SignalResult, DismissedInfo)
end

local function dismissActiveForPurchasedGamePass(GamePassId, p1)
	-- upvalues: GamePassId1 (ref), Active (copy), Count1 (ref), Count (ref), FFlagFreeTrialChipBuyAnimationModule (copy), Signal2_1 (ref), Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), DelayedThread (ref), report (copy), cancelUpsellTimer (copy), isChipShowing (copy)
	if not p1 or GamePassId1 ~= GamePassId or Active(false) ~= "active" then return end
	if Count1 == nil or Count1 ~= Count then
		local IsChipShowing: boolean = isChipShowing(false)
		if not IsChipShowing then return end
		cancelUpsellTimer()
		if FFlagFreeTrialChipBuyAnimationModule then
			Signal2_1(false)
		end
		report({ type = "dismissed", reason = "other" })
	else
		Count1 = nil
		Count += 1
		
		if FFlagFreeTrialChipBuyAnimationModule then
			Signal2_1(false)
		end
	end
end

local function buyAutoDismissAfterMs() --[[ Line: 200 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy)
	return if FIntFreeTrialUpsellAutoDismissAfterSecsModule <= 0 then nil else FIntFreeTrialUpsellAutoDismissAfterSecsModule * 1000
end

local function scheduleBuyAutoDismiss(p1)
	-- upvalues: DelayedThread1 (ref), FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy), Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), report (copy), cancelBuyDismissTimer (copy), isChipShowing (copy)
	cancelBuyDismissTimer()
	if not (FIntFreeTrialUpsellAutoDismissAfterSecsModule <= 0) then
		DelayedThread1 = task.delay(FIntFreeTrialUpsellAutoDismissAfterSecsModule, function()
			-- upvalues: DelayedThread1 (upval), Signal (upval), p1 (copy), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval), isChipShowing (upval)
			DelayedThread1 = nil
			
			if Signal(false) == p1 then
				local Enabled: boolean = isChipShowing(false)
				if Enabled then
					report({ type = "dismissed", reason = "timeout" })
				end
			end
		end)
	end
end

local function submitNotification(p1, p2)
	-- upvalues: GetInExperienceShopStoreModule (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), Active2 (copy), GamePassId1 (ref), GamePassId (ref), FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy), FFlagTrialNotificationTopBarChipOnStudioModule (copy), MarketplaceUnifiedItemType (copy), Signal2 (copy), buyAutoDismissAfterMs (copy)
	if not GetInExperienceShopStoreModule(false).getNotificationFreeTrialTopBarChip(false) then
		NotificationsOrchestratorModule.report(FreeTrialTopBarChip, if p1 == "upsell" then "free-trial-top-bar-upsell-chip" else "free-trial-top-bar-chip", { type = "suppressed" })
		
		return nil
	end
	Active2(p1)
	
	if p1 == "active" then
		GamePassId1 = p2.gamePassId
	end
	GamePassId = if p1 == "upsell" then p2.gamePassId else nil
	local BuyAutoDismissAfterMsResult = if p1 == "upsell" then buyAutoDismissAfterMs() else nil
	local SubmitResult = NotificationsOrchestratorModule.submit({
		priority = 0,
		slotId = FreeTrialTopBarChip,
		enableOnStudio = FFlagTrialNotificationTopBarChipOnStudioModule,
		lifecycleKey = if p1 == "upsell" then "free-trial-top-bar-upsell-chip" else "free-trial-top-bar-chip",
		lifecyclePolicy = {
			frequency = {},
			visibility = if BuyAutoDismissAfterMsResult == nil then nil else { autoDismissAfterMs = BuyAutoDismissAfterMsResult }
		},
		source = if p1 == "upsell" then "GamePassFreeTrialUpsellTopBarChip" else "GamePassFreeTrialActiveTopBarChip",
		itemId = p2.gamePassId,
		itemType = MarketplaceUnifiedItemType.GAME_PASS,
		slotDisplayPayload = {
			slot = "FreeTrialTopBarChip",
			image = if p2.image == "" then nil else p2.image
		}
	})
	Signal2(SubmitResult)
	
	return SubmitResult
end

local function submitUpsell(p1) --[[ Line: 266 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: submitNotification (copy), DelayedThread1 (ref), FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy), Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), report (copy), cancelBuyDismissTimer (copy)
	local Upsell = submitNotification("upsell", p1)
	
	if Upsell ~= nil then
		cancelBuyDismissTimer()
		if FIntFreeTrialUpsellAutoDismissAfterSecsModule <= 0 then return end
		DelayedThread1 = task.delay(FIntFreeTrialUpsellAutoDismissAfterSecsModule, function()
			-- upvalues: DelayedThread1 (upval), Signal (upval), Upsell (copy), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval)
			DelayedThread1 = nil
			
			if Signal(false) == Upsell then
				local Enabled: boolean = isChipShowing(false)
				if Enabled then
					report({ type = "dismissed", reason = "timeout" })
				end
			end
		end)
	end
end

local function scheduleUpsellTimer(p1, p2)
	-- upvalues: DelayedThread (ref), Count (ref), FIntFreeTrialUpsellTimerSecsModule (copy), Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), FFlagFreeTrialChipBuyAnimationModule (copy), Signal2_2 (ref), chipImage (copy), Signal2_1 (ref), report (copy), GetInExperienceShopStoreModule (copy), Count1 (ref), submitNotification (copy), DelayedThread1 (ref), FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy), cancelUpsellTimer (copy), isChipShowing (copy), cancelBuyDismissTimer (copy), submitUpsell (copy)
	cancelUpsellTimer()
	Count += 1
	local Count2: number = Count
	DelayedThread = task.delay(FIntFreeTrialUpsellTimerSecsModule, function()
		-- upvalues: DelayedThread (upval), Count2 (copy), Count (upval), Signal (upval), p1 (copy), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_2 (upval), chipImage (upval), Signal2_1 (upval), report (upval), GetInExperienceShopStoreModule (upval), Count1 (upval), p2 (copy), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), isChipShowing (upval), cancelBuyDismissTimer (upval), submitUpsell (upval)
		DelayedThread = nil
		
		if Count2 ~= Count then return end
		if Signal(false) ~= p1 then
			local Enabled: boolean = isChipShowing(false)
			if Enabled then return end
		end
		if Signal(false) == p1 then
			local Enabled1: boolean = isChipShowing(false)
			if Enabled1 then
				if FFlagFreeTrialChipBuyAnimationModule then
					Signal2_2(chipImage(false))
					Signal2_1(true)
				end
				report({ type = "dismissed", reason = "timeout" })
			end
		end
		local v4 = GetInExperienceShopStoreModule(false)
		
		local function submitBuyUnlessReplaced(Result)
			-- upvalues: Count2 (upval), Count (upval), Count1 (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_1 (upval), p2 (upval), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), Signal (upval), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval), cancelBuyDismissTimer (upval), submitUpsell (upval)
			if Count2 ~= Count then return end
			Count1 = nil
			
			if not Result then
				submitUpsell(p2)
				if FFlagFreeTrialChipBuyAnimationModule then
					Signal2_1(false)
				end
			elseif FFlagFreeTrialChipBuyAnimationModule then
				Signal2_1(false)
			end
		end
		
		Count1 = Count2
		v4.currentlyOwnsGamePass(p2.gamePassId):andThen(submitBuyUnlessReplaced):catch(function()
			-- upvalues: Count2 (upval), Count (upval), Count1 (upval), p2 (upval), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), Signal (upval), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_1 (upval), cancelBuyDismissTimer (upval), submitUpsell (upval)
			if Count2 ~= Count then return end
			Count1 = nil
			submitUpsell(p2)
			if FFlagFreeTrialChipBuyAnimationModule then
				Signal2_1(false)
			end
		end)
	end)
end

local function start()
	-- upvalues: Flag (ref), GetInExperienceShopStoreModule (copy), SignalsModule (copy), Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), submitNotification (copy), FIntFreeTrialUpsellTimerSecsModule (copy), DelayedThread (ref), Count (ref), FFlagFreeTrialChipBuyAnimationModule (copy), Signal2_2 (ref), chipImage (copy), Signal2_1 (ref), report (copy), Count1 (ref), DelayedThread1 (ref), FIntFreeTrialUpsellAutoDismissAfterSecsModule (copy), dismissActiveForPurchasedGamePass (copy), v1 (ref), cancelUpsellTimer (copy), isChipShowing (copy)
	if not Flag then
		Flag = true
		local TrialRedeemThumbnail = nil
		local InExperienceShopStoreModule = GetInExperienceShopStoreModule(false)
		local Effect = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceShopStoreModule (copy), TrialRedeemThumbnail (ref), Signal (upval), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), submitNotification (upval), FIntFreeTrialUpsellTimerSecsModule (upval), DelayedThread (upval), Count (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_2 (upval), chipImage (upval), Signal2_1 (upval), report (upval), GetInExperienceShopStoreModule (upval), Count1 (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), cancelUpsellTimer (upval), isChipShowing (upval)
			local TrialRedeemThumbnail1 = InExperienceShopStoreModule.getTrialRedeemThumbnail(p1)
			
			if TrialRedeemThumbnail1 == nil or TrialRedeemThumbnail1 == TrialRedeemThumbnail then return end
			TrialRedeemThumbnail = TrialRedeemThumbnail1
			local IsChipShowing: boolean = isChipShowing(false)
			if IsChipShowing then return end
			local Data = {
				image = TrialRedeemThumbnail1.image,
				gamePassId = TrialRedeemThumbnail1.gamePassId
			}
			local Active = submitNotification("active", Data)
			
			if Active ~= nil and FIntFreeTrialUpsellTimerSecsModule > 0 then
				cancelUpsellTimer()
				Count += 1
				local Count2: number = Count
				DelayedThread = task.delay(FIntFreeTrialUpsellTimerSecsModule, function()
					-- upvalues: DelayedThread (upval), Count2 (copy), Count (upval), Signal (upval), Active (copy), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_2 (upval), chipImage (upval), Signal2_1 (upval), report (upval), GetInExperienceShopStoreModule (upval), Count1 (upval), Data (copy), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval)
					DelayedThread = nil
					
					if Count2 ~= Count then return end
					if Signal(false) ~= Active then
						local Enabled: boolean = isChipShowing(false)
						if Enabled then return end
					end
					if Signal(false) == Active then
						local Enabled1: boolean = isChipShowing(false)
						if Enabled1 then
							if FFlagFreeTrialChipBuyAnimationModule then
								Signal2_2(chipImage(false))
								Signal2_1(true)
							end
							report({ type = "dismissed", reason = "timeout" })
						end
					end
					local v4 = GetInExperienceShopStoreModule(false)
					
					local function submitBuyUnlessReplaced(Result)
						-- upvalues: Count2 (upval), Count (upval), Count1 (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_1 (upval), Data (upval), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), Signal (upval), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval), cancelBuyDismissTimer (upval), submitUpsell (upval)
						if Count2 ~= Count then return end
						Count1 = nil
						
						if not Result then
							submitUpsell(Data)
							if FFlagFreeTrialChipBuyAnimationModule then
								Signal2_1(false)
							end
						elseif FFlagFreeTrialChipBuyAnimationModule then
							Signal2_1(false)
						end
					end
					
					Count1 = Count2
					v4.currentlyOwnsGamePass(Data.gamePassId):andThen(submitBuyUnlessReplaced):catch(function()
						-- upvalues: Count2 (upval), Count (upval), Count1 (upval), Data (upval), submitNotification (upval), DelayedThread1 (upval), FIntFreeTrialUpsellAutoDismissAfterSecsModule (upval), Signal (upval), NotificationsOrchestratorModule (upval), FreeTrialTopBarChip (upval), report (upval), FFlagFreeTrialChipBuyAnimationModule (upval), Signal2_1 (upval), cancelBuyDismissTimer (upval), submitUpsell (upval)
						if Count2 ~= Count then return end
						Count1 = nil
						submitUpsell(Data)
						if FFlagFreeTrialChipBuyAnimationModule then
							Signal2_1(false)
						end
					end)
				end)
			end
		end)
		local Effect1 = SignalsModule.createEffect(function(p1)
			-- upvalues: InExperienceShopStoreModule (copy), dismissActiveForPurchasedGamePass (upval)
			local PurchasedOwnedGamePass = InExperienceShopStoreModule.getPurchasedOwnedGamePass(p1)
			
			if PurchasedOwnedGamePass ~= nil then
				dismissActiveForPurchasedGamePass(PurchasedOwnedGamePass.gamePassId, true)
			end
		end)
		
		v1 = function()
			-- upvalues: Effect (copy), Effect1 (copy)
			Effect()
			Effect1()
		end
	end
end

return (setmetatable({
	isShowing = isChipShowing,
	isPresented = function(p1)
		-- upvalues: Signal (copy), NotificationsOrchestratorModule (copy), FreeTrialTopBarChip (copy), Signal1 (ref), isChipShowing (copy)
		local IsChipShowing: boolean = isChipShowing(p1)
		if IsChipShowing then
			return true
		else
			return Signal1(p1 or false)
		end
	end,
	handle = Signal,
	image = chipImage,
	textKey = function(p1): string
		-- upvalues: Active (copy)
		return if Active(p1) == "upsell" then "Feature.Catalog.Action.Buy" else "Feature.InExperienceShop.Label.Active"
	end,
	isEmphasis = function(p1): boolean
		-- upvalues: Active (copy)
		return Active(p1) == "upsell"
	end,
	promptsPurchase = function(p1): boolean
		-- upvalues: Active (copy)
		return Active(p1) == "upsell"
	end,
	promptPurchase = function()
		-- upvalues: report (copy), GamePassId (ref), InExperienceShop (copy), FFlagEnableNotificationsBuyModalSurfaceModule (copy), Parent (copy)
		report({ type = "activated" })
		local GamePassId1 = GamePassId
		report({ type = "dismissed", reason = "activated" })
		
		if GamePassId1 ~= nil and GamePassId1 ~= "" then
			require(InExperienceShop.initiateShopItemPurchase)(GamePassId1, "GamePass", nil, nil, if FFlagEnableNotificationsBuyModalSurfaceModule then require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface.TopBarChip else nil)
		end
	end,
	dismissActiveForPurchasedGamePass = dismissActiveForPurchasedGamePass,
	reportMounted = function()
		-- upvalues: report (copy)
		report({ type = "mounted" })
	end,
	reportViewed = function()
		-- upvalues: report (copy)
		report({ type = "viewed" })
	end,
	reportActivated = function()
		-- upvalues: report (copy)
		report({ type = "activated" })
	end,
	dismiss = function()
		-- upvalues: FFlagFreeTrialChipBuyAnimationModule (copy), Signal2_1 (ref), report (copy)
		if FFlagFreeTrialChipBuyAnimationModule then
			Signal2_1(false)
		end
		report({ type = "dismissed", reason = "user" })
	end
}, {
	__call = function(_)
		-- upvalues: start (copy), isChipShowing (copy)
		start()
		
		return isChipShowing
	end
}))