-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CommerceService = game:GetService("CommerceService")
local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CommercePurchasePromptStateEnumModule = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local SelectPromptStateModule = require(CommercePurchaseApp.Store.Selectors.selectPromptState)
local InitiateCommercePurchaseFlowModule = require(CommercePurchaseApp.Store.Thunks.InitiateCommercePurchaseFlow)
local FFlagAddCommerceErrorsModule = require(CommercePurchaseApp.Flags.FFlagAddCommerceErrors)

return function()
	-- upvalues: UseDispatchFunction (copy), UseSelectorFunction (copy), SelectPromptStateModule (copy), UseLocalizationFunction (copy), FFlagAddCommerceErrorsModule (copy), ReactModule (copy), CommerceService (copy), CommercePurchasePromptStateEnumModule (copy), InitiateCommercePurchaseFlowModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseSelectorResult = UseSelectorFunction(SelectPromptStateModule)
	local UseLocalizationResult = UseLocalizationFunction({
		genericError = if FFlagAddCommerceErrorsModule then "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Body.ErrorLoading" else "CoreScripts.CommercePurchasePrompt.ErrorPrompt.GenericError"
	})
	ReactModule.useEffect(function()
		-- upvalues: UseDispatchResult (copy), CommerceService (upval), UseSelectorResult (copy), CommercePurchasePromptStateEnumModule (upval), InitiateCommercePurchaseFlowModule (upval), UseLocalizationResult (copy)
		local PromptCommerceProductPurchaseRequestedConnection = if UseDispatchResult then CommerceService.PromptCommerceProductPurchaseRequested:Connect(function(CommerceProductId)
			-- upvalues: UseSelectorResult (upval), CommercePurchasePromptStateEnumModule (upval), UseDispatchResult (upval), InitiateCommercePurchaseFlowModule (upval), UseLocalizationResult (upval)
			if UseSelectorResult == CommercePurchasePromptStateEnumModule.None then
				UseDispatchResult(InitiateCommercePurchaseFlowModule(CommerceProductId, UseLocalizationResult.genericError))
			end
		end) else nil
		
		return function()
			-- upvalues: PromptCommerceProductPurchaseRequestedConnection (ref)
			if PromptCommerceProductPurchaseRequestedConnection then
				PromptCommerceProductPurchaseRequestedConnection:Disconnect()
				PromptCommerceProductPurchaseRequestedConnection = nil
			end
		end
	end, { UseDispatchResult, UseLocalizationResult })
end