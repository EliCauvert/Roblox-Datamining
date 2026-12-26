-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local SetPromptStateModule = require(Parent.Actions.SetPromptState)
local ErrorOccurredModule = require(Parent.Actions.ErrorOccurred)
local SubscriptionPurchaseInfoReceivedModule = require(Parent.Actions.SubscriptionPurchaseInfoReceived)
local PromptStateModule = require(Parent.Enums.PromptState)
local PurchaseErrorModule = require(Parent.Enums.PurchaseError)
local ThunkModule = require(Parent.Thunk)

return function(p1)
	-- upvalues: ThunkModule (copy), SubscriptionPurchaseInfoReceivedModule (copy), ErrorOccurredModule (copy), PurchaseErrorModule (copy), SetPromptStateModule (copy), PromptStateModule (copy)
	return ThunkModule.new(script.Name, nil, function(p2, _)
		-- upvalues: SubscriptionPurchaseInfoReceivedModule (upval), p1 (copy), ErrorOccurredModule (upval), PurchaseErrorModule (upval), SetPromptStateModule (upval), PromptStateModule (upval)
		p2:dispatch(SubscriptionPurchaseInfoReceivedModule(p1))
		
		if p1.CanPurchase == false then
			return p2:dispatch(ErrorOccurredModule(PurchaseErrorModule.AlreadySubscribed))
		else
			return p2:dispatch(SetPromptStateModule(PromptStateModule.PromptSubscriptionPurchase))
		end
	end)
end