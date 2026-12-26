-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local FFlagSduiOpenIncomingTransferUpsellAction = require(Parent.SharedFlags).FFlagSduiOpenIncomingTransferUpsellAction
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local GetSduiActionHandlerRegistryFunction = SduiCoreSystemModule.getSduiActionHandlerRegistry

return function()
	-- upvalues: FFlagSduiOpenIncomingTransferUpsellAction (copy), SduiActionType (copy), CurrencyTransfers (copy), GetSduiActionHandlerRegistryFunction (copy)
	if FFlagSduiOpenIncomingTransferUpsellAction then
		GetSduiActionHandlerRegistryFunction().registerActionHandlerConfigs({
			[SduiActionType.OpenIncomingTransferUpsell] = {
				skipUnifiedLogging = false,
				lazyHandler = function()
					-- upvalues: CurrencyTransfers (upval)
					return require(CurrencyTransfers.Actions.SduiOpenIncomingTransferUpsellAction)
				end
			}
		})
	end
end