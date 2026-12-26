-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local MarketplaceService = game:GetService("MarketplaceService")
local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local InitiateCancelUserSubscriptionFlowModule = require(CancelSubscriptionApp.Store.Thunks.InitiateCancelUserSubscriptionFlow)
local UseNetworkFunction = require(Parent.EconomyCommonCoreScriptHooks).useNetwork
local CancelUserSubscriptionAsyncPromptStateEnumModule = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)

return function(None)
	-- upvalues: UseDispatchFunction (copy), UseNetworkFunction (copy), ReactModule (copy), MarketplaceService (copy), CancelUserSubscriptionAsyncPromptStateEnumModule (copy), InitiateCancelUserSubscriptionFlowModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNetworkResult = UseNetworkFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseDispatchResult (copy), UseNetworkResult (copy), MarketplaceService (upval), None (copy), CancelUserSubscriptionAsyncPromptStateEnumModule (upval), InitiateCancelUserSubscriptionFlowModule (upval)
		local PromptCancelSubscriptionRequestedConnection = if UseDispatchResult and UseNetworkResult then MarketplaceService.PromptCancelSubscriptionRequested:Connect(function(SubscriptionId)
			-- upvalues: None (upval), CancelUserSubscriptionAsyncPromptStateEnumModule (upval), UseDispatchResult (upval), InitiateCancelUserSubscriptionFlowModule (upval), UseNetworkResult (upval)
			if None == CancelUserSubscriptionAsyncPromptStateEnumModule.None then
				UseDispatchResult(InitiateCancelUserSubscriptionFlowModule(UseNetworkResult, SubscriptionId))
			end
		end) else nil
		
		return function()
			-- upvalues: PromptCancelSubscriptionRequestedConnection (ref)
			if PromptCancelSubscriptionRequestedConnection then
				PromptCancelSubscriptionRequestedConnection:Disconnect()
				PromptCancelSubscriptionRequestedConnection = nil
			end
		end
	end, { UseDispatchResult, UseNetworkResult, None })
end