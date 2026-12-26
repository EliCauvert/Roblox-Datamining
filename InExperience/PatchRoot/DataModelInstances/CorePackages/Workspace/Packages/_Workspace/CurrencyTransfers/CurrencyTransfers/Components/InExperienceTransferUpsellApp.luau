-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local ReactModule = require(CurrencyTransfers.Parent.React)
local InExperienceRobuxTransferSubscriptionUpsellModule = require(CurrencyTransfers.Components.InExperienceRobuxTransferSubscriptionUpsell)
local UseRobuxTransferSubscriptionUpsellListenerEffectModule = require(CurrencyTransfers.Hooks.useRobuxTransferSubscriptionUpsellListenerEffect)

return function()
	-- upvalues: ReactModule (copy), UseRobuxTransferSubscriptionUpsellListenerEffectModule (copy), InExperienceRobuxTransferSubscriptionUpsellModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	UseRobuxTransferSubscriptionUpsellListenerEffectModule(UseResult)
	
	if UseStateResult then
		return ReactModule.createElement("ScreenGui", {
			DisplayOrder = 8,
			ScreenInsets = Enum.ScreenInsets.None,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, {
			SubscriptionUpsell = ReactModule.createElement(InExperienceRobuxTransferSubscriptionUpsellModule, { onClose = UseResult1 })
		})
	else
		return nil
	end
end