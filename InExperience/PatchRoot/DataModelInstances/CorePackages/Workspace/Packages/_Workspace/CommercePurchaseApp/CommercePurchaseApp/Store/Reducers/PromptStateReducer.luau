-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local RoduxModule = require(CommercePurchaseApp.Parent.Rodux)
local CommercePurchasePromptStateEnumModule = require(CommercePurchaseApp.Enums.CommercePurchasePromptStateEnum)
local CommercePurchaseEndedModule = require(CommercePurchaseApp.Store.Actions.CommercePurchaseEnded)
local CommercePurchaseFailedModule = require(CommercePurchaseApp.Store.Actions.CommercePurchaseFailed)
local CommercePurchaseStartedModule = require(CommercePurchaseApp.Store.Actions.CommercePurchaseStarted)
local CommercePurchaseCheckoutModule = require(CommercePurchaseApp.Store.Actions.CommercePurchaseCheckout)
local _ = require(CommercePurchaseApp.Store.Types)

local function createInitialState()
	-- upvalues: CommercePurchasePromptStateEnumModule (copy)
	return { promptState = CommercePurchasePromptStateEnumModule.None }
end

return (RoduxModule.createReducer({ promptState = CommercePurchasePromptStateEnumModule.None }, {
	[CommercePurchaseEndedModule.name] = function(_, _)
		-- upvalues: CommercePurchasePromptStateEnumModule (copy)
		return { promptState = CommercePurchasePromptStateEnumModule.None }
	end,
	[CommercePurchaseFailedModule.name] = function(Tbl, p1)
		-- upvalues: CommercePurchasePromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.errorCode = p1.errorCode
		Copy.promptState = CommercePurchasePromptStateEnumModule.Error
		
		return Copy
	end,
	[CommercePurchaseStartedModule.name] = function(Tbl, p1)
		-- upvalues: CommercePurchasePromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.promptState = CommercePurchasePromptStateEnumModule.Started
		Copy.commerceProductId = p1.commerceProductId
		
		return Copy
	end,
	[CommercePurchaseCheckoutModule.name] = function(Tbl, p1)
		-- upvalues: CommercePurchasePromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.promptState = CommercePurchasePromptStateEnumModule.Checkout
		Copy.checkoutSessionId = p1.checkoutSessionId
		
		return Copy
	end
}))