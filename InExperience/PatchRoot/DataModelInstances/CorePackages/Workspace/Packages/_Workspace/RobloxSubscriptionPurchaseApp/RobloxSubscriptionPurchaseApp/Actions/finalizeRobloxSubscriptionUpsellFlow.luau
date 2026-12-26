-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local RobloxSubscriptionFlowCompleteReasonModule = require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)
local CleanupSubscriptionFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.cleanupSubscriptionFlow)
local LogRobloxSubscriptionUpsellCounterModule = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local LogSubscriptionPurchaseFlowEventModule = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local RobloxSubscriptionUpsellTelemetryModule = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagEnableSubscriptionPurchaseFlowEventIngestModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local FFlagBustAvatarCacheAfterSubscriptionPurchaseModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagBustAvatarCacheAfterSubscriptionPurchase)

local function v10(DidTryPurchasing, p1, IsNativePurchase, SkipWaitingForPurchaseResult) --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RobloxSubscriptionFlowCompleteReasonModule (copy)
	return if DidTryPurchasing then if p1 then RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseSucceeded elseif IsNativePurchase and not SkipWaitingForPurchaseResult then RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseFailed else RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseAttempted else RobloxSubscriptionFlowCompleteReasonModule.UpsellDismissed
end

local function emitCompletionTelemetry(UpsellPurchaseSucceeded)
	-- upvalues: RobloxSubscriptionFlowCompleteReasonModule (copy), FFlagEnableSubscriptionPurchaseFlowEventIngestModule (copy), LogSubscriptionPurchaseFlowEventModule (copy), LogRobloxSubscriptionUpsellCounterModule (copy), RobloxSubscriptionUpsellTelemetryModule (copy)
	if UpsellPurchaseSucceeded == RobloxSubscriptionFlowCompleteReasonModule.UpsellDismissed then
		if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
			LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellPurchaseDismissed")
		end
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellDismissedCounter)
	elseif UpsellPurchaseSucceeded == RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseSucceeded then
		if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
			LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellPurchaseSucceeded")
		end
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellPurchaseSucceededCounter)
	elseif UpsellPurchaseSucceeded == RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseFailed then
		if FFlagEnableSubscriptionPurchaseFlowEventIngestModule then
			LogSubscriptionPurchaseFlowEventModule("SubscriptionUpsellPurchaseFailed")
		end
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellNativePurchasePollingTimeoutCounter)
	elseif UpsellPurchaseSucceeded == RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseAttempted then
		LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionPurchaseAttemptedCounter)
	end
	LogRobloxSubscriptionUpsellCounterModule(RobloxSubscriptionUpsellTelemetryModule.RobloxSubscriptionUpsellFlowCompletedCounter)
end

return function(p1)
	-- upvalues: RobloxSubscriptionStoreModule (copy), RobloxSubscriptionFlowCompleteReasonModule (copy), PromptStateModule (copy), emitCompletionTelemetry (copy), FFlagBustAvatarCacheAfterSubscriptionPurchaseModule (copy), CleanupSubscriptionFlowModule (copy), v10 (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local DidTryPurchasing = GetResult.getDidTryPurchasing()
	local IsNativePurchase = GetResult.getIsNativePurchase()
	local SkipWaitingForPurchaseResult = GetResult.getPurchaseFlowOptions().skipWaitingForPurchaseResult or false
	local UpsellPurchaseSucceeded = v10(DidTryPurchasing, p1, IsNativePurchase, SkipWaitingForPurchaseResult)
	GetResult.setPromptState(PromptStateModule.SubscriptionPurchaseCompleted)
	emitCompletionTelemetry(UpsellPurchaseSucceeded)
	
	if FFlagBustAvatarCacheAfterSubscriptionPurchaseModule and UpsellPurchaseSucceeded == RobloxSubscriptionFlowCompleteReasonModule.UpsellPurchaseSucceeded then
		pcall(function()
			game:GetService("AvatarEditorService"):BustAvatarFetchCache()
		end)
	end
	GetResult.triggerOnFlowComplete(UpsellPurchaseSucceeded)
	CleanupSubscriptionFlowModule()
end