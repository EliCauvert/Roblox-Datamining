-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local RoduxModule = require(CancelSubscriptionApp.Parent.Rodux)
local CancelUserSubscriptionAsyncPromptStateEnumModule = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)
local CancelSubscriptionEndedModule = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionEnded)
local CancelSubscriptionSucceededModule = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionSucceeded)
local CancelSubscriptionFailedModule = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionFailed)
local CancelSubscriptionStartedModule = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionStarted)
local CancelSubscriptionRequestedModule = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionRequested)
local _ = require(CancelSubscriptionApp.Store.Types)

local function createInitialState()
	-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
	return {
		promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.None
	}
end

return (RoduxModule.createReducer({
	promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.None
}, {
	[CancelSubscriptionEndedModule.name] = function(_, _)
		-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
		return {
			promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.None
		}
	end,
	[CancelSubscriptionSucceededModule.name] = function(Tbl, p1)
		-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.subscriptionId = p1.subscriptionId
		Copy.promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.Success
		
		return Copy
	end,
	[CancelSubscriptionFailedModule.name] = function(Tbl, p1)
		-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.errorState = p1.errorState
		Copy.subscriptionId = p1.subscriptionId
		Copy.promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.Error
		
		return Copy
	end,
	[CancelSubscriptionRequestedModule.name] = function(Tbl, p1)
		-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.subscriptionId = p1.subscriptionId
		Copy.promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.Pending
		
		return Copy
	end,
	[CancelSubscriptionStartedModule.name] = function(Tbl, p1)
		-- upvalues: CancelUserSubscriptionAsyncPromptStateEnumModule (copy)
		local Copy = table.clone(Tbl)
		Copy.promptState = CancelUserSubscriptionAsyncPromptStateEnumModule.Request
		Copy.subscriptionId = p1.subscriptionId
		Copy.expirationDate = p1.expirationDate
		
		return Copy
	end
}))