-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ErrorOccurredModule = require(PurchasePrompt.Actions.ErrorOccurred)
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local CounterModule = require(PurchasePrompt.Enums.Counter)
local SendCounterModule = require(PurchasePrompt.Thunks.sendCounter)
local NetworkModule = require(PurchasePrompt.Services.Network)
local AnalyticsModule = require(PurchasePrompt.Services.Analytics)
local ExternalSettingsModule = require(PurchasePrompt.Services.ExternalSettings)
local ThunkModule = require(PurchasePrompt.Thunk)
local PromptStateModule = require(PurchasePrompt.Enums.PromptState)
local List = { AnalyticsModule, NetworkModule, ExternalSettingsModule }

return function()
	-- upvalues: ThunkModule (copy), List (copy), PromptStateModule (copy), ErrorOccurredModule (copy), PurchaseErrorModule (copy), SendCounterModule (copy), CounterModule (copy)
	return ThunkModule.new(script.Name, List, function(p1, _)
		-- upvalues: PromptStateModule (upval), ErrorOccurredModule (upval), PurchaseErrorModule (upval), SendCounterModule (upval), CounterModule (upval)
		if p1:getState().promptState ~= PromptStateModule.BlackbirdUpsellInProgress then
			p1:dispatch(ErrorOccurredModule(PurchaseErrorModule.InvalidFundsUnknown))
			p1:dispatch(SendCounterModule(CounterModule.UpsellFailedNativePurchase))
		end
	end)
end