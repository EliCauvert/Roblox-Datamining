-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptStateModule = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local FinalizeRobloxSubscriptionUpsellFlowModule = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local TransitionToErrorModule = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReasonModule = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local FIntPlusUpgradePollingTimeoutSecondsModule = require(RobloxSubscriptionPurchaseApp.Flags.FIntPlusUpgradePollingTimeoutSeconds)
local RobloxSubscriptionPurchasePollingTimeoutSeconds = game:DefineFastInt("RobloxSubscriptionPurchasePollingTimeoutSeconds", 4)

return function()
	-- upvalues: RobloxSubscriptionStoreModule (copy), ReactModule (copy), SignalsReactModule (copy), PromptStateModule (copy), FFlagPlusMembershipConfigChangeCheck (copy), FIntPlusUpgradePollingTimeoutSecondsModule (copy), RobloxSubscriptionPurchasePollingTimeoutSeconds (copy), TransitionToErrorModule (copy), ErrorReasonModule (copy), FinalizeRobloxSubscriptionUpsellFlowModule (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local UseRefResult = ReactModule.useRef(GetResult)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetResult.getPromptState)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), PromptStateModule (upval), FFlagPlusMembershipConfigChangeCheck (upval), UseRefResult (copy), FIntPlusUpgradePollingTimeoutSecondsModule (upval), RobloxSubscriptionPurchasePollingTimeoutSeconds (upval), TransitionToErrorModule (upval), ErrorReasonModule (upval), FinalizeRobloxSubscriptionUpsellFlowModule (upval)
		if UseSignalStateResult ~= PromptStateModule.SubscriptionStatusPolling then return end
		local Flag = false
		task.delay(if FFlagPlusMembershipConfigChangeCheck and UseRefResult.current.getMembershipConfigSnapshot() ~= nil then FIntPlusUpgradePollingTimeoutSecondsModule else RobloxSubscriptionPurchasePollingTimeoutSeconds, function()
			-- upvalues: Flag (ref), UseRefResult (upval), PromptStateModule (upval), TransitionToErrorModule (upval), ErrorReasonModule (upval), FinalizeRobloxSubscriptionUpsellFlowModule (upval)
			if Flag then return end
			local Current = UseRefResult.current
			
			if Current.getPromptState() == PromptStateModule.SubscriptionStatusPolling then
				if Current.getIsNativePurchase() then
					TransitionToErrorModule(ErrorReasonModule.GenericError, "useSubscriptionPollingTimeoutGuard")
					
					return
				end
				FinalizeRobloxSubscriptionUpsellFlowModule(false)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, {
		UseSignalStateResult,
		(SignalsReactModule.useSignalState(GetResult.getIsNativePurchase))
	})
end